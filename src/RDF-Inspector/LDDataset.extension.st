Extension { #name : 'LDDataset' }

{ #category : '*RDF-Inspector' }
LDDataset >> inspectionFacts: aBuilder [
	"Each row leads to the subject of its fact, in the graph of the fact."

	<inspectorPresentationOrder: 0 title: 'Facts'>
	| names |
	names := self prefixes withCommon.
	^ LDInspectorRow
		  tableOn: aBuilder
		  titles: #( 'Subject' 'Predicate' 'Object' 'Graph' )
		  rows: (self sortedGraphs flatCollect: [ :pair |
					   pair value sortedFacts collect: [ :each |
						   LDInspectorRow texts: [ (each textsWith: names) , { (names textOf: pair key) } ] target: (pair value node: each subject) ] ])
]

{ #category : '*RDF-Inspector' }
LDDataset >> inspectionGraphs: aBuilder [

	<inspectorPresentationOrder: 1 title: 'Graphs'>
	| names |
	names := self prefixes withCommon.
	^ LDInspectorRow tableOn: aBuilder titles: #( 'Name' 'Facts' ) rows: (self sortedGraphs collect: [ :pair |
				   LDInspectorRow
					   texts: {
							   (pair key ifNil: [ '(default)' ] ifNotNil: [ :name | names textOf: name ]).
							   pair value size asString }
					   target: pair value ])
]

{ #category : '*RDF-Inspector' }
LDDataset >> sortedGraphs [
	"An association from the name to the graph for each one. The default graph is the first, and its name is nil."

	^ (Array with: nil -> self defaultGraph)
	  , ((self graphNames asArray sort: [ :a :b | a <= b ]) collect: [ :name | name -> (self graphNamed: name) ])
]
