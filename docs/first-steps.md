# First steps

Linked data is a set of facts. Each fact has three parts: a **subject**, a
**predicate** and an **object**. "Ana knows Ben" is a fact.

- The subject and the predicate have an address, called an IRI, such as
  `<http://example.org/ana>`. It is a name, and nothing has to be at that address.
- The object is another IRI, or a value such as a text, a number or a date.
- A thing without a name of its own is a blank node.

A graph is a set of such facts.

## Read a file

Save this as `people.ttl`. It is Turtle, the format that is easiest to read:

```turtle
PREFIX foaf: <http://xmlns.com/foaf/0.1/>
PREFIX : <http://example.org/>

:ana a foaf:Person ;
	foaf:name "Ana" ;
	foaf:age 31 ;
	foaf:knows :ben , :cleo .
:ben a foaf:Person ;
	foaf:name "Ben" ;
	foaf:age 17 .
:cleo a foaf:Person ;
	foaf:name "Cleo" .
```

Then read it:

```smalltalk
| graph |
graph := LDGraph fromFile: 'people.ttl' asFileReference.
graph inspect
```

The end of the name tells the format. The other pages use texts in place of
files, so that you can copy their examples into a Playground.

## Ask it something

A query describes facts, with a variable where you want to know something:

```smalltalk
| graph answer |
graph := LDGraph fromTurtle: '
	PREFIX foaf: <http://xmlns.com/foaf/0.1/>
	PREFIX : <http://example.org/>
	:ana a foaf:Person ; foaf:name "Ana" ; foaf:age 31 ; foaf:knows :ben , :cleo .
	:ben a foaf:Person ; foaf:name "Ben" ; foaf:age 17 .
	:cleo a foaf:Person ; foaf:name "Cleo" .'.
graph size. "10"

answer := graph query: '
	PREFIX foaf: <http://xmlns.com/foaf/0.1/>
	SELECT ?name ?age {
		?person foaf:name ?name ; foaf:age ?age
		FILTER (?age >= 18)
	}'.
answer size. "1"
(answer first at: #name) value. "'Ana'"
(answer first at: #age) value. "31"
answer valuesOf: #name. "an Array(""Ana"")"
```

The value of a variable is a term of RDF. `value` answers the Pharo object of it.

## Follow the facts

You can also go from node to node, without a query:

```smalltalk
| graph foaf ana |
graph := LDGraph fromTurtle: '
	PREFIX foaf: <http://xmlns.com/foaf/0.1/>
	PREFIX : <http://example.org/>
	:ana foaf:name "Ana" ; foaf:knows :ben , :cleo .
	:ben foaf:name "Ben" .
	:cleo foaf:name "Cleo" .'.
foaf := LDNamespace on: 'http://xmlns.com/foaf/0.1/'.
ana := graph node: 'http://example.org/ana' asIri.
ana at: foaf / 'name'. """Ana"""
((ana allAt: foaf / 'knows') collect: [ :each | ((graph node: each) at: foaf / 'name') value ]) sorted. "an OrderedCollection('Ben' 'Cleo')"
```

Next: [facts and graphs](facts.md), [queries](queries.md), or
[a check of your data](validation.md).
