"
I am DROP: I take out graphs together with their names.

	LDDrop graph: 'http://example.org/old' asIri
"
Class {
	#name : 'LDDrop',
	#superclass : 'LDClear',
	#category : 'RDF-SPARQL-Updates',
	#package : 'RDF-SPARQL',
	#tag : 'Updates'
}

{ #category : 'running' }
LDDrop >> emptyGraph: anIriOrNil in: anUpdateRun [
	"The default graph is always there. It can only become empty."

	anIriOrNil ifNil: [ ^ anUpdateRun clearGraph: nil ].
	anUpdateRun dropGraph: anIriOrNil
]

{ #category : 'writing' }
LDDrop >> word [

	^ 'DROP'
]
