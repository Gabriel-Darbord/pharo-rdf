"
I put the facts of one graph in another. My subclasses are ADD, COPY and MOVE. The graph nil is the default graph.
"
Class {
	#name : 'LDTransfer',
	#superclass : 'LDGraphOperation',
	#instVars : [
		'source',
		'target'
	],
	#category : 'RDF-SPARQL-Updates',
	#package : 'RDF-SPARQL',
	#tag : 'Updates'
}

{ #category : 'instance creation' }
LDTransfer class >> from: anIriOrNil to: anotherIriOrNil [
	"The name nil is the default graph."

	^ self new setSource: (anIriOrNil ifNotNil: [ :each | each asIri ]) target: (anotherIriOrNil ifNotNil: [ :each | each asIri ])
]

{ #category : 'running' }
LDTransfer >> changeIn: anUpdateRun [

	| graph |
	graph := anUpdateRun existingGraph: source.
	source = target ifTrue: [ ^ self ].
	self transfer: graph in: anUpdateRun
]

{ #category : 'comparing' }
LDTransfer >> parts [

	^ {
		  source.
		  target.
		  isSilent }
]

{ #category : 'initialization' }
LDTransfer >> setSource: anIriOrNil target: anotherIriOrNil [

	source := anIriOrNil.
	target := anotherIriOrNil
]

{ #category : 'accessing' }
LDTransfer >> source [

	^ source
]

{ #category : 'accessing' }
LDTransfer >> target [

	^ target
]

{ #category : 'running' }
LDTransfer >> transfer: aGraph in: anUpdateRun [
	"The source and the target are two graphs here."

	anUpdateRun addAll: aGraph to: target
]

{ #category : 'writing' }
LDTransfer >> writeGraphsOn: aSparqlWriter [

	aSparqlWriter nextPutAll: ' '.
	self writeGraph: source on: aSparqlWriter.
	aSparqlWriter nextPutAll: ' TO '.
	self writeGraph: target on: aSparqlWriter
]
