"
I am a SELECT query. My answer is an LDSolutions, a table with a column for each variable.

	(LDPattern facts: { { #who. 'http://example.org/age' asIri. #age } }) select: #( who age )

My projection has an association for each column, from the variable to an expression or nil. It is nil for SELECT *.
"
Class {
	#name : 'LDSelect',
	#superclass : 'LDQuery',
	#instVars : [
		'projection',
		'isDistinct',
		'isReduced'
	],
	#category : 'RDF-SPARQL-Queries',
	#package : 'RDF-SPARQL',
	#tag : 'Queries'
}

{ #category : 'accessing' }
LDSelect >> certainColumns [
	"Those that have a value in each solution. Of an expression nobody can say it, because it can be an error."

	| certain |
	certain := pattern certainVariables.
	projection ifNil: [ ^ certain reject: [ :each | each isHidden ] ].
	self isGrouped ifTrue: [ certain := certain select: [ :each | groupKeys anySatisfy: [ :key | key value = each ] ] ].
	^ (projection select: [ :each | each value isNil and: [ certain includes: each key ] ] thenCollect: [ :each | each key ]) asSet
]

{ #category : 'accessing' }
LDSelect >> columns [
	"The variables of my answer. A name that stands twice in the text is one column."

	| found |
	projection ifNil: [ ^ self visibleVariables ].
	found := OrderedCollection new.
	projection do: [ :each | (found includes: each key) ifFalse: [ found add: each key ] ].
	^ found
]

{ #category : 'building' }
LDSelect >> distinct [
	"Give each solution once."

	isDistinct := true
]

{ #category : 'private' }
LDSelect >> estimateIn: aChain [

	| count |
	count := super estimateIn: aChain.
	^ isDistinct
		  ifTrue: [ count / 2 ]
		  ifFalse: [ count ]
]

{ #category : 'enumerating' }
LDSelect >> expressionsDo: aBlock [

	projection ifNotNil: [ projection do: [ :each | each value ifNotNil: aBlock ] ].
	super expressionsDo: aBlock
]

{ #category : 'initialization' }
LDSelect >> initialize [

	super initialize.
	isDistinct := false.
	isReduced := false
]

{ #category : 'testing' }
LDSelect >> isDistinct [

	^ isDistinct
]

{ #category : 'testing' }
LDSelect >> isReduced [

	^ isReduced
]

{ #category : 'private' }
LDSelect >> looseColumnsDo: aBlock [

	projection ifNotNil: [ projection do: [ :each | each value ifNil: [ aBlock value: each key ] ] ]
]

{ #category : 'private' }
LDSelect >> namedExpressionsDo: aBlock [

	projection ifNotNil: [
		projection do: [ :each | each value ifNotNil: [ :expression | aBlock value: each key value: expression ] ] ]
]

{ #category : 'comparing' }
LDSelect >> parts [

	^ super parts , {
		  projection.
		  isDistinct.
		  isReduced }
]

{ #category : 'running' }
LDSelect >> planIn: anExecution source: aSource [

	^ LDQueryPlan
		  query: self
		  columns: self columns
		  execution: anExecution
		  source: aSource
]

{ #category : 'accessing' }
LDSelect >> projection [
	"An association for each column, from its variable to its expression or nil. Nil for SELECT *."

	^ projection
]

{ #category : 'building' }
LDSelect >> reduced [
	"Allow that equal solutions are given once. I give them as they come."

	isReduced := true
]

{ #category : 'running' }
LDSelect >> runIn: anExecution [

	| found |
	found := self columns.
	^ LDSolutions variables: (found collect: [ :each | each name ]) rows: (self planFor: found in: anExecution) rows
]

{ #category : 'building' }
LDSelect >> select: aCollection [

	projection := aCollection
		              collect: [ :each |
				              (each isKindOf: Association)
					              ifTrue: [ each key asSparqlNode -> (each value ifNotNil: [ :value | value asSparqlExpression ]) ]
					              ifFalse: [ each asSparqlNode -> nil ] ]
		              as: Array
]

{ #category : 'writing' }
LDSelect >> writeHeadOn: aSparqlWriter [

	aSparqlWriter nextPutAll: 'SELECT'.
	isDistinct ifTrue: [ aSparqlWriter nextPutAll: ' DISTINCT' ].
	isReduced ifTrue: [ aSparqlWriter nextPutAll: ' REDUCED' ].
	projection ifNil: [ ^ aSparqlWriter nextPutAll: ' *' ].
	projection do: [ :each |
			aSparqlWriter nextPutAll: ' '.
			each value
				ifNil: [ aSparqlWriter writeNode: each key ]
				ifNotNil: [ :expression | aSparqlWriter writeNaming: expression as: each key ] ]
]
