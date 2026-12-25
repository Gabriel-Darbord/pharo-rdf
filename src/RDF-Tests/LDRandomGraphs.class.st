"
I make small graphs and datasets by chance, from a seed: the same seed gives the same graphs. They are small and full of what goes wrong: texts with quotes, controls and characters outside the first plane, names that a prefix cannot shorten, lists that are whole or broken, blank nodes in circles.

	(LDRandomGraphs seed: 42) nextGraph.
	(LDRandomGraphs seed: 42) nextDataset

RDF/XML cannot say everything. With #forXml I make only what it can: predicates that end in a name, and the characters of XML.
"
Class {
	#name : 'LDRandomGraphs',
	#superclass : 'Object',
	#instVars : [
		'random',
		'forXml'
	],
	#category : 'RDF-Tests-Formats',
	#package : 'RDF-Tests',
	#tag : 'Formats'
}

{ #category : 'instance creation' }
LDRandomGraphs class >> seed: anInteger [

	^ self new setSeed: anInteger
]

{ #category : 'private' }
LDRandomGraphs >> addListTo: aGraph with: nodes [
	"Sometimes the list is broken: its end leads to a node, or one of its cells has one fact more."

	| list |
	list := aGraph addList: ((1 to: (random nextInteger: 4) - 1) collect: [ :each | self objectFrom: nodes ]).
	(random nextInteger: 5) = 1 ifFalse: [ aGraph addSubject: (self oneOf: nodes) predicate: self predicate object: list ].
	(random nextInteger: 5) = 1 ifTrue: [ aGraph addSubject: list predicate: LDRdf rest object: (self oneOf: nodes) ].
	(random nextInteger: 5) = 1 ifTrue: [ aGraph addSubject: list predicate: self predicate object: (self objectFrom: nodes) ]
]

{ #category : 'private' }
LDRandomGraphs >> character [

	| code |
	(random nextInteger: 3) = 1 ifTrue: [
		^ self oneOf: ' abc""''''\\<>&{}%#.:@^-_' , (String with: Character tab with: Character lf with: Character cr) ].
	[
		code := random nextInteger: (self oneOf: #( 16r7F 16r7FF 16rFFFF 16r10FFFF )).
		self isAllowed: code ] whileFalse.
	^ Character value: code
]

{ #category : 'private' }
LDRandomGraphs >> declarePrefixesIn: aGraphOrDataset [

	aGraphOrDataset prefixes
		at: 'ex' put: 'http://example.org/';
		at: '' put: 'http://example.org/v#';
		at: 'a.b' put: 'http://example.org/a/'
]

{ #category : 'private' }
LDRandomGraphs >> fill: aGraph with: nodes [

	(random nextInteger: 12) timesRepeat: [
		aGraph addSubject: (self oneOf: nodes) predicate: self predicate object: (self objectFrom: nodes) ].
	(random nextInteger: 3) = 1 ifTrue: [ self addListTo: aGraph with: nodes ]
]

{ #category : 'accessing' }
LDRandomGraphs >> forXml [

	forXml := true
]

{ #category : 'private' }
LDRandomGraphs >> iri [

	| namespace |
	namespace := self oneOf:
		             #( 'http://example.org/' 'http://example.org/v#' 'http://example.org/a/' 'urn:x:' 'http://other.example/?q=' ).
	^ LDIri from:
		  namespace , (self oneOf: #( 'a' 'b.c' 'd.' '-e' '1' '' 'f/g' 'h:i' 'j%20k' '~l' 'm''n' 'été' '.o' 'p(q)' '_r' 's#t' ))
]

{ #category : 'private' }
LDRandomGraphs >> isAllowed: aCode [
	"All that XML can have, or all but the halves of UTF-16."

	(aCode between: 16rD800 and: 16rDFFF) ifTrue: [ ^ false ].
	^ forXml not or: [ aCode >= 16r20 and: [ aCode ~= 16rFFFE and: [ aCode ~= 16rFFFF ] ] ]
]

{ #category : 'private' }
LDRandomGraphs >> literal [

	^ (random nextInteger: 4) caseOf: {
			  ([ 1 ] -> [ LDLiteral string: self text ]).
			  ([ 2 ] -> [ LDLiteral string: self text language: (self oneOf: #( 'en' 'fr-BE' 'EN' )) ]).
			  ([ 3 ] -> [
				   LDLiteral
					   lexical: (self oneOf: #( '1' '-1' '+01' '1.0' '1.' '.5' '1e0' '1E-7' 'true' 'false' 'INF' 'x' '' '2020-02-30' ))
					   datatype: (self oneOf: {
								    LDXsd integer.
								    LDXsd decimal.
								    LDXsd double.
								    LDXsd boolean.
								    LDXsd date }) ]).
			  ([ 4 ] -> [ LDLiteral lexical: self text datatype: self iri ]) }
]

{ #category : 'accessing' }
LDRandomGraphs >> nextDataset [

	| nodes dataset |
	nodes := self nodes.
	dataset := LDDataset new.
	self declarePrefixesIn: dataset.
	self fill: dataset defaultGraph with: nodes.
	(random nextInteger: 4) - 1 timesRepeat: [ self fill: (dataset graphNamed: (self oneOf: nodes)) with: nodes ].
	^ dataset
]

{ #category : 'accessing' }
LDRandomGraphs >> nextGraph [

	| graph |
	graph := LDGraph new.
	self declarePrefixesIn: graph.
	self fill: graph with: self nodes.
	^ graph
]

{ #category : 'private' }
LDRandomGraphs >> nodes [

	| labels |
	labels := #( 'a' 'b1' 'n-1' '1x' 'é' nil nil ).
	^ (1 to: (random nextInteger: 6) + 1) collect: [ :each |
			  (random nextInteger: 2) = 1
				  ifTrue: [ self iri ]
				  ifFalse: [ (self oneOf: labels) ifNil: [ LDBlankNode new ] ifNotNil: [ :label | LDBlankNode labeled: label ] ] ]
]

{ #category : 'private' }
LDRandomGraphs >> objectFrom: nodes [

	^ (random nextInteger: 2) = 1
		  ifTrue: [ self oneOf: nodes ]
		  ifFalse: [ self literal ]
]

{ #category : 'private' }
LDRandomGraphs >> oneOf: aCollection [

	^ aCollection at: (random nextInteger: aCollection size)
]

{ #category : 'private' }
LDRandomGraphs >> predicate [

	(random nextInteger: 5) = 1 ifTrue: [ ^ LDRdf type ].
	^ forXml
		  ifTrue: [ LDIri from: 'http://example.org/' , (self oneOf: #( 'p' 'v#q' '1r' 'a/s.t' 'é' )) ]
		  ifFalse: [ self iri ]
]

{ #category : 'initialization' }
LDRandomGraphs >> setSeed: anInteger [

	random := Random seed: anInteger.
	forXml := false
]

{ #category : 'private' }
LDRandomGraphs >> text [

	^ String
		  new: (random nextInteger: 6) - 1
		  streamContents: [ :stream | (random nextInteger: 6) - 1 timesRepeat: [ stream nextPut: self character ] ]
]
