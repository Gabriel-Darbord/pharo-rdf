"
I am ADD: the target keeps its own facts.

	LDAdd from: 'http://example.org/new' asIri to: nil
"
Class {
	#name : 'LDAdd',
	#superclass : 'LDTransfer',
	#category : 'RDF-SPARQL-Updates',
	#package : 'RDF-SPARQL',
	#tag : 'Updates'
}

{ #category : 'writing' }
LDAdd >> word [

	^ 'ADD'
]
