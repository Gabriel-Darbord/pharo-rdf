"
I look for two nodes with an LDPath between them.
"
Class {
	#name : 'LDPathPattern',
	#superclass : 'LDPattern',
	#instVars : [
		'subject',
		'path',
		'object'
	],
	#category : 'RDF-SPARQL-Patterns',
	#package : 'RDF-SPARQL',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
LDPathPattern class >> subject: aSubject path: aPath object: anObject [

	^ self basicNew setSubject: aSubject path: aPath object: anObject
]

{ #category : 'planning' }
LDPathPattern >> addStepsTo: aChain [

	| needsNode |
	needsNode := path canBeEmpty and: [ (self isOpenIn: aChain at: subject) and: [ self isOpenIn: aChain at: object ] ].
	aChain
		addStepOver: {
				subject.
				object }
		with: [ :places |
				LDPathStep
					source: aChain source
					pattern: self
					places: places
					needsNode: needsNode ]
]

{ #category : 'planning' }
LDPathPattern >> estimateIn: aChain [

	| graph count nodes |
	graph := aChain graph.
	count := path estimateFactsIn: graph.
	nodes := (graph subjectCount min: count) max: 1.
	(aChain hasValueFor: subject) ifTrue: [ count := count / nodes ].
	(aChain hasValueFor: object) ifTrue: [ count := count / nodes ].
	^ count asFloat
]

{ #category : 'planning' }
LDPathPattern >> isOpenIn: aChain at: aTermOrVariable [
	"A parameter counts as a term."

	^ aTermOrVariable isVariable and: [ (aChain frame hasParameter: aTermOrVariable) not ]
]

{ #category : 'accessing' }
LDPathPattern >> object [

	^ object
]

{ #category : 'comparing' }
LDPathPattern >> parts [

	^ {
		  subject.
		  path.
		  object }
]

{ #category : 'accessing' }
LDPathPattern >> path [

	^ path
]

{ #category : 'initialization' }
LDPathPattern >> setSubject: aSubject path: aPath object: anObject [

	subject := aSubject.
	path := aPath.
	object := anObject
]

{ #category : 'rewriting' }
LDPathPattern >> simplifiedIn: aNamer [

	| patterns |
	patterns := path patternsFrom: subject to: object in: aNamer.
	^ patterns size = 1
		  ifTrue: [ patterns first ]
		  ifFalse: [ LDJoin of: patterns ]
]

{ #category : 'accessing' }
LDPathPattern >> subject [

	^ subject
]

{ #category : 'enumerating' }
LDPathPattern >> variablesDo: aBlock [

	subject isVariable ifTrue: [ aBlock value: subject ].
	object isVariable ifTrue: [ aBlock value: object ]
]

{ #category : 'writing' }
LDPathPattern >> writeOn: aSparqlWriter [

	aSparqlWriter
		writeNode: subject;
		nextPutAll: ' '.
	path writeOn: aSparqlWriter.
	aSparqlWriter
		nextPutAll: ' ';
		writeNode: object;
		nextPutAll: ' .'
]
