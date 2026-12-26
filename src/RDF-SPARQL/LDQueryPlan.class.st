"
I run a query, or a subquery, and give its solutions one after the other. A solution is an array with the values of my columns.

My chain finds the solutions of the pattern. When the query has groups, an LDGrouping comes after it, with a second chain for HAVING, VALUES and the expressions of SELECT. Then I sort, leave out equal solutions, and count for OFFSET and LIMIT.
"
Class {
	#name : 'LDQueryPlan',
	#superclass : 'Object',
	#instVars : [
		'query',
		'execution',
		'columns',
		'chain',
		'grouping',
		'first',
		'end',
		'places',
		'orderBlocks'
	],
	#category : 'RDF-SPARQL-Evaluation',
	#package : 'RDF-SPARQL',
	#tag : 'Evaluation'
}

{ #category : 'instance creation' }
LDQueryPlan class >> query: aQuery columns: aCollection execution: anExecution source: aSource [

	^ self basicNew
		  setQuery: aQuery
		  columns: aCollection
		  execution: anExecution
		  source: aSource
]

{ #category : 'running' }
LDQueryPlan >> isInOrder: keys with: otherKeys [
	"No value comes before every value."

	keys doWithIndex: [ :key :index |
			| other difference |
			other := otherKeys at: index.
			difference := key
				              ifNil: [ other ifNil: [ 0 ] ifNotNil: [ -1 ] ]
				              ifNotNil: [ other ifNil: [ 1 ] ifNotNil: [ key compareTo: other ] ].
			difference = 0 ifFalse: [ ^ (query orderKeys at: index) value = #ascending = (difference < 0) ] ].
	^ true
]

{ #category : 'running' }
LDQueryPlan >> isNew: values among: aSetOrNil [

	aSetOrNil ifNil: [ ^ true ].
	(aSetOrNil includes: values) ifTrue: [ ^ false ].
	aSetOrNil add: values.
	^ true
]

{ #category : 'running' }
LDQueryPlan >> resetFrame: aFrame [
	"All places are known by now. The base has the values that the program gave."

	| given base |
	given := execution bindings associations collect: [ :each | (aFrame placeOf: each key) -> each value ].
	base := aFrame layout newRow.
	given do: [ :each | base at: each key put: each value ].
	aFrame base: base
]

{ #category : 'running' }
LDQueryPlan >> rows [

	| found |
	found := OrderedCollection new.
	self solutionsDo: [ :values | found add: values ].
	^ found
]

{ #category : 'running' }
LDQueryPlan >> rowsDo: aBlock [

	self resetFrame: chain frame.
	end block: aBlock.
	grouping ifNil: [ ^ first run: chain frame newRow ].
	self resetFrame: grouping chain frame.
	grouping begin.
	(chain linkedTo: (LDEndStep do: [ :row | grouping add: row ])) run: chain frame newRow.
	grouping rowsDo: [ :row | first run: row ]
]

{ #category : 'initialization' }
LDQueryPlan >> setQuery: aQuery columns: aCollection execution: anExecution source: aSource [

	| frame last scope |
	query := aQuery.
	columns := aCollection asArray.
	execution := anExecution.
	frame := LDFrame execution: execution layout: LDRowLayout new parameters: execution bindings keys asSet.
	chain := LDChain frame: frame source: aSource certain: frame parameters.
	chain add: (query patternBeforeGroups simplifiedIn: frame layout).
	last := chain.
	query isGrouped ifTrue: [
			grouping := LDGrouping query: query chain: chain.
			last := grouping chain ].
	query havings do: [ :each | last addFilter: each ].
	query isGrouped ifTrue: [ query values ifNotNil: [ :table | last add: table ] ].
	query namedExpressionsDo: [ :variable :expression | last addBinding: variable to: expression visible: nil ].
	scope := LDScope
		         frame: last frame
		         source: aSource
		         visible: nil
		         certain: last certain.
	orderBlocks := query orderKeys collect: [ :each | each key valueBlockIn: scope ].
	places := columns collect: [ :each | last frame placeOf: each ].
	end := LDEndStep new.
	first := last linkedTo: end
]

{ #category : 'running' }
LDQueryPlan >> solutionsDo: aBlock [
	"Give each solution of the query, as an array."

	| seen skipped given |
	query limit = 0 ifTrue: [ ^ self ].
	seen := query isDistinct ifTrue: [ Set new ].
	skipped := query offset ifNil: [ 0 ].
	given := 0.
	self valuesDo: [ :values |
			(self isNew: values among: seen) ifTrue: [
					skipped > 0
						ifTrue: [ skipped := skipped - 1 ]
						ifFalse: [
								aBlock value: values.
								given := given + 1.
								given = query limit ifTrue: [ ^ self ] ] ] ]
]

{ #category : 'accessing' }
LDQueryPlan >> steps [
	"The steps before the groups are made, in the order that I chose."

	^ chain steps
]

{ #category : 'running' }
LDQueryPlan >> valuesDo: aBlock [
	"Give the values of my columns for each solution, in the order of ORDER BY."

	| waiting |
	orderBlocks ifEmpty: [
			^ self rowsDo: [ :row |
					  aBlock value: (places collect: [ :each | row at: each ]).
					  execution forgetNodes ] ].
	waiting := OrderedCollection new.
	self rowsDo: [ :row |
			waiting add: (orderBlocks collect: [ :each | each value: row ]) -> (places collect: [ :each | row at: each ]).
			execution forgetNodes ].
	(waiting sorted: [ :one :other | self isInOrder: one key with: other key ]) do: [ :each | aBlock value: each value ]
]
