"
I am IN or NOT IN: whether my first argument has the value of one of the others. When none is equal and one cannot be compared, the result is an error.
"
Class {
	#name : 'LDMembership',
	#superclass : 'LDOperation',
	#instVars : [
		'isNegated'
	],
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'instance creation' }
LDMembership class >> on: anObject in: aCollection [

	^ self new setArguments: { anObject } , (aCollection collect: [ :each | each ] as: Array)
]

{ #category : 'initialization' }
LDMembership >> initialize [

	super initialize.
	isNegated := false
]

{ #category : 'evaluating' }
LDMembership >> is: aTerm in: blocks for: aRow [

	| result |
	result := false.
	blocks do: [ :each |
			| same |
			same := (each value: aRow) ifNotNil: [ :other | aTerm hasSameValueAs: other ].
			same == true ifTrue: [ ^ true ].
			same ifNil: [ result := nil ] ].
	^ result
]

{ #category : 'initialization' }
LDMembership >> negate [

	isNegated := true
]

{ #category : 'evaluating' }
LDMembership >> testBlockIn: aScope [

	| value others |
	value := arguments first valueBlockIn: aScope.
	others := arguments allButFirst collect: [ :each | each valueBlockIn: aScope ].
	^ [ :row |
	  (value value: row) ifNotNil: [ :term | (self is: term in: others for: row) ifNotNil: [ :found | found ~= isNegated ] ] ]
]

{ #category : 'accessing' }
LDMembership >> text [

	^ isNegated
		  ifTrue: [ 'NOT IN' ]
		  ifFalse: [ 'IN' ]
]

{ #category : 'evaluating' }
LDMembership >> valueBlockIn: aScope [

	^ self booleanBlockIn: aScope
]

{ #category : 'writing' }
LDMembership >> writeOn: aSparqlWriter [

	aSparqlWriter
		writeOperand: arguments first;
		nextPutAll: ' ';
		nextPutAll: self text;
		nextPutAll: ' ';
		writeArguments: arguments allButFirst
]
