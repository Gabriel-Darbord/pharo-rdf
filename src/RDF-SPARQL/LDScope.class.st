"
I tell an expression where the values of its variables are.

A FILTER sees the variables of its own braces only. I answer no place for the others, so they have no value, even when the row has one from outside.
"
Class {
	#name : 'LDScope',
	#superclass : 'Object',
	#instVars : [
		'frame',
		'source',
		'visible',
		'certain'
	],
	#category : 'RDF-SPARQL-Evaluation',
	#package : 'RDF-SPARQL',
	#tag : 'Evaluation'
}

{ #category : 'instance creation' }
LDScope class >> frame: aFrame source: aSource visible: aSetOrNil certain: aSet [
	"Nil makes every variable of the frame visible."

	^ self basicNew
		  setFrame: aFrame
		  source: aSource
		  visible: aSetOrNil
		  certain: aSet
]

{ #category : 'accessing' }
LDScope >> functions [

	^ frame execution functions
]

{ #category : 'accessing' }
LDScope >> placeOf: aVariable [
	"Nil when the expression does not see the variable."

	^ (self sees: aVariable)
		  ifTrue: [ frame placeOf: aVariable ]
		  ifFalse: [ nil ]
]

{ #category : 'accessing' }
LDScope >> placeOfAggregate: anAggregate [

	^ frame placeOf: anAggregate
]

{ #category : 'accessing' }
LDScope >> planInside: aPattern [
	"The plan for the pattern of EXISTS. What the expression sees are its parameters."

	| parameters inner chain simple |
	simple := aPattern simplifiedIn: frame layout.
	parameters := Set new.
	aPattern mentionedVariablesDo: [ :each | (self sees: each) ifTrue: [ parameters add: each ] ].
	inner := LDFrame execution: frame execution layout: frame layout parameters: parameters.
	chain := LDChain frame: inner source: source certain: (certain intersection: parameters).
	chain add: simple.
	^ LDExistsPlan frame: inner chain: chain
]

{ #category : 'accessing' }
LDScope >> sees: aVariable [

	^ visible isNil or: [ (visible includes: aVariable) or: [ frame hasParameter: aVariable ] ]
]

{ #category : 'accessing' }
LDScope >> setFrame: aFrame source: aSource visible: aSetOrNil certain: aSet [

	frame := aFrame.
	source := aSource.
	visible := aSetOrNil.
	certain := aSet
]

{ #category : 'accessing' }
LDScope >> valuesOf: blocks for: aRow [
	"The terms, or nil when one of them is an error."

	| values |
	values := Array new: blocks size.
	blocks doWithIndex: [ :each :index | values at: index put: ((each value: aRow) ifNil: [ ^ nil ]) ].
	^ values
]
