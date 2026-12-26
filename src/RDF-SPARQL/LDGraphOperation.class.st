"
I am an operation on whole graphs. With SILENT, an error does not stop the update, and I change nothing.

	(LDClear graph: 'http://example.org/old' asIri) beSilent

A graph is given by its LDIri, or by nil for the default graph.
"
Class {
	#name : 'LDGraphOperation',
	#superclass : 'LDUpdateOperation',
	#instVars : [
		'isSilent'
	],
	#category : 'RDF-SPARQL-Updates',
	#package : 'RDF-SPARQL',
	#tag : 'Updates'
}

{ #category : 'building' }
LDGraphOperation >> beSilent [
	"Go on after an error, without a change."

	isSilent := true
]

{ #category : 'running' }
LDGraphOperation >> changeIn: anUpdateRun [

	self subclassResponsibility
]

{ #category : 'initialization' }
LDGraphOperation >> initialize [

	super initialize.
	isSilent := false
]

{ #category : 'testing' }
LDGraphOperation >> isSilent [

	^ isSilent
]

{ #category : 'running' }
LDGraphOperation >> runIn: anUpdateRun [

	isSilent
		ifTrue: [ anUpdateRun trying: [ self changeIn: anUpdateRun ] ]
		ifFalse: [ self changeIn: anUpdateRun ]
]

{ #category : 'writing' }
LDGraphOperation >> word [
	"The word that begins me."

	self subclassResponsibility
]

{ #category : 'writing' }
LDGraphOperation >> writeGraph: anIriOrNil on: aSparqlWriter [

	anIriOrNil ifNil: [ aSparqlWriter nextPutAll: 'DEFAULT' ] ifNotNil: [
			aSparqlWriter
				nextPutAll: 'GRAPH ';
				writeNode: anIriOrNil ]
]

{ #category : 'writing' }
LDGraphOperation >> writeGraphsOn: aSparqlWriter [

	self subclassResponsibility
]

{ #category : 'writing' }
LDGraphOperation >> writeOn: aSparqlWriter [

	aSparqlWriter nextPutAll: self word.
	isSilent ifTrue: [ aSparqlWriter nextPutAll: ' SILENT' ].
	self writeGraphsOn: aSparqlWriter
]
