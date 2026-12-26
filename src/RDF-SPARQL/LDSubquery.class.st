"
I give the solutions of an LDSelect that stands inside another query. Only the variables that it selects are seen outside.
"
Class {
	#name : 'LDSubquery',
	#superclass : 'LDPattern',
	#instVars : [
		'query'
	],
	#category : 'RDF-SPARQL-Patterns',
	#package : 'RDF-SPARQL',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
LDSubquery class >> on: aSelect [

	^ self basicNew setQuery: aSelect
]

{ #category : 'planning' }
LDSubquery >> addStepsTo: aChain [

	| plan table columns execution |
	execution := aChain frame execution.
	columns := query columns.
	plan := query planIn: execution source: aChain source.
	table := LDTable
		         frame: nil
		         source: aChain source
		         places: (columns collect: [ :each | aChain frame placeOf: each ])
		         rows: [ execution withOwnNodesDo: [ plan rows ] ].
	aChain addTable: table of: columns certain: query certainColumns
]

{ #category : 'accessing' }
LDSubquery >> certainVariables [

	^ query certainColumns
]

{ #category : 'planning' }
LDSubquery >> estimateIn: aChain [

	| count |
	count := query estimateIn: aChain.
	^ (query columns anySatisfy: [ :each | aChain hasValueFor: each ])
		  ifTrue: [ count / 10 ]
		  ifFalse: [ count ]
]

{ #category : 'comparing' }
LDSubquery >> parts [

	^ { query }
]

{ #category : 'accessing' }
LDSubquery >> query [

	^ query
]

{ #category : 'initialization' }
LDSubquery >> setQuery: aSelect [

	query := aSelect
]

{ #category : 'testing' }
LDSubquery >> sharesGroup [

	^ false
]

{ #category : 'enumerating' }
LDSubquery >> variablesDo: aBlock [

	query columns do: aBlock
]

{ #category : 'writing' }
LDSubquery >> writeContentsOn: aSparqlWriter [

	query writeOn: aSparqlWriter
]

{ #category : 'writing' }
LDSubquery >> writeOn: aSparqlWriter [

	aSparqlWriter writeGroup: self
]
