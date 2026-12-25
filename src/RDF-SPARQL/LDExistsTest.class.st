"
I am EXISTS or NOT EXISTS: whether my pattern has a solution when the values of the solution at hand take the place of its variables.
"
Class {
	#name : 'LDExistsTest',
	#superclass : 'LDExpression',
	#instVars : [
		'pattern',
		'isNegated'
	],
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'instance creation' }
LDExistsTest class >> notOn: aPattern [

	^ self basicNew setPattern: aPattern isNegated: true
]

{ #category : 'instance creation' }
LDExistsTest class >> on: aPattern [

	^ self basicNew setPattern: aPattern isNegated: false
]

{ #category : 'comparing' }
LDExistsTest >> = anObject [

	^ self class == anObject class and: [ isNegated = anObject isNegated and: [ pattern = anObject pattern ] ]
]

{ #category : 'comparing' }
LDExistsTest >> hash [

	^ pattern hash bitXor: isNegated hash
]

{ #category : 'accessing' }
LDExistsTest >> isNegated [

	^ isNegated
]

{ #category : 'accessing' }
LDExistsTest >> pattern [

	^ pattern
]

{ #category : 'initialization' }
LDExistsTest >> setPattern: aPattern isNegated: aBoolean [

	pattern := aPattern.
	isNegated := aBoolean
]

{ #category : 'evaluating' }
LDExistsTest >> testBlockIn: aScope [

	| plan |
	plan := aScope planInside: pattern.
	^ isNegated
		  ifTrue: [ [ :row | (plan hasSolutionFor: row) not ] ]
		  ifFalse: [ [ :row | plan hasSolutionFor: row ] ]
]

{ #category : 'evaluating' }
LDExistsTest >> valueBlockIn: aScope [

	^ self booleanBlockIn: aScope
]

{ #category : 'enumerating' }
LDExistsTest >> variablesDo: aBlock [

	pattern mentionedVariablesDo: aBlock
]

{ #category : 'enumerating' }
LDExistsTest >> variablesOutsideAggregatesDo: aBlock [

	
]

{ #category : 'writing' }
LDExistsTest >> writeOn: aSparqlWriter [

	aSparqlWriter nextPutAll: (isNegated
			 ifTrue: [ 'NOT EXISTS ' ]
			 ifFalse: [ 'EXISTS ' ]).
	aSparqlWriter writeGroup: pattern
]
