# Your own objects as facts

There is no magic here: a method of yours writes the facts of an object into a
graph. This page shows a way that stays simple.

## Give each object a name

Use an IRI that you can make again from the object, such as one with its number or
its key. Then the same object has the same name each time, and facts from two
exports fit together. Make the names under an address that is yours.

Here is a class with two methods. `rdfIri` answers the name, and `writeFactsTo:`
writes the facts:

```st
Book >> rdfIri [

	^ (LDNamespace on: 'http://example.org/book/') / self isbn
]

Book >> writeFactsTo: aGraph [

	| schema |
	schema := LDNamespace on: 'http://schema.org/'.
	(aGraph node: self rdfIri)
		at: LDRdf type add: schema / 'Book';
		at: schema / 'name' add: self title;
		at: schema / 'numberOfPages' add: self pages.
	self authors do: [ :each |
		(aGraph node: self rdfIri) at: schema / 'author' add: each rdfIri.
		each writeFactsTo: aGraph ]
]
```

Take the words of a known vocabulary where there is one, such as
[schema.org](https://schema.org), [FOAF](http://xmlns.com/foaf/0.1/) or
[Dublin Core](https://www.dublincore.org/specifications/dublin-core/dcmi-terms/).
Others can then read your facts.

When two objects lead to each other, ask `aGraph includesNode: self rdfIri` first,
and stop if it is there.

## An example that runs

The packages of this project, as facts, and a question about them:

```smalltalk
| ex graph answer |
ex := LDNamespace on: 'http://example.org/pharo/'.
graph := LDGraph new.
graph prefixes at: '' put: 'http://example.org/pharo/'.
{ LDGraph. LDDataset. LDIri. LDLiteral } do: [ :class |
	(graph node: ex / class name)
		at: LDRdf type add: ex / 'Class';
		at: ex / 'methods' add: class methods size;
		at: ex / 'superclass' add: ex / class superclass name ].
answer := graph query: '
	PREFIX : <http://example.org/pharo/>
	SELECT ?class { ?class :superclass :LDTerm } ORDER BY ?class'.
(answer valuesOf: #class) collect: [ :each | each localName ]. "#('LDIri' 'LDLiteral')"
```

## Which value becomes what

| Pharo | Type in the graph |
| --- | --- |
| `String`, `Symbol` | `xsd:string` |
| `Integer` | `xsd:integer` |
| `Fraction`, `ScaledDecimal` | `xsd:decimal` |
| `Float` | `xsd:double` |
| `Boolean` | `xsd:boolean` |
| `Date`, `DateAndTime`, `Time` | `xsd:date`, `xsd:dateTime`, `xsd:time` |
| `Duration` | `xsd:dayTimeDuration` |
| `ByteArray` | `xsd:base64Binary` |
| `ZnUrl` | an IRI |
| a term, an `LDNode` | the term |

Another class can join: give it a method `asRdfTerm`. It answers a term, for
example the `rdfIri` of the object.

An endless decimal, such as one third, is rounded to 28 digits.

## Write them down

`graph asTurtle` answers the text, and `graph writeToFile:` writes a file. The
prefixes of the graph make the text short.

From here you can [ask your objects something](queries.md), or
[check them](validation.md) in a test.
