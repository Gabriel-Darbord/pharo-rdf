"
I turn patterns into steps, one after the other. Each LDStep gets a row, gives values to more variables, and hands the row to the next step.

I know which variables have a value after my last step: some certainly, others only in some rows. With this I decide two things.

- A condition goes right after the step that gives its last variable a value.
- A pattern can begin with the values of the steps before it only when this does not change its solutions. For example, OPTIONAL must not see a value that comes from outside its braces. Such a pattern is computed alone, once, and its solutions are kept in an LDTableStep.
"
Class {
	#name : 'LDChain',
	#superclass : 'Object',
	#instVars : [
		'frame',
		'source',
		'steps',
		'certain',
		'possible',
		'conditions'
	],
	#category : 'RDF-SPARQL-Evaluation',
	#package : 'RDF-SPARQL',
	#tag : 'Evaluation'
}

{ #category : 'instance creation' }
LDChain class >> frame: aFrame source: aSource certain: aCollection [
	"The collection has the parameters of the frame that have a value in each base."

	^ self basicNew
		  setFrame: aFrame
		  source: aSource
		  certain: (Set withAll: aCollection)
		  possible: Set new
]

{ #category : 'accessing' }
LDChain >> add: aPattern [

	(aPattern isSafeIn: self)
		ifTrue: [ aPattern addStepsTo: self ]
		ifFalse: [ self addTableOf: aPattern ]
]

{ #category : 'accessing' }
LDChain >> addBinding: aVariable to: anExpression visible: aSetOrNil [

	| scope |
	scope := LDScope
		         frame: frame
		         source: source
		         visible: aSetOrNil
		         certain: certain copy.
	self
		addStep: (LDBindStep place: (frame placeOf: aVariable) value: (anExpression valueBlockIn: scope))
		certain: #(  )
		possible: { aVariable }
]

{ #category : 'accessing' }
LDChain >> addConditions: aCollection visible: aSet during: aBlock [
	"The block adds the pattern of a FILTER. Each condition goes where its variables have their values, or at the end."

	| added |
	added := aCollection flatCollect: [ :each |
		         each conjuncts collect: [ :part | LDCondition on: part source: source visible: aSet ] ].
	conditions addAll: added.
	self placeReadyConditions.
	aBlock value.
	added do: [ :each | (conditions identityIncludes: each) ifTrue: [ self placeCondition: each ] ]
]

{ #category : 'accessing' }
LDChain >> addFilter: anExpression [
	"A condition that sees everything and comes after all my steps."

	self placeCondition: (LDCondition on: anExpression source: source visible: nil)
]

{ #category : 'accessing' }
LDChain >> addStep: aStep certain: aCollection possible: otherCollection [

	steps add: aStep.
	certain addAll: aCollection.
	possible addAll: aCollection.
	possible addAll: otherCollection.
	self placeReadyConditions
]

{ #category : 'accessing' }
LDChain >> addStepOver: terms with: aBlock [
	"The block makes a step from the places of the variables among the terms. A place is nil for a term. A variable that comes again gets another place, and its values are compared afterwards."

	| seen places pairs |
	seen := Set new.
	pairs := OrderedCollection new.
	places := terms collect: [ :each |
			          each isVariable ifTrue: [
					          (seen includes: each)
						          ifTrue: [
								          | place |
								          place := frame layout newPlace.
								          pairs add: (LDSameStep place: (frame placeOf: each) and: place).
								          place ]
						          ifFalse: [
								          seen add: each.
								          frame placeOf: each ] ] ].
	steps add: (aBlock value: places).
	steps addAll: pairs.
	certain addAll: seen.
	possible addAll: seen.
	self placeReadyConditions
]

{ #category : 'accessing' }
LDChain >> addTable: aTable of: variables certain: aSet [

	| keys |
	keys := variables select: [ :each | (aSet includes: each) and: [ certain includes: each ] ].
	self
		addStep: (LDTableStep on: aTable keys: (keys collect: [ :each | variables indexOf: each ]))
		certain: aSet
		possible: variables
]

{ #category : 'accessing' }
LDChain >> addTableOf: aPattern [
	"Compute the pattern alone, and join its solutions."

	self
		addTable: (self tableOf: aPattern for: aPattern variables asArray)
		of: aPattern variables asArray
		certain: aPattern certainVariables
]

{ #category : 'accessing' }
LDChain >> aloneChain [
	"A chain that sees none of my steps."

	^ self class basicNew
		  setFrame: frame
		  source: source
		  certain: (certain select: [ :each | (frame hasParameter: each) and: [ (possible includes: each) not ] ])
		  possible: Set new
]

{ #category : 'accessing' }
LDChain >> branchChain [
	"A chain that goes on from here. It has no steps yet."

	^ self class basicNew
		  setFrame: frame
		  source: source
		  certain: certain copy
		  possible: possible copy
]

{ #category : 'accessing' }
LDChain >> certain [

	^ certain
]

{ #category : 'accessing' }
LDChain >> changes: variables except: aSet [
	"Whether a pattern can see from outside a value for one of the variables that it does not always set by itself."

	^ variables anySatisfy: [ :each | (possible includes: each) and: [ (aSet includes: each) not ] ]
]

{ #category : 'accessing' }
LDChain >> dataset [

	^ frame execution dataset
]

{ #category : 'accessing' }
LDChain >> frame [

	^ frame
]

{ #category : 'accessing' }
LDChain >> graph [

	^ source graph
]

{ #category : 'accessing' }
LDChain >> hasValueFor: aTermOrVariable [
	"Whether a step that comes now finds a value here, in some rows at least."

	^ aTermOrVariable isVariable not or: [
		  (possible includes: aTermOrVariable) or: [ (certain includes: aTermOrVariable) or: [ frame hasParameter: aTermOrVariable ] ] ]
]

{ #category : 'accessing' }
LDChain >> linkedTo: aStep [
	"The first of my steps, or this one when I have none. Each step knows the next one, and the last goes on with this one."

	^ LDStep link: steps to: aStep
]

{ #category : 'accessing' }
LDChain >> placeCondition: aCondition [

	conditions remove: aCondition ifAbsent: [ ].
	steps add: (aCondition stepIn: frame certain: certain)
]

{ #category : 'accessing' }
LDChain >> placeReadyConditions [

	(conditions select: [ :each | each isReadyWith: certain ]) do: [ :each | self placeCondition: each ]
]

{ #category : 'accessing' }
LDChain >> possible [

	^ possible
]

{ #category : 'accessing' }
LDChain >> setFrame: aFrame source: aSource certain: aSet possible: otherSet [

	frame := aFrame.
	source := aSource.
	certain := aSet.
	possible := otherSet.
	steps := OrderedCollection new.
	conditions := OrderedCollection new
]

{ #category : 'accessing' }
LDChain >> source [

	^ source
]

{ #category : 'accessing' }
LDChain >> steps [

	^ steps
]

{ #category : 'accessing' }
LDChain >> tableOf: aPattern for: variables [

	| chain places first end usesBase |
	chain := self aloneChain.
	chain add: aPattern.
	end := LDEndStep new.
	first := chain linkedTo: end.
	places := variables collect: [ :each | frame placeOf: each ].
	usesBase := false.
	aPattern mentionedVariablesDo: [ :each | (frame hasParameter: each) ifTrue: [ usesBase := true ] ].
	^ LDTable
		  frame: (usesBase ifTrue: [ frame ])
		  source: source
		  places: places
		  rows: [
				  | found |
				  found := OrderedCollection new.
				  end block: [ :row | found add: (places collect: [ :each | row at: each ]) ].
				  first run: frame newRow.
				  found ]
]

{ #category : 'accessing' }
LDChain >> withSource: aSource do: aBlock [
	"The patterns that the block adds read another graph."

	| before |
	before := source.
	source := aSource.
	^ aBlock ensure: [ source := before ]
]
