#!/usr/bin/env python3
"""Make random queries over random graphs, and let Oxigraph and RDFLib answer them.

    pip install pyoxigraph==0.5.14 rdflib==7.6.0
    python3 scripts/random-queries.py cases.json --count 3000 --seed 1

The test LDComparisonTest reads the file and compares the answers with those of
this project: see docs/tests.md. The same seed gives the same cases.
"""
import argparse
import json
import logging
import random
import re
import signal

import pyoxigraph as ox
import rdflib

PREFIXES = "PREFIX : <http://example.org/>\nPREFIX xsd: <http://www.w3.org/2001/XMLSchema#>\n"
NODES = [":a", ":b", ":c", ":d"]
PREDICATES = [":p", ":p", ":q", ":q", ":r"]
VARIABLES = ["?a", "?b", "?c", "?d"]
LITERALS = [
    "0", "1", "1", "2", "3", "-1", "1.0", "1.5", "2.0", "1.0e0", "2.5e0", '"NaN"^^xsd:double', '"1"^^xsd:float',
    '"a"', '"b"', '"abc"', '""', '"Aa Bb"', '"1"', '"a"@en', '"a"@fr', '"Abc"@en-GB', "true", "false",
    '"2020-01-02T03:04:05Z"^^xsd:dateTime', '"2021-01-02T03:04:05+01:00"^^xsd:dateTime', '"x"^^:other', '"x"^^xsd:integer',
]
SIMPLE_LITERALS = ["0", "1", "2", "3", "1.5", '"a"', '"b"', '"a"@en', "true"]


class Maker:
    def __init__(self, seed):
        self.random = random.Random(seed)
        self.fresh = 0

    def one(self, items):
        return self.random.choice(items)

    def chance(self, percent):
        return self.random.randrange(100) < percent

    # Data

    def graph(self):
        """The facts of one graph in Turtle. Blank nodes are among the nodes."""
        nodes = NODES + ["_:x", "_:y"]
        literals = LITERALS if self.chance(50) else SIMPLE_LITERALS
        facts = []
        for _ in range(self.random.randint(5, 25)):
            value = self.one(nodes) if self.chance(60) else self.one(literals)
            facts.append(f"{self.one(nodes)} {self.one(PREDICATES)} {value} .")
        return "\n".join(facts)

    def data(self):
        text = PREFIXES + self.graph() + "\n"
        for name in ":g", ":h":
            if self.chance(60):
                text += name + " {\n" + self.graph() + "\n}\n"
        return text

    # Patterns

    def variable(self):
        return self.one(VARIABLES)

    def new_variable(self):
        self.fresh += 1
        return f"?n{self.fresh}"

    def subject(self):
        return self.variable() if self.chance(88) else self.one(NODES)

    def object(self):
        if self.chance(85):
            return self.variable()
        return self.one(NODES) if self.chance(60) else self.one(SIMPLE_LITERALS)

    def path(self, depth=2):
        if depth == 0 or self.chance(30):
            return self.one(PREDICATES)
        kind = self.random.randrange(7)
        if kind == 0:
            return f"({self.path(depth - 1)}/{self.path(depth - 1)})"
        if kind == 1:
            return f"({self.path(depth - 1)}|{self.path(depth - 1)})"
        if kind == 2:
            return f"^({self.path(depth - 1)})"
        if kind == 3:
            return "!(" + "|".join(self.one(["", "^"]) + self.one(PREDICATES) for _ in range(self.random.randint(1, 2))) + ")"
        return f"({self.path(depth - 1)}){self.one(['*', '+', '?'])}"

    def verb(self):
        if self.chance(25):
            return self.path()
        return self.variable() if self.chance(10) else self.one(PREDICATES)

    def facts(self):
        count = self.one([1, 1, 2, 2, 3])
        return " ".join(f"{self.subject()} {self.verb()} {self.object()} ." for _ in range(count))

    def group(self, depth):
        """What stands between two braces."""
        parts = [self.facts()] if self.chance(92) else []
        for _ in range(self.one([0, 1, 1, 2]) if depth else 0):
            parts.append(self.element(depth - 1))
        return " ".join(parts)

    def element(self, depth):
        kind = self.random.randrange(15)
        inner = lambda: "{ " + self.group(depth) + " }"
        if kind <= 1:
            return "OPTIONAL " + inner()
        if kind == 2:
            return inner() + " UNION " + inner()
        if kind == 3:
            return "MINUS " + inner()
        if kind <= 6:
            # An error counts as true in half of the filters, so that fewer answers are empty.
            return self.one(["FILTER ({})", "FILTER (COALESCE({}, true))"]).format(self.expression(2))
        if kind == 7:
            return f"BIND ({self.expression(2)} AS {self.new_variable()})"
        if kind == 8:
            return self.values()
        if kind == 9:
            return f"GRAPH {self.one([':g', ':h', '?g', '?g'])} " + inner()
        if kind == 10:
            return f"FILTER {self.one(['', 'NOT '])}EXISTS " + inner()
        if kind == 11:
            return "{ " + self.select(depth, is_inner=True) + " }"
        if kind <= 13:
            # A filter that can compare a value from before the OPTIONAL with one in it.
            first, second = self.random.sample(VARIABLES, 2)
            return f"OPTIONAL {{ {self.facts()} FILTER ({first} {self.one(['=', '!=', '<', '>='])} {second}) }}"
        return inner()

    def values(self):
        term = lambda: "UNDEF" if self.chance(15) else self.one(NODES + SIMPLE_LITERALS)
        if self.chance(60):
            return f"VALUES {self.variable()} {{ {' '.join(term() for _ in range(self.random.randint(1, 3)))} }}"
        first, second = self.random.sample(VARIABLES, 2)
        rows = " ".join(f"({term()} {term()})" for _ in range(self.random.randint(1, 3)))
        return f"VALUES ({first} {second}) {{ {rows} }}"

    # Expressions

    def expression(self, depth):
        if depth == 0:
            return self.variable() if self.chance(65) else self.one(SIMPLE_LITERALS + NODES[:2])
        inner = lambda: self.expression(depth - 1)
        kind = self.random.randrange(20)
        if kind <= 5:
            return f"({inner()} {self.one(['=', '!=', '<', '>', '<=', '>='])} {inner()})"
        if kind <= 7:
            return f"({inner()} {self.one(['&&', '||'])} {inner()})"
        if kind == 8:
            return f"(!{inner()})"
        if kind <= 10:
            return f"({inner()} {self.one(['+', '-', '*', '/'])} {inner()})"
        if kind == 11:
            return f"({inner()} {self.one(['IN', 'NOT IN'])} ({inner()}, {inner()}))"
        if kind == 12:
            return f"BOUND({self.variable()})"
        if kind == 13:
            return f"IF({inner()}, {inner()}, {inner()})"
        if kind == 14:
            return f"COALESCE({inner()}, {inner()})"
        if kind == 15:
            return f"{self.one(['CONTAINS', 'STRSTARTS', 'STRENDS', 'STRBEFORE', 'STRAFTER', 'REGEX', 'sameTerm'])}({self.text(depth)}, {self.one(['\"a\"', '\"b\"', '\"\"'])})"
        if kind == 16:
            return f"CONCAT({self.text(depth)}, {self.text(depth)})"
        if kind == 17:
            return f"{self.one(['xsd:integer', 'xsd:decimal', 'xsd:double', 'xsd:string', 'xsd:boolean'])}({inner()})"
        names = ["isIRI", "isBlank", "isLiteral", "isNumeric", "STR", "LANG", "DATATYPE", "STRLEN", "UCASE", "LCASE",
                 "ABS", "CEIL", "FLOOR", "ROUND", "YEAR", "ENCODE_FOR_URI"]
        return f"{self.one(names)}({inner()})"

    def text(self, depth):
        return f"STR({self.expression(depth - 1)})" if self.chance(60) else self.expression(depth - 1)

    # Queries

    def select(self, depth, is_inner=False):
        if self.chance(25):
            return self.grouped(depth)
        names = sorted(self.random.sample(VARIABLES, self.random.randint(1, 4)))
        columns = " ".join(names)
        if self.chance(15):
            columns += f" ({self.expression(1)} AS {self.new_variable()})"
        if self.chance(20):
            columns = "DISTINCT " + columns
        elif self.chance(5):
            columns = "*"
        return f"SELECT {columns} {{ {self.group(depth)} }}"

    def grouped(self, depth):
        keys = sorted(self.random.sample(VARIABLES, self.random.randint(0, 2)))
        columns = list(keys)
        for _ in range(self.random.randint(1, 2)):
            columns.append(f"({self.aggregate()} AS {self.new_variable()})")
        text = f"SELECT {' '.join(columns)} {{ {self.group(depth)} }}"
        if keys:
            text += " GROUP BY " + " ".join(keys)
        if self.chance(30):
            text += f" HAVING (COUNT(*) {self.one(['>', '<', '='])} {self.random.randint(0, 3)})"
        return text

    def aggregate(self):
        name = self.one(["COUNT", "COUNT", "SUM", "AVG", "MIN", "MAX"])
        if name == "COUNT" and self.chance(40):
            return "COUNT(*)"
        distinct = "DISTINCT " if self.chance(30) else ""
        inner = self.variable() if self.chance(80) else self.expression(1)
        return f"{name}({distinct}{inner})"

    def query(self):
        """The kind of a query, its text, and what limits its solutions."""
        self.fresh = 0
        kind = self.random.randrange(100)
        if kind < 8:
            return "ask", f"ASK {{ {self.group(2)} }}", ""
        if kind < 16:
            template = " ".join(f"{self.subject()} {self.one(PREDICATES)} {self.object()} ." for _ in range(self.random.randint(1, 2)))
            return "construct", f"CONSTRUCT {{ {template} }} {{ {self.group(2)} }}", ""
        text = self.select(2)
        limits = ""
        if self.chance(20):
            text += f" ORDER BY {self.one(['', 'DESC'])}({self.variable()})" if "GROUP BY" not in text and "(COUNT" not in text else ""
        if self.chance(15):
            limits = f" LIMIT {self.random.randint(0, 5)}"
            if self.chance(50):
                limits += f" OFFSET {self.random.randint(0, 4)}"
        return "select", text, limits


class Paths:
    """Write the paths of a query out, as section 18.4 of the standard defines them: a/b is a join, and a|b a union.

    Oxigraph gives a solution once when both sides of a|b lead to it, and the union gives it twice.
    """

    def __init__(self):
        self.fresh = 0

    def written_out(self, query):
        # With "*" the variables that are added here would be in the answer.
        if "\nSELECT *" in query:
            return query
        return re.sub(r"(\S+) ([(!^]\S*) (\S+) \.", lambda found: self.facts(found[1], self.tree(found[2]), found[3]), query)

    def tree(self, text):
        found, rest = self.parse(text)
        assert not rest, text
        return found

    def parse(self, text):
        """The tree of the path at the start of the text, and the rest of the text."""
        if text.startswith("^("):
            inner, rest = self.parse(text[2:])
            return self.inverse(inner), rest[1:]
        if text.startswith("!("):
            names, rest = text[2:].split(")", 1)
            names = names.split("|")
            sides = [("not", [each for each in names if each[0] != "^"]), ("not inverse", [each[1:] for each in names if each[0] == "^"])]
            sides = [each for each in sides if each[1]]
            return (sides[0] if len(sides) == 1 else ("|", *sides)), rest
        if text.startswith("("):
            first, rest = self.parse(text[1:])
            if rest[0] == ")":
                return ("many", text[: len(text) - len(rest) + 2]), rest[2:]
            second, after = self.parse(rest[1:])
            return (rest[0], first, second), after[1:]
        return ("iri", text[:2]), text[2:]

    def inverse(self, tree):
        kind = tree[0]
        if kind == "/":
            return ("/", self.inverse(tree[2]), self.inverse(tree[1]))
        if kind == "|":
            return ("|", self.inverse(tree[1]), self.inverse(tree[2]))
        opposite = {"iri": "^", "^": "iri", "not": "not inverse", "not inverse": "not", "many": "^many", "^many": "many"}
        return (opposite[kind], tree[1])

    def facts(self, subject, tree, object):
        kind = tree[0]
        if kind == "/":
            self.fresh += 1
            middle = f"?path{self.fresh}"
            return self.facts(subject, tree[1], middle) + " " + self.facts(middle, tree[2], object)
        if kind == "|":
            return "{ " + self.facts(subject, tree[1], object) + " } UNION { " + self.facts(subject, tree[2], object) + " }"
        names = "|".join(tree[1])
        verb = {
            "iri": tree[1], "^": f"^{tree[1]}", "many": tree[1], "^many": f"^({tree[1]})",
            "not": f"!({names})", "not inverse": f"^(!({names}))",
        }[kind]
        return f"{subject} {verb} {object} ."


def ask_oxigraph(store, kind, text):
    found = store.query(Paths().written_out(text))
    if kind == "construct":
        return found.serialize(format=ox.RdfFormat.N_TRIPLES).decode()
    return found.serialize(format=ox.QueryResultsFormat.JSON).decode()


class TooLong(BaseException):
    """RDFLib needs more than the time it has. It catches an Exception, so this is none."""


def stop(*_):
    raise TooLong()


def without_inverse(text):
    """RDFLib 7.6 fails on !(:p|^:q). By section 18.2.2.2 of the standard it is the same as !(:p)|^(!(:q))."""

    def replaced(found):
        parts = found.group(1).split("|")
        forward = [each for each in parts if not each.startswith("^")]
        inverse = [each[1:] for each in parts if each.startswith("^")]
        if not inverse:
            return found.group(0)
        paths = [f"!({'|'.join(forward)})"] if forward else []
        return "(" + "|".join(paths + [f"^(!({'|'.join(inverse)}))"]) + ")"

    return re.sub(r"!\((\^?:\w(?:\|\^?:\w)*)\)", replaced, text)


def ask_rdflib(data, kind, text):
    """The answer, or None when RDFLib fails or takes too long."""
    signal.alarm(10)
    try:
        found = data.query(without_inverse(text))
        if kind == "construct":
            return found.graph.serialize(format="nt")
        return found.serialize(format="json").decode()
    except (Exception, TooLong):
        return None
    finally:
        signal.alarm(0)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("file")
    parser.add_argument("--count", type=int, default=3000)
    parser.add_argument("--seed", type=int, default=1)
    options = parser.parse_args()
    signal.signal(signal.SIGALRM, stop)
    logging.disable(logging.CRITICAL)
    rdflib.NORMALIZE_LITERALS = False
    maker = Maker(options.seed)
    cases, refused, unanswered = [], 0, 0
    while len(cases) < options.count:
        data = maker.data()
        store = ox.Store()
        store.load(data, format=ox.RdfFormat.TRIG)
        dataset = rdflib.Dataset()
        dataset.parse(data=data, format="trig")
        for _ in range(5):
            kind, text, limits = maker.query()
            text = PREFIXES + text
            try:
                answers = {"Oxigraph": ask_oxigraph(store, kind, text)}
            except SyntaxError:
                refused += 1
                continue
            second = ask_rdflib(dataset, kind, text)
            if second is None:
                unanswered += 1
            else:
                answers["RDFLib"] = second
            cases.append({"kind": kind, "data": data, "query": text, "limits": limits, "answers": answers})
    cases = cases[: options.count]
    with open(options.file, "w", encoding="utf-8") as stream:
        json.dump({"judges": ["pyoxigraph " + ox.__version__, "rdflib " + rdflib.__version__], "seed": options.seed, "cases": cases}, stream)
    empty = sum('"bindings":[]' in each["answers"]["Oxigraph"] for each in cases)
    print(f"{len(cases)} cases, {empty} of them without solutions, {refused} queries refused by Oxigraph, {unanswered} not answered by RDFLib")


if __name__ == "__main__":
    main()
