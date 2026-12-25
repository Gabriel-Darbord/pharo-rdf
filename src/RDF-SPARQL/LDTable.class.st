"
I keep the solutions of a part of a query that is computed alone. Each of my rows has only the values for my places.

I compute them when they are needed first, and again only when the base of the frame or the graph is another one.
"
Class {
	#name : 'LDTable',
	#superclass : 'Object',
	#instVars : [
		'frame',
		'source',
		'places',
		'block',
		'rows',
		'knownBase',
		'knownGraph'
	],
	#category : 'RDF-SPARQL-Steps',
	#package : 'RDF-SPARQL',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
LDTable class >> frame: aFrameOrNil source: aSourceOrNil places: anArray rows: aBlock [
	"The block computes my rows. Without a frame, they do not depend on its base. Without a source, they do not depend on the graph."

	^ self basicNew
		  setFrame: aFrameOrNil
		  source: aSourceOrNil
		  places: anArray
		  block: aBlock
]

{ #category : 'instance creation' }
LDTable class >> places: anArray rows: aBlock [
	"The rows are always the same."

	^ self
		  frame: nil
		  source: nil
		  places: anArray
		  rows: aBlock
]

{ #category : 'accessing' }
LDTable >> places [

	^ places
]

{ #category : 'accessing' }
LDTable >> rows [
	"The same collection, as long as my rows are the same."

	| base graph |
	base := frame ifNotNil: [ frame base ].
	graph := source ifNotNil: [ source graph ].
	(rows isNil or: [ knownBase ~~ base or: [ knownGraph ~~ graph ] ]) ifTrue: [
			rows := block value.
			knownBase := base.
			knownGraph := graph ].
	^ rows
]

{ #category : 'accessing' }
LDTable >> setFrame: aFrameOrNil source: aSourceOrNil places: anArray block: aBlock [

	frame := aFrameOrNil.
	source := aSourceOrNil.
	places := anArray.
	block := aBlock
]
