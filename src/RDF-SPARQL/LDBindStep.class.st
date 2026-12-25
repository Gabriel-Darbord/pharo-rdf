"
I put the value of an expression in the row. After an error the row goes on without it.
"
Class {
	#name : 'LDBindStep',
	#superclass : 'LDStep',
	#instVars : [
		'value',
		'place'
	],
	#category : 'RDF-SPARQL-Steps',
	#package : 'RDF-SPARQL',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
LDBindStep class >> place: anInteger value: aBlock [

	^ self basicNew setPlace: anInteger value: aBlock
]

{ #category : 'running' }
LDBindStep >> run: aRow [

	| term |
	term := value value: aRow.
	term ifNil: [ ^ next run: aRow ].
	(aRow at: place) ifNotNil: [ :other |
			term = other ifTrue: [ next run: aRow ].
			^ self ].
	aRow at: place put: term.
	next run: aRow.
	aRow at: place put: nil
]

{ #category : 'running' }
LDBindStep >> setPlace: anInteger value: aBlock [

	place := anInteger.
	value := aBlock
]
