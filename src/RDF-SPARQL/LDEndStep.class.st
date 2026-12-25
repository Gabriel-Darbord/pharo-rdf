"
I am the last step of a chain. I give each row to a block.
"
Class {
	#name : 'LDEndStep',
	#superclass : 'LDStep',
	#instVars : [
		'block'
	],
	#category : 'RDF-SPARQL-Steps',
	#package : 'RDF-SPARQL',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
LDEndStep class >> do: aBlock [

	^ self new
		  block: aBlock;
		  yourself
]

{ #category : 'running' }
LDEndStep >> block: aBlock [

	block := aBlock
]

{ #category : 'running' }
LDEndStep >> run: aRow [

	block value: aRow
]
