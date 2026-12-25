"
I run the chain of an OPTIONAL. When it finds nothing for a row, the row goes on as it came.
"
Class {
	#name : 'LDOptionalStep',
	#superclass : 'LDStep',
	#instVars : [
		'addition',
		'found'
	],
	#category : 'RDF-SPARQL-Steps',
	#package : 'RDF-SPARQL',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
LDOptionalStep class >> on: aChain [

	^ self basicNew setChain: aChain
]

{ #category : 'running' }
LDOptionalStep >> run: aRow [

	found := false.
	addition run: aRow.
	found ifFalse: [ next run: aRow ]
]

{ #category : 'running' }
LDOptionalStep >> setChain: aChain [

	addition := aChain linkedTo: (LDEndStep do: [ :row |
				             found := true.
				             next run: row ])
]
