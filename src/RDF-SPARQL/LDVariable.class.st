"
I am a variable of a query, known by my name. The text ?age and the text $age are the same variable.

	LDVariable named: 'age'.
	#age asSparqlExpression
"
Class {
	#name : 'LDVariable',
	#superclass : 'LDExpression',
	#instVars : [
		'name'
	],
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'instance creation' }
LDVariable class >> named: aString [

	^ self basicNew setName: aString
]

{ #category : 'comparing' }
LDVariable >> = anObject [

	^ self == anObject or: [ self class == anObject class and: [ name = anObject name ] ]
]

{ #category : 'converting' }
LDVariable >> asSparqlNode [

	^ self
]

{ #category : 'comparing' }
LDVariable >> hash [

	^ name hash
]

{ #category : 'testing' }
LDVariable >> isHidden [

	^ false
]

{ #category : 'testing' }
LDVariable >> isVariable [

	^ true
]

{ #category : 'accessing' }
LDVariable >> name [

	^ name
]

{ #category : 'initialization' }
LDVariable >> setName: aString [

	name := aString asString
]

{ #category : 'evaluating' }
LDVariable >> valueBlockIn: aScope [

	^ (aScope placeOf: self) ifNil: [ [ :row | nil ] ] ifNotNil: [ :place | [ :row | row at: place ] ]
]

{ #category : 'enumerating' }
LDVariable >> variablesDo: aBlock [

	aBlock value: self
]

{ #category : 'writing' }
LDVariable >> writeOn: aSparqlWriter [

	aSparqlWriter
		nextPutAll: '?';
		nextPutAll: name
]
