"
I test graphs, datasets and nodes. The index is compared with a plain set of facts, after many random changes.
"
Class {
	#name : 'LDGraphTest',
	#superclass : 'TestCase',
	#instVars : [
		'graph'
	],
	#category : 'RDF-Tests-Core',
	#package : 'RDF-Tests',
	#tag : 'Core'
}

{ #category : 'running' }
LDGraphTest >> ex: aName [

	^ LDIri from: 'http://example.org/' , aName asString
]

{ #category : 'running' }
LDGraphTest >> setUp [

	super setUp.
	graph := LDGraph new
]

{ #category : 'tests' }
LDGraphTest >> testAddAnswersOnlyNewFacts [

	self assert: (graph addSubject: (self ex: 'a') predicate: LDRdf type object: (self ex: 'B')).
	self deny: (graph addSubject: (self ex: 'a') predicate: LDRdf type object: (self ex: 'B')).
	self assert: graph size equals: 1
]

{ #category : 'tests' }
LDGraphTest >> testAddRefusesWhatIsNoFact [

	self
		should: [
				graph add: {
						'a'.
						LDRdf type.
						1 } ]
		raise: LDInvalidTerm.
	self
		should: [
				graph add: {
						(self ex: 'a').
						LDBlankNode new.
						1 } ]
		raise: LDInvalidTerm.
	self
		should: [
				graph add: {
						(self ex: 'a').
						1 } ]
		raise: LDInvalidTerm.
	self assert: graph size equals: 0
]

{ #category : 'tests' }
LDGraphTest >> testCopyIsIndependent [

	| copy |
	graph add: {
			(self ex: 'a').
			LDRdf type.
			1 }.
	copy := graph copy.
	copy add: {
			(self ex: 'a').
			LDRdf type.
			2 }.
	self assert: graph size equals: 1.
	self assert: copy size equals: 2
]

{ #category : 'tests' }
LDGraphTest >> testDataset [

	| dataset |
	dataset := LDDataset new.
	dataset add: {
			(self ex: 'a').
			LDRdf type.
			1 }.
	(dataset graphNamed: (self ex: 'g')) add: {
			(self ex: 'a').
			LDRdf type.
			2 }.
	dataset add: (LDQuad
			 subject: (self ex: 'a')
			 predicate: LDRdf type
			 object: 3 asRdfTerm
			 graph: (self ex: 'g')).
	self assert: dataset size equals: 3.
	self assert: dataset defaultGraph size equals: 1.
	self assert: dataset graphNames asArray equals: { (self ex: 'g') }.
	self assert: dataset unionGraph size equals: 3.
	self assert: (dataset quads detect: [ :each | each object asObject = 3 ]) graph equals: (self ex: 'g').
	dataset removeGraphNamed: (self ex: 'g').
	self assert: dataset size equals: 1
]

{ #category : 'tests' }
LDGraphTest >> testIndexAgreesWithASetOfFacts [
	"Random adds and removes, then each of the eight ways to ask."

	| random facts terms |
	random := Random seed: 111.
	facts := Set new.
	terms := (1 to: 12) collect: [ :each | self ex: each ].
	3000 timesRepeat: [
			| fact |
			fact := {
				        (terms atRandom: random).
				        ((terms first: 4) atRandom: random).
				        (terms atRandom: random) } asRdfTriple.
			(random nextBetween: 1 and: 5) <= 3
				ifTrue: [
						facts add: fact.
						graph add: fact ]
				ifFalse: [
						facts remove: fact ifAbsent: [ ].
						graph remove: fact ] ].
	self assert: graph size equals: facts size.
	300 timesRepeat: [
			| pattern expected |
			pattern := (1 to: 3) collect: [ :each | (random nextBetween: 1 and: 2) = 1 ifTrue: [ terms atRandom: random ] ].
			expected := facts select: [ :each |
					            (pattern first isNil or: [ pattern first = each subject ]) and: [
						            (pattern second isNil or: [ pattern second = each predicate ]) and: [
							            pattern third isNil or: [ pattern third = each object ] ] ] ].
			self
				assertCollection: (graph triplesWithSubject: pattern first predicate: pattern second object: pattern third)
				hasSameElements: expected.
			self assert: (graph countSubject: pattern first predicate: pattern second object: pattern third) equals: expected size ].
	facts copy do: [ :each | graph remove: each ].
	self assertEmpty: graph triples.
	self assert: graph subjectCount + graph predicateCount + graph objectCount equals: 0
]

{ #category : 'tests' }
LDGraphTest >> testListWithACycleIsRefused [

	| node |
	node := LDBlankNode new.
	graph add: {
			node.
			LDRdf first.
			1 }.
	graph add: {
			node.
			LDRdf rest.
			node }.
	self should: [ graph list: node ] raise: LDError
]

{ #category : 'tests' }
LDGraphTest >> testLists [

	| list |
	list := graph addList: #( 1 2 1 ).
	self assert: ((graph list: list) collect: [ :each | each asObject ] as: Array) equals: #( 1 2 1 ).
	self assertEmpty: (graph list: LDRdf nil).
	self should: [ graph list: (self ex: 'a') ] raise: LDError
]

{ #category : 'tests' }
LDGraphTest >> testNodeReadsAndWritesFacts [

	| ana knows |
	knows := self ex: 'knows'.
	ana := graph node: (self ex: 'ana').
	ana at: LDRdfs label add: 'Ana'.
	ana at: knows add: (self ex: 'bo').
	ana at: knows add: (self ex: 'cy').
	ana at: LDRdfs label put: 'Anna'.
	self assert: (ana at: LDRdfs label) asObject equals: 'Anna'.
	self assertCollection: (ana allAt: knows) hasSameElements: {
			(self ex: 'bo').
			(self ex: 'cy') }.
	self assert: ana outgoing size equals: 3.
	self assert: (graph node: (self ex: 'bo')) incoming size equals: 1.
	self assert: (ana at: LDRdf type ifAbsent: [ 0 ]) equals: 0.
	self should: [ ana at: LDRdf type ] raise: KeyNotFound
]

{ #category : 'tests' }
LDGraphTest >> testTriplesAreEqualByTheirTerms [

	| one other |
	one := {
		       (self ex: 'a').
		       LDRdf type.
		       1 } asRdfTriple.
	other := {
		         (self ex: 'a').
		         LDRdf type.
		         1 } asRdfTriple.
	self assert: one equals: other.
	self assert: one hash equals: other hash.
	self
		assert: one printString
		equals:
		'<http://example.org/a> <http://www.w3.org/1999/02/22-rdf-syntax-ns#type> "1"^^<http://www.w3.org/2001/XMLSchema#integer> .'
]
