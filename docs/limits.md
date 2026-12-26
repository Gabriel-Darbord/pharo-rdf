# What is left out

**RDF 1.2 and SPARQL 1.2.** Facts about facts (`<<( … )>>`) and texts with a
direction are not known, and the readers refuse them. They would touch every part:
the terms, the formats, the queries and the shapes. A half of it would be worse than
none.

**Connections.** Reading a file or running a query opens none. `SERVICE`, `LOAD`
and `FROM` with a graph that is not there need a block of yours: see
[With a client](clients.md).

**Servers.** The SPARQL protocol, the Graph Store protocol and the description of
services are not here. This project is a library, not a server.

**Reasoning.** RDFS and OWL are read as plain facts. A query for `:Person` does not
find a `:Student`, also when a fact says that each student is a person. Write
`?x a/rdfs:subClassOf* :Person`. In SHACL, `sh:targetClass` and `sh:class` do
follow `rdfs:subClassOf`, as their standard says. For rules, look at
[pharo-datalog](https://github.com/Gabriel-Darbord/pharo-datalog).

**Storage.** The facts are in memory. A graph must fit there, and saving the image
is the only thing that keeps it, next to writing a file.

**JSON-LD, RDFa, Microdata.** No reader and no writer.

**SHACL Advanced Features.** No rules that make new facts, no functions and no
targets written in SPARQL. No SHACL in JavaScript.

**Regular expressions.** `REGEX`, `REPLACE` and `sh:pattern` know the expressions of
XPath, but no blocks of Unicode by name, such as `\p{IsGreek}`. Categories such as
`\p{Lu}` work. An expression with a block by name gives an error.

**Processes.** A graph has no lock. When two processes use one graph and one of
them changes it, protect it yourself.

## Why it depends on nothing

Two parts looked as if another library could do them:

- **Decimal numbers.** Pharo has whole numbers of any size and exact fractions, and
  these are all that the types of RDF need.
  [pharo-decimal](https://github.com/Gabriel-Darbord/pharo-decimal) would add
  numbers with a fixed count of digits, which no part asks for.
- **IRIs.** RDF resolves them by RFC 3986, and compares them character by character.
  [pharo-whatwg-url](https://github.com/Gabriel-Darbord/pharo-whatwg-url) follows
  the rules of browsers, which change the text of an address. Two IRIs that differ
  would then become one.
