"
I am a function that decides by myself which arguments to compute: BOUND, IF or COALESCE.
"
Class {
	#name : 'LDBoundTest',
	#superclass : 'LDFunctionCall',
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'evaluating' }
LDBoundTest >> testBlockIn: aScope [

	| value |
	value := arguments first valueBlockIn: aScope.
	^ [ :row | (value value: row) isNotNil ]
]

{ #category : 'evaluating' }
LDBoundTest >> valueBlockIn: aScope [

	^ self booleanBlockIn: aScope
]
