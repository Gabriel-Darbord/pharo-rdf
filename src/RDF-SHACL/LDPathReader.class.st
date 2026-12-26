"
I read a path from a graph of shapes, where SHACL writes it with facts.

	| graph |
	graph := LDGraph fromTurtle: '@prefix sh: <http://www.w3.org/ns/shacl#> . @prefix : <http://example.org/> .
		:shape sh:path ( :knows [ sh:inversePath :worksFor ] ) .'.
	(LDPathReader on: graph) at: (graph objectsOf: 'http://example.org/shape' asIri predicate: (LDShacl iri: #path)) anyOne

I also write an LDPath as such facts, for the report.
"
Class {
	#name : 'LDPathReader',
	#superclass : 'Object',
	#instVars : [
		'graph',
		'open'
	],
	#category : 'RDF-SHACL-Reading',
	#package : 'RDF-SHACL',
	#tag : 'Reading'
}

{ #category : 'accessing' }
LDPathReader class >> forms [
	"What a path can be, with a block that takes the reader and the value."

	^ OrderedDictionary newFromPairs: {
			  #alternativePath.
			  [ :reader :value | LDAlternativePath of: (reader readListAt: value) ].
			  #inversePath.
			  [ :reader :value | (reader at: value) inverse ].
			  #zeroOrMorePath.
			  [ :reader :value | (reader at: value) zeroOrMore ].
			  #oneOrMorePath.
			  [ :reader :value | (reader at: value) oneOrMore ].
			  #zeroOrOnePath.
			  [ :reader :value | (reader at: value) zeroOrOne ] }
]

{ #category : 'instance creation' }
LDPathReader class >> on: aGraph [

	^ self new setGraph: aGraph
]

{ #category : 'reading' }
LDPathReader >> at: aNode [
	"The LDPath of the node. Signal an LDError when it is none, or when it leads back to itself."

	| path |
	aNode isIri ifTrue: [ ^ aNode asPath ].
	(aNode isLiteralTerm or: [ open includes: aNode ]) ifTrue: [ self refuse: aNode ].
	open add: aNode.
	path := (graph objectsOf: aNode predicate: LDRdf first)
		        ifEmpty: [ self readStepAt: aNode ]
		        ifNotEmpty: [ LDSequencePath of: (self readListAt: aNode) ].
	open remove: aNode.
	^ path
]

{ #category : 'reading' }
LDPathReader >> readListAt: aNode [
	"A sequence and a choice have two paths at least."

	| nodes |
	nodes := graph list: aNode.
	nodes size < 2 ifTrue: [ self refuse: aNode ].
	^ nodes collect: [ :each | self at: each ] as: Array
]

{ #category : 'reading' }
LDPathReader >> readStepAt: aNode [
	"A blank node with one of the names of SHACL for a path."

	self class forms keysAndValuesDo: [ :name :block |
			| values |
			values := graph objectsOf: aNode predicate: (LDShacl iri: name).
			values size > 1 ifTrue: [ self refuse: aNode ].
			values ifNotEmpty: [ ^ block value: self value: values anyOne ] ].
	self refuse: aNode
]

{ #category : 'private' }
LDPathReader >> refuse: aNode [

	LDError signal: 'This is not a path of SHACL: ' , aNode asNTriples
]

{ #category : 'initialization' }
LDPathReader >> setGraph: aGraph [

	graph := aGraph.
	open := Set new
]
