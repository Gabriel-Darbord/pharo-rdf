"
I am a query of SPARQL 1.1. My subclasses are SELECT, CONSTRUCT, ASK and DESCRIBE.

	| graph query |
	graph := LDGraph fromTurtle: '@prefix : <http://example.org/> . :ana :age 31 . :bo :age 17 .'.
	query := LDQuery fromString: 'SELECT ?who WHERE { ?who <http://example.org/age> ?age FILTER(?age >= 18) }'.
	query runOn: graph

The same query can run many times, on any graph or dataset. LDPattern shows how to make one without a text. #asSparql gives my text.
"
Class {
	#name : 'LDQuery',
	#superclass : 'Object',
	#traits : 'TLDEqualParts',
	#classTraits : 'TLDEqualParts classTrait',
	#instVars : [
		'prefixes',
		'pattern',
		'defaultGraphs',
		'namedGraphs',
		'groupKeys',
		'havings',
		'orderKeys',
		'limit',
		'offset',
		'values',
		'base'
	],
	#category : 'RDF-SPARQL-Queries',
	#package : 'RDF-SPARQL',
	#tag : 'Queries'
}

{ #category : 'instance creation' }
LDQuery class >> fromString: aString [
	"Read a query. Signal an LDSyntaxError, with the line and the column, when the text is not SPARQL."

	^ self fromString: aString base: nil
]

{ #category : 'instance creation' }
LDQuery class >> fromString: aString base: anIriOrNil [
	"The base completes the relative IRIs of the text."

	^ (LDSparqlReader on: aString)
		  base: anIriOrNil;
		  readQuery
]

{ #category : 'instance creation' }
LDQuery class >> on: aPattern [

	^ self new
		  setPattern: aPattern;
		  yourself
]

{ #category : 'enumerating' }
LDQuery >> aggregatesDo: aBlock [

	self expressionsDo: [ :each | each aggregatesDo: aBlock ]
]

{ #category : 'converting' }
LDQuery >> asSparql [
	"My text, with my prefixes."

	^ String streamContents: [ :stream | (LDSparqlWriter on: stream) write: self ]
]

{ #category : 'accessing' }
LDQuery >> base [
	"The LDIriReference that the function IRI completes a relative text with, or nil."

	^ base
]

{ #category : 'accessing' }
LDQuery >> base: anLDIriReferenceOrNil [

	base := anLDIriReferenceOrNil
]

{ #category : 'accessing' }
LDQuery >> defaultGraphs [
	"The names after FROM. When there are any, these graphs together are the default graph."

	^ defaultGraphs
]

{ #category : 'private' }
LDQuery >> estimateIn: aChain [

	| count |
	count := pattern estimateIn: aChain branchChain.
	self isGrouped ifTrue: [ count := groupKeys ifEmpty: [ 1 ] ifNotEmpty: [ count / 2 ] ].
	^ limit ifNil: [ count ] ifNotNil: [ count min: limit ]
]

{ #category : 'enumerating' }
LDQuery >> expressionsDo: aBlock [
	"The expressions that are computed after the groups are made."

	havings do: aBlock.
	orderKeys do: [ :each | aBlock value: each key ]
]

{ #category : 'building' }
LDQuery >> from: anIri [
	"Use this graph as the default graph, together with the others that I am given."

	defaultGraphs := defaultGraphs copyWith: anIri asIri
]

{ #category : 'building' }
LDQuery >> fromNamed: anIri [

	namedGraphs := namedGraphs copyWith: anIri asIri
]

{ #category : 'building' }
LDQuery >> groupBy: aCollection [
	"Each key is a variable, an expression, or an association from a new variable to an expression."

	groupKeys := aCollection
		             collect: [ :each |
				             (each isKindOf: Association)
					             ifTrue: [ (each key ifNotNil: [ :key | key asSparqlNode ]) -> each value asSparqlExpression ]
					             ifFalse: [
							             | expression |
							             expression := each asSparqlExpression.
							             (expression isVariable ifTrue: [ expression ]) -> expression ] ]
		             as: Array
]

{ #category : 'accessing' }
LDQuery >> groupKeys [
	"An association for each key, from its variable, or nil, to its expression."

	^ groupKeys
]

{ #category : 'building' }
LDQuery >> having: anObject [
	"Keep only the groups for which this is true."

	havings := havings copyWith: anObject asSparqlExpression
]

{ #category : 'accessing' }
LDQuery >> havings [

	^ havings
]

{ #category : 'initialization' }
LDQuery >> initialize [

	super initialize.
	prefixes := LDPrefixes new.
	defaultGraphs := #(  ).
	namedGraphs := #(  ).
	groupKeys := #(  ).
	havings := #(  ).
	orderKeys := #(  )
]

{ #category : 'testing' }
LDQuery >> isAsk [

	^ false
]

{ #category : 'accessing' }
LDQuery >> isDistinct [

	^ false
]

{ #category : 'testing' }
LDQuery >> isGrouped [
	"Whether my solutions are put in groups. An aggregate without a key makes one group of them all."

	groupKeys ifNotEmpty: [ ^ true ].
	self aggregatesDo: [ :each | ^ true ].
	^ false
]

{ #category : 'accessing' }
LDQuery >> limit [

	^ limit
]

{ #category : 'building' }
LDQuery >> limit: anInteger [

	limit := anInteger
]

{ #category : 'private' }
LDQuery >> looseColumnsDo: aBlock [
	"Give each variable of SELECT that stands there alone."

	
]

{ #category : 'private' }
LDQuery >> namedExpressionsDo: aBlock [
	"Give each variable that AS makes in SELECT, with its expression."

	
]

{ #category : 'accessing' }
LDQuery >> namedGraphs [
	"The names after FROM NAMED. When there are any, the query sees no other named graph."

	^ namedGraphs
]

{ #category : 'private' }
LDQuery >> namedVariables [

	| found |
	found := OrderedCollection new.
	self namedExpressionsDo: [ :variable :expression | found add: variable ].
	^ found
]

{ #category : 'accessing' }
LDQuery >> offset [

	^ offset
]

{ #category : 'building' }
LDQuery >> offset: anInteger [

	offset := anInteger
]

{ #category : 'building' }
LDQuery >> orderBy: aCollection [
	"Each key is a variable or an expression. To go from high to low, give an association: #age -> #descending."

	orderKeys := aCollection
		             collect: [ :each |
				             (each isKindOf: Association)
					             ifTrue: [ each key asSparqlExpression -> each value ]
					             ifFalse: [ each asSparqlExpression -> #ascending ] ]
		             as: Array
]

{ #category : 'accessing' }
LDQuery >> orderKeys [
	"An association for each key, from the expression to #ascending or #descending."

	^ orderKeys
]

{ #category : 'comparing' }
LDQuery >> parts [

	^ {
		  pattern.
		  defaultGraphs.
		  namedGraphs.
		  groupKeys.
		  havings.
		  orderKeys.
		  limit.
		  offset.
		  values }
]

{ #category : 'accessing' }
LDQuery >> pattern [

	^ pattern
]

{ #category : 'private' }
LDQuery >> patternBeforeGroups [
	"VALUES after the query is joined with the groups, when there are any. Without groups it is a pattern like the others."

	^ (values isNil or: [ self isGrouped ])
		  ifTrue: [ pattern ]
		  ifFalse: [ pattern , values ]
]

{ #category : 'running' }
LDQuery >> planFor: aCollection in: anExecution [
	"The plan that gives the values of these variables."

	^ LDQueryPlan
		  query: self
		  columns: aCollection
		  execution: anExecution
		  source: (LDGraphSource on: anExecution dataset defaultGraph)
]

{ #category : 'accessing' }
LDQuery >> prefixes [
	"They only make my text shorter."

	^ prefixes
]

{ #category : 'accessing' }
LDQuery >> prefixes: anLDPrefixes [

	prefixes := anLDPrefixes
]

{ #category : 'printing' }
LDQuery >> printOn: aStream [

	aStream << self class name << '(' << (LDSparqlWriter textOf: self) << ')'
]

{ #category : 'running' }
LDQuery >> runIn: anExecution [

	^ self subclassResponsibility
]

{ #category : 'running' }
LDQuery >> runOn: aGraphOrDataset [
	"The answer for the facts: LDSolutions for SELECT, true or false for ASK, and an LDGraph for CONSTRUCT and DESCRIBE."

	^ self runOn: aGraphOrDataset options: LDQueryOptions new
]

{ #category : 'running' }
LDQuery >> runOn: aGraphOrDataset options: anLDQueryOptions [

	| execution |
	execution := LDExecution on: aGraphOrDataset asDataset options: anLDQueryOptions.
	execution
		base: base;
		selectGraphsOf: self.
	^ self runIn: execution
]

{ #category : 'initialization' }
LDQuery >> setPattern: aPattern [

	pattern := aPattern
]

{ #category : 'accessing' }
LDQuery >> values [
	"The LDValues that stands after the query, or nil."

	^ values
]

{ #category : 'building' }
LDQuery >> values: anLDValues [

	values := anLDValues
]

{ #category : 'accessing' }
LDQuery >> visibleVariables [
	"The variables that * stands for, in the order of the text."

	| found |
	found := OrderedDictionary new.
	pattern variablesDo: [ :each | each isHidden ifFalse: [ found at: each put: each ] ].
	values ifNotNil: [ values variablesDo: [ :each | found at: each put: each ] ].
	^ found values asArray
]

{ #category : 'writing' }
LDQuery >> writeDatasetOn: aSparqlWriter [

	defaultGraphs do: [ :each |
			aSparqlWriter
				newLine;
				nextPutAll: 'FROM ';
				writeNode: each ].
	namedGraphs do: [ :each |
			aSparqlWriter
				newLine;
				nextPutAll: 'FROM NAMED ';
				writeNode: each ]
]

{ #category : 'writing' }
LDQuery >> writeHeadOn: aSparqlWriter [
	"The word that begins me, and what I ask for."

	self subclassResponsibility
]

{ #category : 'writing' }
LDQuery >> writeModifiersOn: aSparqlWriter [

	groupKeys ifNotEmpty: [
			aSparqlWriter
				newLine;
				nextPutAll: 'GROUP BY'.
			groupKeys do: [ :each |
					aSparqlWriter
						nextPutAll: ' ';
						writeKey: each ] ].
	havings ifNotEmpty: [
			aSparqlWriter
				newLine;
				nextPutAll: 'HAVING'.
			havings do: [ :each |
					aSparqlWriter
						nextPutAll: ' ';
						writeCondition: each ] ].
	orderKeys ifNotEmpty: [
			aSparqlWriter
				newLine;
				nextPutAll: 'ORDER BY'.
			orderKeys do: [ :each |
					aSparqlWriter
						nextPutAll: (each value = #descending
								 ifTrue: [ ' DESC' ]
								 ifFalse: [ ' ASC' ]);
						writeCondition: each key ] ].
	limit ifNotNil: [
			aSparqlWriter
				newLine;
				nextPutAll: 'LIMIT ';
				nextPutAll: limit printString ].
	offset ifNotNil: [
			aSparqlWriter
				newLine;
				nextPutAll: 'OFFSET ';
				nextPutAll: offset printString ]
]

{ #category : 'writing' }
LDQuery >> writeOn: aSparqlWriter [

	self writeHeadOn: aSparqlWriter.
	self writeDatasetOn: aSparqlWriter.
	aSparqlWriter
		nextPutAll: ' WHERE ';
		writeGroup: pattern.
	self writeModifiersOn: aSparqlWriter.
	values ifNotNil: [
			aSparqlWriter newLine.
			values writeOn: aSparqlWriter ]
]
