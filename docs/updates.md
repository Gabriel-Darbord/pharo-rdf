# Updates

`aGraph update:` and `aDataset update:` run a text of
[SPARQL 1.1 Update](https://www.w3.org/TR/sparql11-update/).

```smalltalk
| graph |
graph := LDGraph fromTurtle: 'PREFIX : <http://example.org/> :ana :age 31 . :ben :age 17 .'.
graph update: '
	PREFIX : <http://example.org/>
	DELETE { ?x :age ?age } INSERT { ?x :age ?older }
	WHERE { ?x :age ?age BIND (?age + 1 AS ?older) } ;
	INSERT DATA { :cleo :age 5 }'.
((graph query: 'SELECT ?age { ?x ?p ?age } ORDER BY ?age') valuesOf: #age) collect: [ :each | each value ]. "#(5 18 32)"
```

`LDUpdate fromString:` reads the text once, and `runOn:options:` runs it with the
same options as [a query](queries.md#many-runs-of-one-query).

## All or nothing

When one operation fails, the graph or the dataset is as it was before the first
one. This also holds when you stop the update in the debugger, or leave it from a
block.

The facts come back when the error leaves the update. A block that handles the
error with `on:do:` still sees the changes while it runs.

## Built in Pharo

```smalltalk
| ex people graph |
ex := LDNamespace on: 'http://example.org/'.
graph := LDGraph fromTurtle: 'PREFIX : <http://example.org/> :ana :age 31 . :ben :age 17 .'.
people := LDPattern facts: { { #x. ex / 'age'. #age } }.
(LDUpdate of: { (people filter: #age asSparqlExpression < 18) insert: { { #x. LDRdf type. ex / 'Child' } } }) runOn: graph.
graph subjectsOf: LDRdf type object: ex / 'Child'. "an OrderedCollection(<http://example.org/ben>)"
```

`delete:` and `insert:` take facts with variables. `LDClear`, `LDDrop`, `LDCreate`,
`LDCopy`, `LDMove`, `LDAdd` and `LDLoad` are the operations on whole graphs.

## What the code decides

- `LOAD` is refused with an `LDError`, unless the options have `fetchGraphsWith:`
  with a block that takes an IRI and answers a graph.
- `CLEAR`, `DROP`, `COPY`, `MOVE` and `ADD` signal an error for a graph that is not
  there, unless the text says `SILENT`.
- A named graph that becomes empty stays, until `DROP`.
- An update on an `LDGraph` works on it as the default graph. Named graphs that the
  update makes are lost. Take an `LDDataset` for these.
- The label of a blank node can be in one `INSERT DATA` of a text only, as the
  standard says.
