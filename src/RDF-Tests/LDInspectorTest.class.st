"
I test what the panes of the inspector show, without opening a window.
"
Class {
	#name : 'LDInspectorTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-Inspector',
	#package : 'RDF-Tests',
	#tag : 'Inspector'
}

{ #category : 'running' }
LDInspectorTest >> graph [

	^ LDGraph fromTurtle: '@prefix : <http://example.org/> .
:ana a :Person ; :name "Ana" ; :age 42 ; :knows :bo .
:bo a :Person ; :name "Bo" .
[] :likes :ana .'
]

{ #category : 'running' }
LDInspectorTest >> iri: aName [

	^ ('http://example.org/' , aName) asIri
]

{ #category : 'running' }
LDInspectorTest >> pane: aSelector of: anObject [
	"The pane as the inspector builds it. The inspector must find it by its pragma."

	self assert: ((Pragma allNamed: #inspectorPresentationOrder:title: from: anObject class to: Object) anySatisfy: [ :each |
			 each methodSelector = aSelector ]).
	^ anObject perform: aSelector with: SpPresenter new
]

{ #category : 'running' }
LDInspectorTest >> rowsOf: aTable [

	^ aTable items collect: [ :each | each texts ] as: Array
]

{ #category : 'tests' }
LDInspectorTest >> testDataset [

	| dataset |
	dataset := LDDataset fromTriG: '@prefix : <http://example.org/> . :a :b 1 . :g { :a :b 2, 3 }'.
	self
		assertCollection: (self rowsOf: (self pane: #inspectionFacts: of: dataset))
		hasSameElements: #( #( ':a' ':b' '1' '' ) #( ':a' ':b' '2' ':g' ) #( ':a' ':b' '3' ':g' ) ).
	self assert: (self rowsOf: (self pane: #inspectionGraphs: of: dataset)) equals: #( #( '(default)' '1' ) #( ':g' '2' ) )
]

{ #category : 'tests' }
LDInspectorTest >> testFactsOfAGraph [
	"Each row leads to the subject."

	| pane |
	pane := self pane: #inspectionFacts: of: self graph.
	self assert: (pane columns collect: [ :each | each title ] as: Array) equals: #( 'Subject' 'Predicate' 'Object' ).
	self assert: pane items size equals: 7.
	self
		assertCollection: (self rowsOf: pane)
		includesAll: #( #( ':ana' ':age' '42' ) #( ':ana' 'rdf:type' ':Person' ) #( ':bo' ':name' '"Bo"' ) ).
	self assert: (pane items allSatisfy: [ :each | each target isKindOf: LDNode ])
]

{ #category : 'tests' }
LDInspectorTest >> testFactsOfANode [
	"A row leads to the node at the other end, in both directions."

	| node pane |
	node := self graph node: (self iri: 'bo').
	pane := self pane: #inspectionIncoming: of: node.
	self assert: (self rowsOf: pane) equals: #( #( ':ana' ':knows' ) ).
	self assert: pane items first asInspectorModel inspectedObject equals: pane items first target.
	self assert: pane items first target term equals: (self iri: 'ana').
	pane := self pane: #inspectionOutgoing: of: pane items first target.
	self
		assertCollection: (self rowsOf: pane)
		hasSameElements: #( #( 'rdf:type' ':Person' ) #( ':name' '"Ana"' ) #( ':age' '42' ) #( ':knows' ':bo' ) )
]

{ #category : 'tests' }
LDInspectorTest >> testNodesOfAGraph [

	| rows |
	rows := self rowsOf: (self pane: #inspectionNodes: of: self graph).
	self assert: rows size equals: 3.
	self assertCollection: rows includesAll: #( #( ':ana' ':Person' '4' '1' ) #( ':bo' ':Person' '2' '1' ) )
]

{ #category : 'tests' }
LDInspectorTest >> testQueryAndUpdate [

	| query |
	query := LDQuery fromString: 'ASK { ?s ?p 1 }'.
	self assert: (self pane: #inspectionText: of: query) text equals: query asSparql.
	self assert: ((self pane: #inspectionText: of: (LDUpdate fromString: 'CLEAR ALL')) text includesSubstring: 'CLEAR')
]

{ #category : 'tests' }
LDInspectorTest >> testReport [
	"From the report to the fault, and from the fault to the fact and the shape."

	| shapes report pane fault rows |
	shapes := LDShapes fromTurtle: '@prefix : <http://example.org/> . @prefix sh: <http://www.w3.org/ns/shacl#> .
:Friend sh:targetNode :ana ; sh:property :Knows . :Knows sh:path :knows ; sh:node :Aged .
:Aged sh:property [ sh:path :age ; sh:minCount 1 ] .'.
	report := shapes validate: self graph.
	pane := self pane: #inspectionFaults: of: report.
	self
		assert: (self rowsOf: pane)
		equals: #( #( ':ana' ':knows' ':bo' ':bo does not conform to the shape :Aged.' 'Violation' ':Knows' ) ).
	fault := pane items first target.
	self assert: (self rowsOf: (self pane: #inspectionFacts: of: fault)) equals: #( #( ':ana' ':knows' ':bo' ) ).
	rows := (self pane: #inspectionFault: of: fault) items.
	self assert: (rows detect: [ :each | each texts first = 'Shape' ]) target graph identicalTo: shapes graph.
	self assert: (rows detect: [ :each | each texts first = 'Value' ]) target term equals: (self iri: 'bo').
	self assert: (self rowsOf: (self pane: #inspectionDetails: of: fault)) size equals: 1.
	self assert: (self rowsOf: (self pane: #inspectionShapes: of: shapes)) equals: #( #( ':Friend' 'PropertyConstraintComponent' ) )
]

{ #category : 'tests' }
LDInspectorTest >> testSolutions [
	"A variable without a value has an empty cell."

	| solutions pane |
	solutions := self graph query:
		             'PREFIX : <http://example.org/> SELECT ?name ?age { ?p :name ?name OPTIONAL { ?p :age ?age } } ORDER BY ?name'.
	pane := self pane: #inspectionSolutions: of: solutions.
	self assert: (pane columns collect: [ :each | each title ] as: Array) equals: #( '?name' '?age' ).
	self assert: (self rowsOf: pane) equals: #( #( '"Ana"' '42' ) #( '"Bo"' '' ) ).
	self assert: (self rowsOf: (self pane: #inspectionValues: of: solutions second)) equals: #( #( '?name' '"Bo"' ) )
]
