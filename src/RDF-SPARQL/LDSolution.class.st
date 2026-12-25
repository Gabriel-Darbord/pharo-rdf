"
I am one solution of a query. I answer the term of a variable by its name. A variable without a value, as after OPTIONAL, gives nil with #at:ifAbsent: only.

	aSolution at: #name
"
Class {
	#name : 'LDSolution',
	#superclass : 'Object',
	#instVars : [
		'variables',
		'values'
	],
	#category : 'RDF-SPARQL-Results',
	#package : 'RDF-SPARQL',
	#tag : 'Results'
}

{ #category : 'instance creation' }
LDSolution class >> variables: names values: terms [

	^ self basicNew setVariables: names values: terms
]

{ #category : 'comparing' }
LDSolution >> = anObject [
	"The same names with the same terms."

	^ self class == anObject class and: [ variables = anObject variables and: [ values = anObject values ] ]
]

{ #category : 'accessing' }
LDSolution >> at: aName [
	"The term, as an LDTerm. Signal KeyNotFound when the variable has no value in this solution."

	^ self at: aName ifAbsent: [ KeyNotFound signalFor: aName in: self ]
]

{ #category : 'accessing' }
LDSolution >> at: aName ifAbsent: aBlock [

	| index |
	index := variables indexOf: aName asString.
	index = 0 ifTrue: [ ^ aBlock value ].
	^ (values at: index) ifNil: aBlock
]

{ #category : 'accessing' }
LDSolution >> at: aName ifPresent: aBlock ifAbsent: otherBlock [

	^ aBlock value: (self at: aName ifAbsent: [ ^ otherBlock value ])
]

{ #category : 'comparing' }
LDSolution >> hash [

	^ values hash
]

{ #category : 'testing' }
LDSolution >> includes: aName [
	"Whether the variable has a value."

	self at: aName ifAbsent: [ ^ false ].
	^ true
]

{ #category : 'enumerating' }
LDSolution >> keysAndValuesDo: aBlock [
	"Give the name and the term of each variable that has a value."

	variables with: values do: [ :name :value | value ifNotNil: [ aBlock value: name value: value ] ]
]

{ #category : 'printing' }
LDSolution >> printOn: aStream [

	aStream << self class name << '('.
	self keysAndValuesDo: [ :name :value | aStream << '?' << name << ' ' << value asNTriples << ' ' ].
	aStream << ')'
]

{ #category : 'initialization' }
LDSolution >> setVariables: names values: terms [

	variables := names.
	values := terms
]

{ #category : 'accessing' }
LDSolution >> values [

	^ values
]

{ #category : 'accessing' }
LDSolution >> variables [

	^ variables
]
