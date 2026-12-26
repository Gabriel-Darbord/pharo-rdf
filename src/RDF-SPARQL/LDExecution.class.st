"
I hold what is the same everywhere in one run of a query: the dataset, the options of the program, the time that NOW answers, and the blank nodes that BNODE made for the solution of this moment.
"
Class {
	#name : 'LDExecution',
	#superclass : 'Object',
	#instVars : [
		'dataset',
		'options',
		'base',
		'functions',
		'nodes',
		'moment',
		'random'
	],
	#category : 'RDF-SPARQL-Evaluation',
	#package : 'RDF-SPARQL',
	#tag : 'Evaluation'
}

{ #category : 'instance creation' }
LDExecution class >> on: aDataset options: anLDQueryOptions [

	^ self basicNew setDataset: aDataset options: anLDQueryOptions
]

{ #category : 'accessing' }
LDExecution >> base: anLDIriReferenceOrNil [

	base := anLDIriReferenceOrNil
]

{ #category : 'accessing' }
LDExecution >> bindings [
	"The values that the program gave to variables, by variable."

	^ options bindings
]

{ #category : 'accessing' }
LDExecution >> dataset [

	^ dataset
]

{ #category : 'blank nodes' }
LDExecution >> forgetNodes [
	"The next solution begins."

	nodes isEmpty ifFalse: [ nodes := Dictionary new ]
]

{ #category : 'accessing' }
LDExecution >> functionNamed: anIri [
	"The block that the program gave for this function, or nil."

	^ options functionNamed: anIri
]

{ #category : 'accessing' }
LDExecution >> functions [

	^ functions
]

{ #category : 'graphs' }
LDExecution >> graphNamed: anIri [
	"The graph from the dataset, or from the block of the program. An unknown graph is empty."

	^ dataset graphNamed: anIri ifAbsent: [
			  options fetchesGraphs
				  ifTrue: [ options graphAt: anIri ]
				  ifFalse: [ LDGraph new ] ]
]

{ #category : 'graphs' }
LDExecution >> mergedGraphOf: graphs [

	| merged |
	graphs size = 1 ifTrue: [ ^ graphs first ].
	merged := LDGraph new.
	graphs do: [ :each | merged addAll: each ].
	^ merged
]

{ #category : 'accessing' }
LDExecution >> moment [
	"The time as an RDF literal. It is the same everywhere in one run."

	^ moment ifNil: [ moment := (options moment ifNil: [ DateAndTime now ]) asRdfTerm ]
]

{ #category : 'blank nodes' }
LDExecution >> nodeFor: aString [
	"The function BNODE gives the same node for the same text, inside of one solution only."

	^ nodes at: aString ifAbsentPut: [ LDBlankNode new ]
]

{ #category : 'accessing' }
LDExecution >> options [

	^ options
]

{ #category : 'accessing' }
LDExecution >> random [

	^ random ifNil: [ random := options random ifNil: [ Random new ] ]
]

{ #category : 'graphs' }
LDExecution >> resolve: aString [
	"The IRI for a text, or nil when the text is no IRI. It can be relative when the query has a base."

	| text |
	text := aString.
	(LDIriReference isAbsolute: text) ifFalse: [
			base ifNil: [ ^ nil ].
			text := base resolve: text ].
	^ [ LDIri from: text ]
		  on: LDError
		  do: [ nil ]
]

{ #category : 'services' }
LDExecution >> rowsOf: columns fromService: aServicePattern at: anIriOrNil [
	"What another server answers, as arrays. With SILENT, a failure gives one solution without values."

	^ [
	  (options solutionsOf: (LDSelect on: aServicePattern pattern) at: anIriOrNil) rowsWith: (columns collect: [ :each | each name ]) ]
		  on: Error
		  do: [ :error |
				  aServicePattern isSilent ifFalse: [ error pass ].
				  { (Array new: columns size) } ]
]

{ #category : 'graphs' }
LDExecution >> selectGraphsOf: aQuery [
	"FROM and FROM NAMED make a dataset of their own for the query."

	| found |
	(aQuery defaultGraphs isEmpty and: [ aQuery namedGraphs isEmpty ]) ifTrue: [ ^ self ].
	found := LDDataset new.
	found setDefaultGraph: (self mergedGraphOf: (aQuery defaultGraphs collect: [ :each | self graphNamed: each ])).
	aQuery namedGraphs do: [ :each | found graphNamed: each put: (self graphNamed: each) ].
	dataset := found
]

{ #category : 'initialization' }
LDExecution >> setDataset: aDataset options: anLDQueryOptions [

	dataset := aDataset.
	options := anLDQueryOptions.
	functions := LDFunctions for: self.
	nodes := Dictionary new
]

{ #category : 'blank nodes' }
LDExecution >> withOwnNodesDo: aBlock [

	| before |
	before := nodes.
	nodes := Dictionary new.
	^ aBlock ensure: [ nodes := before ]
]
