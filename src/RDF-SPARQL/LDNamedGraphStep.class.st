"
I choose the graph for GRAPH ?g: the one that the variable names already, or each named graph after the other. The steps in the pattern find it in the LDGraphSource that we share.
"
Class {
	#name : 'LDNamedGraphStep',
	#superclass : 'LDStep',
	#instVars : [
		'dataset',
		'source',
		'place'
	],
	#category : 'RDF-SPARQL-Steps',
	#package : 'RDF-SPARQL',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
LDNamedGraphStep class >> dataset: aDataset source: aSource place: anInteger [

	^ self basicNew setDataset: aDataset source: aSource place: anInteger
]

{ #category : 'running' }
LDNamedGraphStep >> run: aRow [

	(aRow at: place) ifNotNil: [ :name |
			source graph: (dataset graphNamed: name ifAbsent: [ ^ self ]).
			^ next run: aRow ].
	dataset namedGraphsDo: [ :name :graph |
			source graph: graph.
			aRow at: place put: name.
			next run: aRow ].
	aRow at: place put: nil
]

{ #category : 'running' }
LDNamedGraphStep >> setDataset: aDataset source: aSource place: anInteger [

	dataset := aDataset.
	source := aSource.
	place := anInteger
]
