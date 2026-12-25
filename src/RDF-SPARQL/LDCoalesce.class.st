"
I am a function that decides by myself which arguments to compute: BOUND, IF or COALESCE.
"
Class {
	#name : 'LDCoalesce',
	#superclass : 'LDFunctionCall',
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'evaluating' }
LDCoalesce >> firstValueOf: blocks for: aRow [

	blocks do: [ :each | (each value: aRow) ifNotNil: [ :term | ^ term ] ].
	^ nil
]

{ #category : 'evaluating' }
LDCoalesce >> valueBlockIn: aScope [

	| blocks |
	blocks := arguments collect: [ :each | each valueBlockIn: aScope ].
	^ [ :row | self firstValueOf: blocks for: row ]
]
