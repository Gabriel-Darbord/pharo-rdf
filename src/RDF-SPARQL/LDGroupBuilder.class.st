"
I put together what stands between two braces of a query, in the order of the text.

An OPTIONAL, a MINUS and a BIND go with all that comes before them. A FILTER goes with the whole group, wherever it stands. My #scope has the variables that the text so far can bind: a BIND cannot use one of them again.
"
Class {
	#name : 'LDGroupBuilder',
	#superclass : 'Object',
	#instVars : [
		'parts',
		'conditions',
		'scope'
	],
	#category : 'RDF-SPARQL-Reading',
	#package : 'RDF-SPARQL',
	#tag : 'Reading'
}

{ #category : 'adding' }
LDGroupBuilder >> add: aPattern [

	aPattern variablesDo: [ :each | scope add: each ].
	parts add: aPattern
]

{ #category : 'adding' }
LDGroupBuilder >> addCondition: anExpression [

	conditions add: anExpression
]

{ #category : 'adding' }
LDGroupBuilder >> addMinus: aPattern [

	self continueWith: (LDMinus on: self joined without: aPattern)
]

{ #category : 'adding' }
LDGroupBuilder >> addOptional: aPattern [

	aPattern variablesDo: [ :each | scope add: each ].
	self continueWith: (LDOptional on: self joined with: aPattern)
]

{ #category : 'adding' }
LDGroupBuilder >> bind: anExpression as: aVariable [

	scope add: aVariable.
	self continueWith: (LDBind on: self joined variable: aVariable expression: anExpression)
]

{ #category : 'private' }
LDGroupBuilder >> continueWith: aPattern [

	parts := OrderedCollection with: aPattern
]

{ #category : 'initialization' }
LDGroupBuilder >> initialize [

	super initialize.
	parts := OrderedCollection new.
	conditions := OrderedCollection new.
	scope := Set new
]

{ #category : 'private' }
LDGroupBuilder >> joined [

	^ LDJoin allOf: parts
]

{ #category : 'accessing' }
LDGroupBuilder >> pattern [

	^ conditions ifEmpty: [ self joined ] ifNotEmpty: [ LDFilter on: self joined conditions: conditions ]
]

{ #category : 'accessing' }
LDGroupBuilder >> scope [

	^ scope
]
