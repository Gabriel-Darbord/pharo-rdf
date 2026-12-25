"
I am a variable that no result shows: a blank node of a pattern, or the node between two steps of a path. My name cannot be written in a query, so I am never the same as a variable of its text.
"
Class {
	#name : 'LDHiddenVariable',
	#superclass : 'LDVariable',
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'testing' }
LDHiddenVariable >> isHidden [

	^ true
]

{ #category : 'writing' }
LDHiddenVariable >> writeOn: aSparqlWriter [

	aSparqlWriter
		nextPutAll: '_:';
		nextPutAll: name
]
