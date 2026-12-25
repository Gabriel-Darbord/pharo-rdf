"
I write N-Quads: each fact on its own line, with the name of its graph. A named graph without facts is lost, because the format cannot say it.
"
Class {
	#name : 'LDNQuadsWriter',
	#superclass : 'LDNTriplesWriter',
	#category : 'RDF-Formats-Writing',
	#package : 'RDF-Formats',
	#tag : 'Writing'
}

{ #category : 'writing' }
LDNQuadsWriter >> write: aGraphOrDataset [

	| dataset |
	dataset := aGraphOrDataset asDataset.
	self writeGraph: dataset defaultGraph name: nil.
	(self graphNamesOf: dataset) do: [ :name | self writeGraph: (dataset graphNamed: name) name: name ]
]
