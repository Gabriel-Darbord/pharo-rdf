"
I am LOAD: I add the facts of a file on the web. A block of the program reads it, see LDQueryOptions>>#fetchGraphsWith:. Without a block I am an error.

	LDLoad from: 'http://example.org/people.ttl' asIri to: nil
"
Class {
	#name : 'LDLoad',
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
LDLoad class >> from: anIri to: anIriOrNil [

	^ self new setSource: anIri asIri target: (anIriOrNil ifNotNil: [ :each | each asIri ])
]

{ #category : 'running' }
LDLoad >> changeIn: anUpdateRun [

	anUpdateRun addAll: (anUpdateRun options graphAt: source) to: target
]

{ #category : 'comparing' }
LDLoad >> parts [

	^ {
		  source.
		  target.
		  isSilent }
]

{ #category : 'initialization' }
LDLoad >> setSource: anIri target: anIriOrNil [

	source := anIri.
	target := anIriOrNil
]

{ #category : 'accessing' }
LDLoad >> source [

	^ source
]

{ #category : 'accessing' }
LDLoad >> target [
	"The name of the graph that gets the facts, or nil for the default graph."

	^ target
]

{ #category : 'writing' }
LDLoad >> word [

	^ 'LOAD'
]

{ #category : 'writing' }
LDLoad >> writeGraphsOn: aSparqlWriter [

	aSparqlWriter
		nextPutAll: ' ';
		writeNode: source.
	target ifNil: [ ^ self ].
	aSparqlWriter nextPutAll: ' INTO '.
	self writeGraph: target on: aSparqlWriter
]
