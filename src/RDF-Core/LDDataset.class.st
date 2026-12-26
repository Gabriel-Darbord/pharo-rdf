"
I am a default graph, and other graphs that have names.

	| dataset |
	dataset := LDDataset new.
	dataset defaultGraph add: { 'http://example.org/ana' asIri. LDRdfs label. 'Ana' }.
	(dataset graphNamed: 'http://example.org/g' asIri) add: { 'http://example.org/bob' asIri. LDRdfs label. 'Bob' }.
	dataset quads

A named graph can be empty. #isIsomorphicTo: does not look at empty graphs.
"
Class {
	#name : 'LDDataset',
	#superclass : 'Object',
	#instVars : [
		'defaultGraph',
		'namedGraphs'
	],
	#category : 'RDF-Core-Graphs',
	#package : 'RDF-Core',
	#tag : 'Graphs'
}

{ #category : 'adding' }
LDDataset >> add: aQuad [
	"Add an LDQuad, or a fact to the default graph."

	| quad |
	quad := aQuad asRdfTriple.
	(self graphOf: quad graph) add: quad.
	^ aQuad
]

{ #category : 'adding' }
LDDataset >> addSubject: aSubject predicate: aPredicate object: anObject graph: aName [

	^ (self graphOf: aName) addSubject: aSubject predicate: aPredicate object: anObject
]

{ #category : 'converting' }
LDDataset >> asDataset [

	^ self
]

{ #category : 'accessing' }
LDDataset >> defaultGraph [

	^ defaultGraph
]

{ #category : 'accessing' }
LDDataset >> graphNamed: aName [
	"The graph with this name. It is made when there is none, and has the same prefixes as all others."

	^ namedGraphs at: aName asRdfTerm ifAbsentPut: [ LDGraph new setPrefixes: self prefixes ]
]

{ #category : 'accessing' }
LDDataset >> graphNamed: aName ifAbsent: aBlock [

	^ namedGraphs at: aName ifAbsent: aBlock
]

{ #category : 'accessing' }
LDDataset >> graphNamed: aName put: aGraph [

	^ namedGraphs at: aName put: aGraph
]

{ #category : 'accessing' }
LDDataset >> graphNames [

	^ namedGraphs keys
]

{ #category : 'accessing' }
LDDataset >> graphOf: aName [
	"The graph with this name, or the default graph when the name is nil."

	^ aName ifNil: [ defaultGraph ] ifNotNil: [ self graphNamed: aName ]
]

{ #category : 'initialization' }
LDDataset >> initialize [

	super initialize.
	defaultGraph := LDGraph new.
	namedGraphs := Dictionary new
]

{ #category : 'testing' }
LDDataset >> isEmpty [

	^ self size = 0
]

{ #category : 'comparing' }
LDDataset >> isIsomorphicTo: aDataset [

	^ self size = aDataset size and: [ (LDIsomorphism from: self to: aDataset) mapping isNotNil ]
]

{ #category : 'enumerating' }
LDDataset >> namedGraphsDo: aBlock [
	"Give each name with its graph."

	namedGraphs keysAndValuesDo: aBlock
]

{ #category : 'copying' }
LDDataset >> postCopy [

	super postCopy.
	defaultGraph := defaultGraph copy.
	namedGraphs := namedGraphs collect: [ :each | each copy ]
]

{ #category : 'accessing' }
LDDataset >> prefixes [

	^ defaultGraph prefixes
]

{ #category : 'printing' }
LDDataset >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPutAll: ' (';
		print: self size;
		nextPutAll: ' facts, ';
		print: namedGraphs size;
		nextPutAll: ' named graphs)'
]

{ #category : 'enumerating' }
LDDataset >> quads [

	| quads |
	quads := OrderedCollection new.
	self quadsDo: [ :subject :predicate :object :graph |
		quads add: ((LDQuad new setSubject: subject predicate: predicate object: object) setGraph: graph) ].
	^ quads
]

{ #category : 'enumerating' }
LDDataset >> quadsDo: aBlock [
	"Give the subject, the predicate, the object and the name of the graph, which is nil for the default graph."

	defaultGraph quadsDo: aBlock.
	namedGraphs keysAndValuesDo: [ :name :graph |
			graph
				matchSubject: nil
				predicate: nil
				object: nil
				do: [ :subject :predicate :object |
						aBlock
							value: subject
							value: predicate
							value: object
							value: name ] ]
]

{ #category : 'removing' }
LDDataset >> removeGraphNamed: aName [
	"Answer the graph, or nil when there was none."

	^ namedGraphs removeKey: aName ifAbsent: [ nil ]
]

{ #category : 'initialization' }
LDDataset >> setDefaultGraph: aGraph [

	defaultGraph := aGraph
]

{ #category : 'accessing' }
LDDataset >> size [
	"The number of facts in all graphs."

	^ namedGraphs inject: defaultGraph size into: [ :sum :each | sum + each size ]
]

{ #category : 'converting' }
LDDataset >> unionGraph [
	"A new graph with the facts of all my graphs."

	| union |
	union := LDGraph new.
	self quadsDo: [ :subject :predicate :object :graph | union addSubject: subject predicate: predicate object: object ].
	union prefixes addAll: self prefixes.
	^ union
]
