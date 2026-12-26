# Queries

The language is [SPARQL 1.1 Query](https://www.w3.org/TR/sparql11-query/), and all
of it is here. `aGraph query:` and `aDataset query:` run a text.

| Query | Answer |
| --- | --- |
| `SELECT` | an `LDSolutions`: a collection of `LDSolution` |
| `ASK` | `true` or `false` |
| `CONSTRUCT`, `DESCRIBE` | an `LDGraph` |

```smalltalk
| graph answer |
graph := LDGraph fromTurtle: '
	PREFIX : <http://example.org/>
	:ana :name "Ana" ; :knows :ben .
	:ben :name "Ben" ; :knows :cleo ; :mail "ben@example.org" .
	:cleo :name "Cleo" .'.
answer := graph query: '
	PREFIX : <http://example.org/>
	SELECT ?name ?mail { ?x :name ?name OPTIONAL { ?x :mail ?mail } } ORDER BY ?name'.
answer variables. "#('name' 'mail')"
answer first at: #mail ifAbsent: [ 'none' ]. "'none'"
(answer at: 2) values. "an Array(""Ben"" ""ben@example.org"")"

graph query: 'PREFIX : <http://example.org/> ASK { :ana :knows+ :cleo }'. "true"
(graph query: 'PREFIX : <http://example.org/> CONSTRUCT { ?y :knownBy ?x } { ?x :knows ?y }') size. "2"
```

## Many runs of one query

`LDQuery fromString:` reads the text once. `runOn:` runs it on a graph or a
dataset. Do not put a value into the text yourself: give it with the options. It
can then never be read as a part of the query.

```smalltalk
| graph query |
graph := LDGraph fromTurtle: 'PREFIX : <http://example.org/> :ana :name "Ana" . :ben :name "Ben" .'.
query := LDQuery fromString: 'SELECT ?x { ?x <http://example.org/name> ?name }'.
(query runOn: graph options: (LDQueryOptions new bind: #name to: 'Ben')) valuesOf: #x. "an Array(<http://example.org/ben>)"
```

The other options:

| Message | What for |
| --- | --- |
| `at: anIri define: aBlock` | a function of your own, called by its IRI |
| `fetchGraphsWith: aBlock` | the graphs that `FROM` and `LOAD` name |
| `serveWith: aBlock` | the queries of `SERVICE`: see [With a client](clients.md) |
| `moment:`, `random:` | the clock and the chance, for a test |

```smalltalk
| options |
options := LDQueryOptions new
	at: 'http://example.org/reversed' asIri define: [ :text | text value reversed ];
	yourself.
((LDQuery fromString: 'SELECT (<http://example.org/reversed>("abc") AS ?x) {}') runOn: LDGraph new options: options) valuesOf: #x. "an Array(""cba"")"
```

## Build a query in Pharo

You can make the same query without text. A symbol is a variable.

```smalltalk
| ex people query |
ex := LDNamespace on: 'http://example.org/'.
people := LDPattern facts: {
	{ #x. ex / 'name'. #name }.
	{ #x. ex / 'age'. #age } }.
query := ((people filter: #age asSparqlExpression >= 18) select: #( name )) orderBy: #( name ).
query = (LDQuery fromString: 'PREFIX : <http://example.org/>
	SELECT ?name { ?x :name ?name ; :age ?age FILTER (?age >= 18) } ORDER BY ?name'). "true"
```

A pattern never changes. Each message answers a new one, so you can keep a pattern
and use it in many queries.

- Patterns: `,` joins two, `|` is the union. Then `optional:`, `minus:`, `filter:`,
  `filterExists:`, `filterNotExists:`, `bind:as:` and `inGraph:`.
- From a pattern to a query: `select:`, `selectAll`, `ask`, `construct:` and
  `describe:`.
- On the query: `distinct`, `reduced`, `groupBy:`, `having:`, `orderBy:`, `limit:`,
  `offset:`, `values:`, `from:` and `fromNamed:`.
- Paths: `(ex / 'knows') asPath oneOrMore`, and `/`, `|`, `inverse`, `zeroOrMore`,
  `zeroOrOne`.
- Aggregates: `#n -> (LDAggregate named: 'COUNT' on: #x)` in `select:`.

`asSparql` writes any query as text, also one that was built.

## Write an answer

`LDResultFormat` has the four formats of the standard: `json`, `xml`, `csv` and
`tsv`.

```smalltalk
| graph answer |
graph := LDGraph fromTurtle: '<http://example.org/ana> <http://example.org/age> 31 .'.
answer := graph query: 'SELECT ?x ?age { ?x ?p ?age }'.
(LDResultFormat csv stringOf: answer) lines. "#('x,age' 'http://example.org/ana,31')"
(LDResultFormat json read: (LDResultFormat json stringOf: answer)) = answer. "true"
```

`read:` reads JSON, XML and TSV. CSV cannot be read back, as it does not say what
is an IRI and what is a text.

JSON and XML show where the answer ends. A text in one of the two that is cut, or that
goes on after its end, gives an `LDError`. TSV does not show its end: a text that is
cut after a line, or inside a number, can look whole. Ask a server for JSON or XML
when you must know that the answer is complete.

## Speed

The patterns are put in order before the query runs: first those that find few
facts, by the counts of the index, then those that use a variable known by then.
So the order in which you write them does not matter. A filter runs as soon as its
variables are known. See [Speed](speed.md).

A path with `*` or `+` can visit the whole graph, and a query with two patterns
that share no variable gives all pairs. No setting stops such a query: run it in a
process that you can end.

## What the code decides

The standard leaves some answers open, or is read in more than one way. This is
what the code does.

**Order and equality**
- `ORDER BY` has a full order: first what has no value, then blank nodes, IRIs and
  literals. So the same facts always give the same order.
- `DISTINCT` compares terms, not values: `1` and `1.0` both stay.
- Two types that cannot be compared give an error, and a filter with an error lets
  nothing through.

**Groups**
- `SELECT`, `HAVING` and `ORDER BY` can name a variable that is no key of the
  group. They then get one of its values, as `SAMPLE` gives.
- `HAVING` does not see the names given by `AS` in `SELECT`.
- `COUNT`, `MAX`, `SAMPLE` and `GROUP_CONCAT` skip a row whose expression has an
  error or no value. `SUM`, `AVG` and `MIN` then have no result. Write a filter or
  a `COALESCE` when you want them to skip it.

**`EXISTS`**
- The values of the row outside are put into the pattern of `EXISTS`. A `MINUS`
  inside does not see them as shared variables.
- A subquery never sees the values of the query around it, except for the
  variables it selects.

**Graphs**
- `FROM` with a graph that is not in the dataset gives an empty graph, unless
  `fetchGraphsWith:` is given.
- `DESCRIBE` answers the facts from a node, and those from each blank node they
  lead to. It looks at the default graph.

**Functions**
- Decimal numbers are exact. An endless one, such as `1/3`, is rounded to 28
  digits.
- A cast gives the usual text of the value: `xsd:integer("007")` is `7`.
- `YEAR`, `MONTH` and `DAY` also take an `xsd:date`.
- `UCASE` and `LCASE` change each character on its own. So `ß` becomes `ẞ`, and not
  `SS`.
- A function that nobody defined is an `LDError` for the whole query.

An error in the text of a query is an `LDSyntaxError`, with the line and the
column.
