"
I put rows in groups by the values of the keys of GROUP BY, and I compute the aggregates of each group. An LDCollector takes the values of one aggregate in one group.

A query with an aggregate and no key has exactly one group, also when it has no solution.
"
Class {
	#name : 'LDGrouping',
	#superclass : 'Object',
	#instVars : [
		'keys',
		'keyPlaces',
		'aggregates',
		'groups',
		'query',
		'chain',
		'argumentBlocks',
		'collectorClasses',
		'resultPlaces'
	],
	#category : 'RDF-SPARQL-Evaluation',
	#package : 'RDF-SPARQL',
	#tag : 'Evaluation'
}

{ #category : 'instance creation' }
LDGrouping class >> query: aQuery chain: aChain [
	"The rows come from the chain."

	^ self basicNew setQuery: aQuery chain: aChain
]

{ #category : 'grouping' }
LDGrouping >> add: aRow [

	| collectors |
	collectors := groups at: (keys collect: [ :each | each value: aRow ]) ifAbsentPut: [ self newCollectors ].
	collectors with: argumentBlocks do: [ :each :block | each add: (block value: aRow) ]
]

{ #category : 'private' }
LDGrouping >> argumentBlockOf: anAggregate in: aScope [
	"COUNT(*) counts the rows. With DISTINCT it compares the values of all variables."

	| variables places |
	anAggregate expression ifNotNil: [ :expression | ^ expression valueBlockIn: aScope ].
	variables := query pattern variables reject: [ :each | each isHidden ].
	places := variables collect: [ :each | aScope placeOf: each ] as: Array.
	^ [ :row | places collect: [ :each | row at: each ] ]
]

{ #category : 'grouping' }
LDGrouping >> begin [

	groups := OrderedDictionary new.
	query groupKeys ifEmpty: [ groups at: #(  ) put: self newCollectors ]
]

{ #category : 'accessing' }
LDGrouping >> chain [
	"What comes after the groups are made. Its rows have the keys and the results of the aggregates."

	^ chain
]

{ #category : 'initialization' }
LDGrouping >> findAggregates [
	"A variable that is no key has no single value in a group. HAVING and ORDER BY take a sample of it, as the standard says."

	| known found |
	found := OrderedDictionary new.
	query aggregatesDo: [ :each | found at: each ifAbsentPut: [ chain frame placeOf: each ] ].
	known := self knownVariables.
	self looseVariablesDo: [ :each |
			(known includes: each) ifFalse: [
					known add: each.
					found at: (LDAggregate named: 'SAMPLE' on: each) put: (chain frame placeOf: each) ] ].
	aggregates := found keys.
	resultPlaces := found values
]

{ #category : 'private' }
LDGrouping >> keyVariables [

	^ query groupKeys collect: [ :each | each key ] thenReject: [ :each | each isNil ]
]

{ #category : 'private' }
LDGrouping >> knownVariables [

	| known |
	known := chain frame parameters copy.
	known addAll: self keyVariables.
	known addAll: query namedVariables.
	query values ifNotNil: [ :table | table variablesDo: [ :each | known add: each ] ].
	^ known
]

{ #category : 'private' }
LDGrouping >> looseVariablesDo: aBlock [

	query looseColumnsDo: aBlock.
	query expressionsDo: [ :each | each variablesOutsideAggregatesDo: aBlock ]
]

{ #category : 'grouping' }
LDGrouping >> newCollectors [

	^ aggregates with: collectorClasses collect: [ :each :class | class for: each ]
]

{ #category : 'grouping' }
LDGrouping >> rowsDo: aBlock [
	"Give a row for each group."

	groups keysAndValuesDo: [ :key :collectors |
			| row |
			row := chain frame newRow.
			keyPlaces with: key do: [ :place :value | place ifNotNil: [ row at: place put: value ] ].
			resultPlaces with: collectors do: [ :place :each | row at: place put: each result ].
			aBlock value: row ]
]

{ #category : 'initialization' }
LDGrouping >> setQuery: aQuery chain: aChain [

	| scope execution |
	query := aQuery.
	execution := aChain frame execution.
	scope := LDScope
		         frame: aChain frame
		         source: aChain source
		         visible: nil
		         certain: aChain certain.
	keys := query groupKeys collect: [ :each | each value valueBlockIn: scope ].
	chain := LDChain
		         frame: (LDFrame execution: execution layout: LDRowLayout new parameters: aChain frame parameters)
		         source: aChain source
		         certain: aChain frame parameters.
	keyPlaces := query groupKeys collect: [ :each | each key ifNotNil: [ :variable | chain frame placeOf: variable ] ].
	chain possible addAll: self keyVariables.
	self findAggregates.
	collectorClasses := aggregates collect: [ :each | LDCollector classFor: each name ].
	argumentBlocks := aggregates collect: [ :each | self argumentBlockOf: each in: scope ]
]
