# Facts, graphs and datasets

## Terms

The parts of a fact are terms. They never change.

| Term | How to make it |
| --- | --- |
| IRI | `'http://example.org/ana' asIri`, or `aNamespace / 'ana'` |
| text | `'Ana' asRdfTerm` |
| text in a language | `LDLiteral string: 'chat' language: 'fr'` |
| number, boolean, date, time | `31 asRdfTerm`, `true asRdfTerm`, `Date today asRdfTerm` |
| any other literal | `LDLiteral lexical: '2026' datatype: (LDXsd iri: #gYear)` |
| blank node | `LDBlankNode new` |

```smalltalk
31 asRdfTerm. """31""^^<http://www.w3.org/2001/XMLSchema#integer>"
(1/4) asRdfTerm. """0.25""^^<http://www.w3.org/2001/XMLSchema#decimal>"
(LDLiteral string: 'chat' language: 'fr') language. "'fr'"
```

`LDRdf`, `LDRdfs`, `LDOwl`, `LDXsd` and `LDShacl` have the usual names, such as
`LDRdf type` and `LDRdfs label`.

### Two ways to compare

`=` asks whether two terms are the same term. `007` and `7` are not: they are two
ways to write one number. `hasSameValueAs:` compares the values, as `=` in a query
does.

```smalltalk
| one other |
one := LDLiteral lexical: '007' datatype: LDXsd integer.
other := 7 asRdfTerm.
one = other. "false"
one hasSameValueAs: other. "true"
one hasSameValueAs: 8 asRdfTerm. "false"
one hasSameValueAs: 'seven' asRdfTerm. "nil"
```

`hasSameValueAs:` and `isValueLessThan:` answer nil when the standard gives an
error, because the two cannot be compared.

A literal can be wrong, such as `"many"^^xsd:integer`. It stays in the graph as it
is, and `isIllTyped` tells it.

IRIs are compared character by character, as the standard says.
`http://example.org` and `http://example.org/` are two IRIs.

## Graphs

```smalltalk
| ex graph |
ex := LDNamespace on: 'http://example.org/'.
graph := LDGraph new.
graph
	add: { ex / 'ana'. ex / 'age'. 31 };
	add: { ex / 'ana'. ex / 'knows'. ex / 'ben' };
	add: { ex / 'ben'. ex / 'age'. 17 }.
graph size. "3"
graph includes: { ex / 'ben'. ex / 'age'. 17 }. "true"
(graph subjectsOf: ex / 'age' object: 17 asRdfTerm) first. "<http://example.org/ben>"
(graph triplesWithSubject: ex / 'ana' predicate: nil object: nil) size. "2"
graph countSubject: nil predicate: ex / 'age' object: nil. "2"
```

The messages that find facts take terms, so write `17 asRdfTerm` there. In the last
two, nil means "any". Each combination has its index, so none
of them looks at the whole graph. To go over many facts without a collection of
them, use `matchSubject:predicate:object:do:`.

`add:` makes a term of each part, and it refuses what cannot be a fact, such as a
subject that is a number. A graph is a set: a fact that is there already is not
added again.

Do not change a graph while you go over it. Go over a copy, or over `triples`.

### A node

`graph node: aTerm` answers the term with its graph. `at:` answers one value,
`allAt:` all of them. `at:put:` replaces the values and `at:add:` adds one.
`outgoing` and `incoming` answer the facts from it and to it.

### Lists

`addList:` writes a collection as a list of RDF and answers its first node.
`list:` reads it back.

```smalltalk
| ex graph |
ex := LDNamespace on: 'http://example.org/'.
graph := LDGraph new.
graph add: { ex / 'week'. ex / 'days'. (graph addList: #( 'Monday' 'Tuesday' )) }.
graph list: (graph objectsOf: ex / 'week' predicate: ex / 'days') first. "an OrderedCollection(""Monday"" ""Tuesday"")"
```

## Are two graphs the same?

The name of a blank node means nothing outside its file. So two graphs are the
same when there is a way to match their blank nodes that makes their facts equal:

```smalltalk
| one other |
one := LDGraph fromTurtle: '_:a <http://example.org/knows> _:b . _:b <http://example.org/age> 5 .'.
other := LDGraph fromTurtle: '_:x <http://example.org/age> 5 . _:y <http://example.org/knows> _:x .'.
one isIsomorphicTo: other. "true"
```

Most graphs are compared in one pass. A graph with very many blank nodes that all
look the same, and that are linked in a regular way, can take long. This lies in
the problem itself.

## Datasets

A dataset has one default graph, and any number of graphs with a name.

```smalltalk
| ex dataset |
ex := LDNamespace on: 'http://example.org/'.
dataset := LDDataset new.
dataset defaultGraph add: { ex / 'ana'. ex / 'age'. 31 }.
(dataset graphNamed: ex / 'work') add: { ex / 'ana'. ex / 'job'. 'baker' }.
dataset graphNames. "an Array(<http://example.org/work>)"
dataset size. "2"
dataset unionGraph size. "2"
```

`graphNamed:` makes the graph when there is none with that name.
