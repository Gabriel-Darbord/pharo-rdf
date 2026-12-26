"
I am MOVE: the target loses its own facts, and the source is dropped.

	LDMove from: 'http://example.org/new' asIri to: nil
"
Class {
	#name : 'LDMove',
	#superclass : 'LDCopy',
	#category : 'RDF-SPARQL-Updates',
	#package : 'RDF-SPARQL',
	#tag : 'Updates'
}

{ #category : 'running' }
LDMove >> transfer: aGraph in: anUpdateRun [

	super transfer: aGraph in: anUpdateRun.
	source ifNil: [ anUpdateRun clearGraph: nil ] ifNotNil: [ anUpdateRun dropGraph: source ]
]

{ #category : 'writing' }
LDMove >> word [

	^ 'MOVE'
]
