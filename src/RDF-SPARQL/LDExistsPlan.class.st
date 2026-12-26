"
I answer whether the pattern of an EXISTS has a solution for a row. The values of the row are the parameters of the pattern.
"
Class {
	#name : 'LDExistsPlan',
	#superclass : 'Object',
	#instVars : [
		'frame',
		'first',
		'end',
		'places'
	],
	#category : 'RDF-SPARQL-Evaluation',
	#package : 'RDF-SPARQL',
	#tag : 'Evaluation'
}

{ #category : 'instance creation' }
LDExistsPlan class >> frame: aFrame chain: aChain [

	^ self basicNew setFrame: aFrame chain: aChain
]

{ #category : 'evaluating' }
LDExistsPlan >> hasSolutionFor: aRow [

	| base |
	base := frame layout newRow.
	places do: [ :each | base at: each put: (aRow at: each) ].
	frame base: base.
	end block: [ :row | ^ true ].
	first run: frame newRow.
	^ false
]

{ #category : 'evaluating' }
LDExistsPlan >> setFrame: aFrame chain: aChain [

	frame := aFrame.
	places := aFrame parameters collect: [ :each | aFrame placeOf: each ] as: Array.
	end := LDEndStep new.
	first := aChain linkedTo: end
]
