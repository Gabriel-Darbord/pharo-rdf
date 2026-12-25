"
I am CREATE: I make a named graph without facts. It is an error when there is one with that name.

	LDCreate graph: 'http://example.org/new' asIri
"
Class {
	#name : 'LDCreate',
	#superclass : 'LDGraphOperation',
	#instVars : [
		'target'
	],
	#category : 'RDF-SPARQL-Updates',
	#package : 'RDF-SPARQL',
	#tag : 'Updates'
}

{ #category : 'instance creation' }
LDCreate class >> graph: anIri [

	^ self new setTarget: anIri asIri
]

{ #category : 'running' }
LDCreate >> changeIn: anUpdateRun [

	(anUpdateRun hasGraph: target) ifTrue: [ LDError signal: 'There is already a graph <{1}>.' format: { target value } ].
	anUpdateRun makeGraph: target
]

{ #category : 'comparing' }
LDCreate >> parts [

	^ {
		  target.
		  isSilent }
]

{ #category : 'initialization' }
LDCreate >> setTarget: anIri [

	target := anIri
]

{ #category : 'accessing' }
LDCreate >> target [

	^ target
]

{ #category : 'writing' }
LDCreate >> word [

	^ 'CREATE'
]

{ #category : 'writing' }
LDCreate >> writeGraphsOn: aSparqlWriter [

	aSparqlWriter nextPutAll: ' '.
	self writeGraph: target on: aSparqlWriter
]
