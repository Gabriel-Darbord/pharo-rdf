"
I write TriG: the default graph as Turtle, then each named graph between braces.

A blank node that is in several graphs, or that names one, always has a label.
"
Class {
	#name : 'LDTriGWriter',
	#superclass : 'LDTurtleWriter',
	#category : 'RDF-Formats-Writing',
	#package : 'RDF-Formats',
	#tag : 'Writing'
}

{ #category : 'writing' }
LDTriGWriter >> findSharedNodesOf: aDataset [

	| seen |
	seen := IdentityDictionary new.
	aDataset quadsDo: [ :subject :predicate :object :name |
			{
				subject.
				object } do: [ :term | (term isBlankNode and: [ (seen at: term ifAbsentPut: [ name ]) ~= name ]) ifTrue: [ shared add: term ] ] ].
	aDataset graphNames do: [ :each | shared add: each ]
]

{ #category : 'writing' }
LDTriGWriter >> write: aGraphOrDataset [

	| dataset |
	dataset := aGraphOrDataset asDataset.
	self begin: dataset.
	self findSharedNodesOf: dataset.
	self writeGraph: dataset defaultGraph.
	(self graphNamesOf: dataset) do: [ :name |
			self newLine.
			self writeLabelOrTerm: name.
			stream nextPutAll: ' {'.
			self nest: [ self writeGraph: (dataset graphNamed: name) ].
			stream
				nextPut: $};
				lf ]
]
