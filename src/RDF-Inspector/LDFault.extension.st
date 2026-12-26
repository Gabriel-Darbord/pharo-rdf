Extension { #name : 'LDFault' }

{ #category : '*RDF-Inspector' }
LDFault >> inspectionDetails: aBuilder [
	"The faults of inner shapes, as after sh:node."

	<inspectorPresentationOrder: 2 title: 'Why'>
	^ LDInspectorRow
		  tableOn: aBuilder
		  titles: #( 'Node' 'Path' 'Value' 'Message' 'Severity' 'Shape' )
		  rows: (self details collect: [ :each | LDInspectorRow texts: each inspectionTexts target: each ])
]

{ #category : '*RDF-Inspector' }
LDFault >> inspectionFacts: aBuilder [

	<inspectorPresentationOrder: 1 title: 'Facts'>
	| names |
	names := self inspectionNames.
	^ LDInspectorRow
		  tableOn: aBuilder
		  titles: #( 'Subject' 'Predicate' 'Object' )
		  rows:
		  (self facts collect: [ :each | LDInspectorRow texts: (each textsWith: names) target: (validation graph node: each subject) ])
]

{ #category : '*RDF-Inspector' }
LDFault >> inspectionFault: aBuilder [
	"What the fault is about. Each row leads to it: the node and the value in the data, and the shape in the graph of shapes."

	<inspectorPresentationOrder: 0 title: 'Fault'>
	| data texts |
	data := validation graph.
	texts := self inspectionTexts.
	^ LDInspectorRow tableOn: aBuilder titles: #( 'What' 'Text' ) rows: (OrderedCollection new
			   add: (LDInspectorRow
					    texts: {
							    'Message'.
							    (texts at: 4) }
					    target: self messages);
			   add: (LDInspectorRow
					    texts: {
							    'Node'.
							    texts first }
					    target: (data node: focusNode));
			   add: (LDInspectorRow
					    texts: {
							    'Path'.
							    texts second }
					    target: path);
			   add: (LDInspectorRow
					    texts: {
							    'Value'.
							    texts third }
					    target: (value ifNotNil: [ data node: value ]));
			   add: (LDInspectorRow
					    texts: {
							    'Shape'.
							    texts last }
					    target: (validation shapes graph node: self shape node));
			   add: (LDInspectorRow
					    texts: {
							    'Rule'.
							    self component localName }
					    target: constraint);
			   yourself)
]

{ #category : '*RDF-Inspector' }
LDFault >> inspectionNames [

	^ self shape prefixes withCommon
]

{ #category : '*RDF-Inspector' }
LDFault >> inspectionTexts [
	"My columns in the table of a report."

	| names |
	names := self inspectionNames.
	^ {
		  (names textOf: focusNode).
		  self pathText.
		  (names textOf: value).
		  self messages first lexical.
		  self severity localName.
		  (names textOf: self shape node) }
]

{ #category : '*RDF-Inspector' }
LDFault >> pathText [

	^ path ifNil: [ '' ] ifNotNil: [ LDSparqlWriter textOf: path with: self inspectionNames ]
]
