"
I write solutions as tab-separated values. The terms are written as in N-Triples, so they can be read back.
"
Class {
	#name : 'LDTsvResultWriter',
	#superclass : 'LDResultWriter',
	#category : 'RDF-SPARQL-Results',
	#package : 'RDF-SPARQL',
	#tag : 'Results'
}

{ #category : 'private' }
LDTsvResultWriter >> textOf: aTermOrNil [

	aTermOrNil ifNil: [ ^ '' ].
	^ aTermOrNil isBlankNode
		  ifTrue: [ '_:' , (self labelOf: aTermOrNil) ]
		  ifFalse: [ aTermOrNil asNTriples copyReplaceAll: String tab with: '\t' ]
]

{ #category : 'private' }
LDTsvResultWriter >> writeRow: texts [

	texts do: [ :each | stream nextPutAll: each ] separatedBy: [ stream tab ].
	stream lf
]

{ #category : 'writing' }
LDTsvResultWriter >> writeSolutions: anLDSolutions [

	self writeRow: (anLDSolutions variables collect: [ :each | '?' , each ]).
	anLDSolutions rows do: [ :row | self writeRow: (row collect: [ :each | self textOf: each ]) ]
]
