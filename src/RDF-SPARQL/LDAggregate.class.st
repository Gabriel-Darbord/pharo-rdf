"
I am a value computed from all solutions of a group: COUNT, SUM, MIN, MAX, AVG, SAMPLE or GROUP_CONCAT. My expression is nil for COUNT(*).

	LDAggregate named: 'COUNT' on: #person.
	(LDAggregate named: 'GROUP_CONCAT' on: #name) distinct; separator: ', '

I have no value for one solution. The query computes me for each group, with an LDCollector, and then puts my value in the place that it keeps for me.
"
Class {
	#name : 'LDAggregate',
	#superclass : 'LDExpression',
	#instVars : [
		'name',
		'expression',
		'isDistinct',
		'separator'
	],
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'instance creation' }
LDAggregate class >> countAll [
	"COUNT(*): the number of solutions."

	^ self basicNew setName: 'COUNT' expression: nil
]

{ #category : 'instance creation' }
LDAggregate class >> named: aName on: anObject [

	| word |
	word := aName asUppercase asString.
	(self names includes: word) ifFalse: [ LDError signal: 'SPARQL has no aggregate ' , word ].
	^ self basicNew setName: word expression: anObject asSparqlExpression
]

{ #category : 'instance creation' }
LDAggregate class >> names [

	^ #( 'COUNT' 'SUM' 'MIN' 'MAX' 'AVG' 'SAMPLE' 'GROUP_CONCAT' )
]

{ #category : 'comparing' }
LDAggregate >> = anObject [

	^ self class == anObject class and: [
			  name = anObject name and: [
				  expression = anObject expression and: [ isDistinct = anObject isDistinct and: [ self separator = anObject separator ] ] ] ]
]

{ #category : 'enumerating' }
LDAggregate >> aggregatesDo: aBlock [

	aBlock value: self
]

{ #category : 'accessing' }
LDAggregate >> distinct [
	"Count each value once."

	isDistinct := true
]

{ #category : 'accessing' }
LDAggregate >> expression [

	^ expression
]

{ #category : 'comparing' }
LDAggregate >> hash [

	^ name hash bitXor: expression hash
]

{ #category : 'testing' }
LDAggregate >> isDistinct [

	^ isDistinct
]

{ #category : 'accessing' }
LDAggregate >> name [

	^ name
]

{ #category : 'accessing' }
LDAggregate >> separator [
	"The text between the values of GROUP_CONCAT. It is a space, when the query names none."

	^ separator ifNil: [ ' ' ]
]

{ #category : 'accessing' }
LDAggregate >> separator: aString [

	separator := aString
]

{ #category : 'initialization' }
LDAggregate >> setName: aString expression: anExpressionOrNil [

	name := aString.
	expression := anExpressionOrNil.
	isDistinct := false
]

{ #category : 'evaluating' }
LDAggregate >> valueBlockIn: aScope [

	| place |
	place := aScope placeOfAggregate: self.
	^ [ :row | row at: place ]
]

{ #category : 'enumerating' }
LDAggregate >> variablesDo: aBlock [

	expression ifNotNil: [ expression variablesDo: aBlock ]
]

{ #category : 'enumerating' }
LDAggregate >> variablesOutsideAggregatesDo: aBlock [

	
]

{ #category : 'writing' }
LDAggregate >> writeOn: aSparqlWriter [

	aSparqlWriter
		nextPutAll: name;
		nextPutAll: '('.
	isDistinct ifTrue: [ aSparqlWriter nextPutAll: 'DISTINCT ' ].
	expression ifNil: [ aSparqlWriter nextPutAll: '*' ] ifNotNil: [ expression writeOn: aSparqlWriter ].
	separator ifNotNil: [
			aSparqlWriter
				nextPutAll: '; SEPARATOR = ';
				writeNode: separator asRdfTerm ].
	aSparqlWriter nextPutAll: ')'
]
