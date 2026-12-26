"
I am an operator of logic. SPARQL has three answers: true, false, and an error. An error does not matter when the other side decides: false && error is false, and true || error is true.
"
Class {
	#name : 'LDNot',
	#superclass : 'LDOperation',
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'evaluating' }
LDNot >> testBlockIn: aScope [

	| test |
	test := arguments first testBlockIn: aScope.
	^ [ :row | (test value: row) ifNotNil: [ :result | result not ] ]
]

{ #category : 'accessing' }
LDNot >> text [

	^ '!'
]

{ #category : 'evaluating' }
LDNot >> valueBlockIn: aScope [

	^ self booleanBlockIn: aScope
]
