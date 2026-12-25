"
I am an expression made of other expressions, my arguments. My subclasses are the operators and the calls of functions.
"
Class {
	#name : 'LDOperation',
	#superclass : 'LDExpression',
	#instVars : [
		'arguments'
	],
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'instance creation' }
LDOperation class >> on: anObject [

	^ self basicNew setArguments: { anObject }
]

{ #category : 'instance creation' }
LDOperation class >> with: anObject with: otherObject [

	^ self basicNew setArguments: {
			  anObject.
			  otherObject }
]

{ #category : 'comparing' }
LDOperation >> = anObject [

	^ self class == anObject class and: [ arguments = anObject arguments and: [ self text = anObject text ] ]
]

{ #category : 'enumerating' }
LDOperation >> aggregatesDo: aBlock [

	arguments do: [ :each | each aggregatesDo: aBlock ]
]

{ #category : 'accessing' }
LDOperation >> arguments [

	^ arguments
]

{ #category : 'comparing' }
LDOperation >> hash [

	^ arguments hash bitXor: self class hash
]

{ #category : 'testing' }
LDOperation >> isOperation [

	^ true
]

{ #category : 'initialization' }
LDOperation >> setArguments: aCollection [

	arguments := aCollection collect: [ :each | each asSparqlExpression ] as: Array
]

{ #category : 'accessing' }
LDOperation >> text [
	"My operator, or the name of my function."

	^ self subclassResponsibility
]

{ #category : 'enumerating' }
LDOperation >> variablesDo: aBlock [

	arguments do: [ :each | each variablesDo: aBlock ]
]

{ #category : 'enumerating' }
LDOperation >> variablesOutsideAggregatesDo: aBlock [

	arguments do: [ :each | each variablesOutsideAggregatesDo: aBlock ]
]

{ #category : 'writing' }
LDOperation >> writeOn: aSparqlWriter [

	aSparqlWriter writeOperation: self text with: arguments
]
