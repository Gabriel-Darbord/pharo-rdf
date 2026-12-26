"
I am a function that decides by myself which arguments to compute: BOUND, IF or COALESCE.
"
Class {
	#name : 'LDConditional',
	#superclass : 'LDFunctionCall',
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'evaluating' }
LDConditional >> valueBlockIn: aScope [

	| test yes no |
	test := arguments first testBlockIn: aScope.
	yes := arguments second valueBlockIn: aScope.
	no := arguments third valueBlockIn: aScope.
	^ [ :row |
		  (test value: row) ifNotNil: [ :result |
				  (result
					   ifTrue: [ yes ]
					   ifFalse: [ no ]) value: row ] ]
]
