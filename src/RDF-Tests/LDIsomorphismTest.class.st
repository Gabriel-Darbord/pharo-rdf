"
I test that two graphs are the same exactly when their blank nodes can be paired. Some pairs of graphs are chosen so that every node looks like the others.
"
Class {
	#name : 'LDIsomorphismTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-Core',
	#package : 'RDF-Tests',
	#tag : 'Core'
}

{ #category : 'running' }
LDIsomorphismTest >> graphOfEdges: pairs [
	"A graph where each number is a blank node."

	| nodes graph |
	nodes := Dictionary new.
	graph := LDGraph new.
	pairs do: [ :pair |
			graph add: {
					(nodes at: pair first ifAbsentPut: [ LDBlankNode new ]).
					LDRdfs label.
					(nodes at: pair second ifAbsentPut: [ LDBlankNode new ]) } ].
	^ graph
]

{ #category : 'private' }
LDIsomorphismTest >> graphWithValues: anInteger each: aBlock [
	"One blank node leads to many others. The block can add facts about each of them."

	| graph root |
	graph := LDGraph new.
	root := LDBlankNode new.
	anInteger timesRepeat: [
			| node |
			node := LDBlankNode new.
			graph addSubject: root predicate: (LDRdf iri: 'value') object: node.
			aBlock value: graph value: node ].
	^ graph
]

{ #category : 'running' }
LDIsomorphismTest >> ringsOf: sizes [

	| pairs start |
	pairs := OrderedCollection new.
	start := 0.
	sizes do: [ :size |
			0 to: size - 1 do: [ :each |
					pairs add: {
							(start + each).
							(start + (each + 1 \\ size)) } ].
			start := start + size ].
	^ self graphOfEdges: pairs
]

{ #category : 'tests' }
LDIsomorphismTest >> testBlankNodesThatNameGraphs [

	| build |
	build := [ :same |
		         | dataset name |
		         dataset := LDDataset new.
		         name := LDBlankNode new.
		         dataset add: {
				         LDRdf type.
				         LDRdfs label.
				         name }.
		         (dataset graphNamed: (same
				           ifTrue: [ name ]
				           ifFalse: [ LDBlankNode new ])) add: {
				         LDRdf type.
				         LDRdf type.
				         1 }.
		         dataset ].
	self assert: ((build value: true) isIsomorphicTo: (build value: true)).
	self deny: ((build value: true) isIsomorphicTo: (build value: false))
]

{ #category : 'tests' }
LDIsomorphismTest >> testFactsWithoutBlankNodesCount [

	| one other |
	one := self ringsOf: #( 3 ).
	other := self ringsOf: #( 3 ).
	one add: {
			LDRdf type.
			LDRdf type.
			1 }.
	other add: {
			LDRdf type.
			LDRdf type.
			2 }.
	self deny: (one isIsomorphicTo: other)
]

{ #category : 'tests' }
LDIsomorphismTest >> testGroupsOfTwinsAreFoundApart [
	"Two groups of twins can get the same number by chance. Then both come as one group, and only the facts tell them apart."

	| nodes facts found |
	nodes := (1 to: 6) collect: [ :each | LDBlankNode new ].
	facts := IdentityDictionary new.
	nodes withIndexDo: [ :node :index | facts at: node put: index \\ 2 ].
	found := OrderedCollection new.
	(LDNodeColoring on: #(  )) twinsAmong: nodes facts: facts do: [ :node :others | found add: { node } , others ].
	self assert: found asArray equals: {
			{
				nodes first.
				nodes third.
				nodes fifth }.
			{
				nodes second.
				nodes fourth.
				nodes sixth } }
]

{ #category : 'tests' }
LDIsomorphismTest >> testLabelsDoNotMatter [

	self assert: ((self ringsOf: #( 5 )) isIsomorphicTo: (self ringsOf: #( 5 ))).
	self assert: ((self graphOfEdges: #( #( 1 2 ) #( 2 3 ) )) isIsomorphicTo: (self graphOfEdges: #( #( 9 7 ) #( 8 9 ) )))
]

{ #category : 'tests' }
LDIsomorphismTest >> testManyNodesThatLookTheSame [
	"Each is compared alone, so 2,000 of them take no more than a moment."

	| build |
	build := [
		         | graph |
		         graph := LDGraph new.
		         2000 timesRepeat: [
				         graph add: {
						         LDBlankNode new.
						         LDRdfs label.
						         'a' } ].
		         graph ].
	self assert: (build value isIsomorphicTo: build value)
]

{ #category : 'tests' }
LDIsomorphismTest >> testManyValuesThatAreAlikeButNoTwins [
	"Each value has a node of its own. More than thirty of them once ended in an endless search, as the colors fell together."

	| block |
	block := [ :facts :node | facts addSubject: node predicate: (LDRdf iri: 'value') object: LDBlankNode new ].
	self assert: ((self graphWithValues: 60 each: block) isIsomorphicTo: (self graphWithValues: 60 each: block)).
	self deny: ((self graphWithValues: 60 each: block) isIsomorphicTo: (self graphWithValues: 61 each: block))
]

{ #category : 'tests' }
LDIsomorphismTest >> testManyValuesThatAreTwins [

	| graph copy |
	graph := self graphWithValues: 2000 each: [ :facts :node | facts addSubject: node predicate: LDRdf type object: LDRdf type ].
	copy := self graphWithValues: 2000 each: [ :facts :node | facts addSubject: node predicate: LDRdf type object: LDRdf type ].
	self assert: (graph isIsomorphicTo: copy).
	self assert: (LDIsomorphism from: graph to: copy) mapping size equals: 2001.
	self deny: (graph isIsomorphicTo:
			 (self graphWithValues: 1999 each: [ :facts :node | facts addSubject: node predicate: LDRdf type object: LDRdf type ]))
]

{ #category : 'tests' }
LDIsomorphismTest >> testMappingPairsTheNodes [

	| one other mapping copied |
	one := self graphOfEdges: #( #( 1 2 ) #( 2 3 ) #( 3 1 ) #( 3 4 ) ).
	other := self graphOfEdges: #( #( 7 9 ) #( 9 8 ) #( 8 7 ) #( 8 1 ) ).
	mapping := (LDIsomorphism from: one to: other) mapping.
	copied := one triples collect: [ :each |
			          {
				          (mapping at: each subject).
				          each predicate.
				          (mapping at: each object) } asRdfTriple ].
	self assertCollection: copied hasSameElements: other triples
]

{ #category : 'tests' }
LDIsomorphismTest >> testRegularGraphsThatNeedATry [
	"Two cubic graphs of six nodes: the prism has triangles, and the other has none. The colors alone cannot tell them apart."

	| prism bipartite both |
	both := [ :pairs | self graphOfEdges: pairs , (pairs collect: [ :each | each reversed ]) ].
	prism := both value: #( #( 1 2 ) #( 2 3 ) #( 3 1 ) #( 4 5 ) #( 5 6 ) #( 6 4 ) #( 1 4 ) #( 2 5 ) #( 3 6 ) ).
	bipartite := both value: #( #( 1 4 ) #( 1 5 ) #( 1 6 ) #( 2 4 ) #( 2 5 ) #( 2 6 ) #( 3 4 ) #( 3 5 ) #( 3 6 ) ).
	self deny: (prism isIsomorphicTo: bipartite).
	self assert: (prism isIsomorphicTo: prism copy).
	self assert:
		(bipartite isIsomorphicTo: (both value: #( #( 1 2 ) #( 1 4 ) #( 1 6 ) #( 3 4 ) #( 3 2 ) #( 3 6 ) #( 5 4 ) #( 5 2 ) #( 5 6 ) )))
]

{ #category : 'tests' }
LDIsomorphismTest >> testRingsThatLookTheSame [
	"Each node has one fact to it and one from it, on both sides."

	self deny: ((self ringsOf: #( 6 )) isIsomorphicTo: (self ringsOf: #( 3 3 ))).
	self assert: ((self ringsOf: #( 4 3 5 )) isIsomorphicTo: (self ringsOf: #( 5 4 3 ))).
	self deny: ((self ringsOf: #( 4 4 4 )) isIsomorphicTo: (self ringsOf: #( 5 4 3 )))
]

{ #category : 'tests' }
LDIsomorphismTest >> testTwoBlankNodesAreNotOne [
	"This fails when two blank nodes with the same facts are taken for one."

	| one two |
	one := LDGraph new.
	one add: {
			LDBlankNode new.
			LDRdfs label.
			'a' }.
	two := one copy.
	two add: {
			LDBlankNode new.
			LDRdfs label.
			'a' }.
	self assert: two size equals: 2.
	self deny: (one isIsomorphicTo: two).
	self deny: ((self graphOfEdges: #( #( 1 1 ) #( 2 2 ) )) isIsomorphicTo: (self graphOfEdges: #( #( 1 2 ) #( 2 1 ) )))
]
