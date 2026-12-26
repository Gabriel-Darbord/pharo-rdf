"
I am a condition of a FILTER that waits, in an LDChain, for the values of its variables.
"
Class {
	#name : 'LDCondition',
	#superclass : 'Object',
	#instVars : [
		'expression',
		'source',
		'visible',
		'needed'
	],
	#category : 'RDF-SPARQL-Evaluation',
	#package : 'RDF-SPARQL',
	#tag : 'Evaluation'
}

{ #category : 'instance creation' }
LDCondition class >> on: anExpression source: aSource visible: aSetOrNil [

	^ self basicNew setExpression: anExpression source: aSource visible: aSetOrNil
]

{ #category : 'accessing' }
LDCondition >> isReadyWith: aSet [
	"Whether the values of the variables that I need cannot change any more."

	^ aSet includesAll: needed
]

{ #category : 'accessing' }
LDCondition >> setExpression: anExpression source: aSource visible: aSetOrNil [

	expression := anExpression.
	source := aSource.
	visible := aSetOrNil.
	needed := anExpression variables.
	visible ifNotNil: [ needed := needed intersection: visible ]
]

{ #category : 'accessing' }
LDCondition >> stepIn: aFrame certain: aSet [

	^ LDFilterStep test: (expression testBlockIn: (LDScope
				    frame: aFrame
				    source: source
				    visible: visible
				    certain: aSet copy))
]
