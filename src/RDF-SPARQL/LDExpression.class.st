"
I am an expression of SPARQL, as in FILTER or BIND. The parser makes me from a text, and a program can make me from messages:

	#age asSparqlExpression >= 18.
	(#name asSparqlExpression call: 'STRLEN') < 10 & (#age asSparqlExpression call: 'BOUND').
	(#price asSparqlExpression * #count) + 2

A symbol is a variable, and any other object is a value. The messages < <= > >= + - * / & | make a new expression. The equality of SPARQL is #isSameValueAs:, because = compares two expressions in Pharo.

My result for one solution is a term, or nil for an error. #valueBlockIn: and #testBlockIn: make the block that computes it.
"
Class {
	#name : 'LDExpression',
	#superclass : 'Object',
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'operators' }
LDExpression >> & anObject [

	^ LDAnd with: self with: anObject
]

{ #category : 'operators' }
LDExpression >> * anObject [

	^ LDArithmetic operator: #* with: self with: anObject
]

{ #category : 'operators' }
LDExpression >> + anObject [

	^ LDArithmetic operator: #+ with: self with: anObject
]

{ #category : 'operators' }
LDExpression >> - anObject [

	^ LDArithmetic operator: #- with: self with: anObject
]

{ #category : 'operators' }
LDExpression >> / anObject [

	^ LDArithmetic operator: #/ with: self with: anObject
]

{ #category : 'operators' }
LDExpression >> < anObject [

	^ LDComparison operator: #< with: self with: anObject
]

{ #category : 'operators' }
LDExpression >> <= anObject [

	^ LDComparison operator: #'<=' with: self with: anObject
]

{ #category : 'operators' }
LDExpression >> > anObject [

	^ LDComparison operator: #> with: self with: anObject
]

{ #category : 'operators' }
LDExpression >> >= anObject [

	^ LDComparison operator: #'>=' with: self with: anObject
]

{ #category : 'enumerating' }
LDExpression >> aggregatesDo: aBlock [
	"Each aggregate in me."

	
]

{ #category : 'converting' }
LDExpression >> asSparqlExpression [

	^ self
]

{ #category : 'evaluating' }
LDExpression >> booleanBlockIn: aScope [
	"The result of my test, as a literal."

	| test |
	test := self testBlockIn: aScope.
	^ [ :row | (test value: row) ifNotNil: [ :result | result asRdfTerm ] ]
]

{ #category : 'operators' }
LDExpression >> call: aFunctionName [
	"The function by its word in SPARQL, or by its IRI."

	^ self call: aFunctionName with: #(  )
]

{ #category : 'operators' }
LDExpression >> call: aFunctionName with: anArray [
	"I am the first argument, and the array has the others."

	^ LDFunctionCall named: aFunctionName with: { self } , anArray
]

{ #category : 'planning' }
LDExpression >> conjuncts [
	"The conditions that must all be true for me to be true."

	^ { self }
]

{ #category : 'testing' }
LDExpression >> hasAggregate [

	self aggregatesDo: [ :each | ^ true ].
	^ false
]

{ #category : 'operators' }
LDExpression >> isIn: aCollection [

	^ LDMembership on: self in: aCollection
]

{ #category : 'testing' }
LDExpression >> isOperation [

	^ false
]

{ #category : 'operators' }
LDExpression >> isOtherValueThan: anObject [
	"The != of SPARQL."

	^ LDComparison operator: #'!=' with: self with: anObject
]

{ #category : 'testing' }
LDExpression >> isPath [

	^ false
]

{ #category : 'operators' }
LDExpression >> isSameValueAs: anObject [
	"The = of SPARQL."

	^ LDComparison operator: #= with: self with: anObject
]

{ #category : 'testing' }
LDExpression >> isVariable [

	^ false
]

{ #category : 'operators' }
LDExpression >> not [

	^ LDNot on: self
]

{ #category : 'printing' }
LDExpression >> printOn: aStream [

	aStream << self class name << '(' << (LDSparqlWriter textOf: self) << ')'
]

{ #category : 'evaluating' }
LDExpression >> testBlockIn: aScope [
	"A block that takes a row and answers true, false, or nil for an error."

	| block |
	block := self valueBlockIn: aScope.
	^ [ :row | (block value: row) ifNotNil: [ :term | term effectiveBoolean ] ]
]

{ #category : 'evaluating' }
LDExpression >> valueBlockIn: aScope [
	"A block that takes a row and answers my value, or nil for an error."

	^ self subclassResponsibility
]

{ #category : 'enumerating' }
LDExpression >> variables [
	"Every variable that I mention."

	| found |
	found := Set new.
	self variablesDo: [ :each | found add: each ].
	^ found
]

{ #category : 'enumerating' }
LDExpression >> variablesDo: aBlock [
	"Each variable that I mention. One can come twice."

	
]

{ #category : 'enumerating' }
LDExpression >> variablesOutsideAggregatesDo: aBlock [
	"The variables that need one value for a whole group. Those of the pattern of EXISTS are not among them."

	self variablesDo: aBlock
]

{ #category : 'writing' }
LDExpression >> writeOn: aSparqlWriter [

	self subclassResponsibility
]

{ #category : 'operators' }
LDExpression >> | anObject [

	^ LDOr with: self with: anObject
]
