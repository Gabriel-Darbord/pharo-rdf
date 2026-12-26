"
I am CLEAR: I take all facts out of graphs. My target is the LDIri of a graph, or one of the symbols #DEFAULT, #NAMED and #ALL.

	LDClear all
"
Class {
	#name : 'LDClear',
	#superclass : 'LDGraphOperation',
	#instVars : [
		'target'
	],
	#category : 'RDF-SPARQL-Updates',
	#package : 'RDF-SPARQL',
	#tag : 'Updates'
}

{ #category : 'instance creation' }
LDClear class >> all [

	^ self new setTarget: #ALL
]

{ #category : 'instance creation' }
LDClear class >> default [

	^ self new setTarget: #DEFAULT
]

{ #category : 'instance creation' }
LDClear class >> graph: anIri [

	^ self new setTarget: anIri asIri
]

{ #category : 'instance creation' }
LDClear class >> named [
	"All named graphs."

	^ self new setTarget: #NAMED
]

{ #category : 'accessing' }
LDClear class >> targets [

	^ #( DEFAULT NAMED ALL )
]

{ #category : 'running' }
LDClear >> changeIn: anUpdateRun [

	target = #NAMED ifFalse: [ target = #ALL ifFalse: [ ^ self emptyGraph: (target = #DEFAULT ifFalse: [ target ]) in: anUpdateRun ] ].
	anUpdateRun dataset graphNames do: [ :each | self emptyGraph: each in: anUpdateRun ].
	target = #ALL ifTrue: [ self emptyGraph: nil in: anUpdateRun ]
]

{ #category : 'running' }
LDClear >> emptyGraph: anIriOrNil in: anUpdateRun [

	anUpdateRun clearGraph: anIriOrNil
]

{ #category : 'comparing' }
LDClear >> parts [

	^ {
		  target.
		  isSilent }
]

{ #category : 'initialization' }
LDClear >> setTarget: anIriOrSymbol [

	target := anIriOrSymbol
]

{ #category : 'accessing' }
LDClear >> target [

	^ target
]

{ #category : 'writing' }
LDClear >> word [

	^ 'CLEAR'
]

{ #category : 'writing' }
LDClear >> writeGraphsOn: aSparqlWriter [

	aSparqlWriter nextPutAll: ' '.
	target isSymbol
		ifTrue: [ aSparqlWriter nextPutAll: target ]
		ifFalse: [ self writeGraph: target on: aSparqlWriter ]
]
