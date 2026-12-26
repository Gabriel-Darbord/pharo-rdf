"
I am one run of an update. All changes of the dataset go through me, and I keep what I need to take them back when an operation fails.
"
Class {
	#name : 'LDUpdateRun',
	#superclass : 'Object',
	#instVars : [
		'dataset',
		'options',
		'base',
		'undos'
	],
	#category : 'RDF-SPARQL-Updates',
	#package : 'RDF-SPARQL',
	#tag : 'Updates'
}

{ #category : 'instance creation' }
LDUpdateRun class >> on: aDataset options: anLDQueryOptions [

	^ self new setDataset: aDataset options: anLDQueryOptions
]

{ #category : 'changing' }
LDUpdateRun >> addAll: aGraph to: anIriOrNil [

	self makeGraph: anIriOrNil.
	aGraph
		matchSubject: nil
		predicate: nil
		object: nil
		do: [ :subject :predicate :object |
				self
					addSubject: subject
					predicate: predicate
					object: object
					graph: anIriOrNil ]
]

{ #category : 'changing' }
LDUpdateRun >> addSubject: aSubject predicate: aPredicate object: anObject graph: anIriOrNil [

	| graph |
	graph := self makeGraph: anIriOrNil.
	(graph includesSubject: aSubject predicate: aPredicate object: anObject) ifTrue: [ ^ self ].
	graph addSubject: aSubject predicate: aPredicate object: anObject.
	undos add: [ graph removeSubject: aSubject predicate: aPredicate object: anObject ]
]

{ #category : 'accessing' }
LDUpdateRun >> base: anLDIriReferenceOrNil [

	base := anLDIriReferenceOrNil
]

{ #category : 'changing' }
LDUpdateRun >> clearGraph: anIriOrNil [

	| graph facts |
	graph := self existingGraph: anIriOrNil.
	graph isEmpty ifTrue: [ ^ self ].
	facts := graph copy.
	graph removeAll.
	undos add: [ graph addAll: facts ]
]

{ #category : 'accessing' }
LDUpdateRun >> dataset [

	^ dataset
]

{ #category : 'running' }
LDUpdateRun >> do: aBlock [
	"Run the block. When it does not come to its end, take back all changes."

	aBlock ifCurtailed: [ self undoTo: 0 ]
]

{ #category : 'changing' }
LDUpdateRun >> dropGraph: anIri [

	| graph |
	graph := self existingGraph: anIri.
	dataset removeGraphNamed: anIri.
	undos add: [ dataset graphNamed: anIri put: graph ]
]

{ #category : 'running' }
LDUpdateRun >> executionWith: aDefaultGraph [
	"What runs a query over the dataset as it is now, with another default graph."

	| seen |
	seen := LDDataset new setDefaultGraph: aDefaultGraph.
	dataset namedGraphsDo: [ :name :graph | seen graphNamed: name put: graph ].
	^ (LDExecution on: seen options: options)
		  base: base;
		  yourself
]

{ #category : 'accessing' }
LDUpdateRun >> existingGraph: anIriOrNil [
	"The graph with this name, or the default graph. It is an error when there is none."

	^ anIriOrNil
		  ifNil: [ dataset defaultGraph ]
		  ifNotNil: [
		  dataset graphNamed: anIriOrNil ifAbsent: [ LDError signal: 'There is no graph <{1}>.' format: { anIriOrNil value } ] ]
]

{ #category : 'accessing' }
LDUpdateRun >> graphOrEmpty: anIriOrNil [
	"The graph with this name, or an empty graph that is not in the dataset."

	^ anIriOrNil ifNil: [ dataset defaultGraph ] ifNotNil: [ dataset graphNamed: anIriOrNil ifAbsent: [ LDGraph new ] ]
]

{ #category : 'accessing' }
LDUpdateRun >> hasGraph: anIri [

	dataset graphNamed: anIri ifAbsent: [ ^ false ].
	^ true
]

{ #category : 'changing' }
LDUpdateRun >> makeGraph: anIriOrNil [
	"The graph with this name. A new one is made when there is none."

	| graph |
	anIriOrNil ifNil: [ ^ dataset defaultGraph ].
	^ dataset graphNamed: anIriOrNil ifAbsent: [
			  graph := dataset graphNamed: anIriOrNil.
			  undos add: [ dataset removeGraphNamed: anIriOrNil ].
			  graph ]
]

{ #category : 'accessing' }
LDUpdateRun >> options [

	^ options
]

{ #category : 'changing' }
LDUpdateRun >> removeSubject: aSubject predicate: aPredicate object: anObject graph: anIriOrNil [

	| graph |
	graph := self graphOrEmpty: anIriOrNil.
	(graph removeSubject: aSubject predicate: aPredicate object: anObject) ifTrue: [
		undos add: [ graph addSubject: aSubject predicate: aPredicate object: anObject ] ]
]

{ #category : 'initialization' }
LDUpdateRun >> setDataset: aDataset options: anLDQueryOptions [

	dataset := aDataset.
	options := anLDQueryOptions.
	undos := OrderedCollection new
]

{ #category : 'running' }
LDUpdateRun >> trying: aBlock [
	"Run the block. After an error, take back what it did and go on."

	| before |
	before := undos size.
	aBlock
		on: Error
		do: [ :error | self undoTo: before ]
]

{ #category : 'running' }
LDUpdateRun >> undoTo: aNumber [
	"Take back the last changes, until only so many are left."

	[ undos size > aNumber ] whileTrue: [ undos removeLast value ]
]
