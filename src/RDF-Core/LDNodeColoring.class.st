"
I give a number, called a color, to each blank node of some facts. The color depends only on the facts around the node, and not on its label. So the same node in a copy of the facts has the same color.

I start with one color for all, and compute new ones from the colors of the neighbors until there are no more different colors than before. LDIsomorphism uses me.
"
Class {
	#name : 'LDNodeColoring',
	#superclass : 'Object',
	#instVars : [
		'quads',
		'colors'
	],
	#category : 'RDF-Core-Graphs',
	#package : 'RDF-Core',
	#tag : 'Graphs'
}

{ #category : 'private' }
LDNodeColoring class >> group: aGroupOrNil with: aNode in: groups [
	"A group is an array of its nodes and its facts. The smaller of two groups joins the larger."

	| known small large |
	known := groups at: aNode ifAbsent: [ nil ].
	known ifNil: [
			large := aGroupOrNil ifNil: [
					         {
						         OrderedCollection new.
						         OrderedCollection new } ].
			large first add: aNode.
			^ groups at: aNode put: large ].
	(aGroupOrNil isNil or: [ aGroupOrNil == known ]) ifTrue: [ ^ known ].
	large := known.
	small := aGroupOrNil.
	small first size > large first size ifTrue: [
			large := aGroupOrNil.
			small := known ].
	small first do: [ :node | groups at: node put: large ].
	large first addAll: small first.
	large second addAll: small second.
	^ large
]

{ #category : 'instance creation' }
LDNodeColoring class >> on: aCollection [
	"The collection has arrays of four terms."

	^ self new setQuads: aCollection
]

{ #category : 'instance creation' }
LDNodeColoring class >> partsOf: aGraphOrDataset [
	"One of me for each group of facts whose blank nodes are connected. The groups say nothing about each other, so each can be compared alone. The facts without blank nodes are left out."

	| groups |
	groups := IdentityDictionary new.
	aGraphOrDataset quadsDo: [ :subject :predicate :object :graph |
			| quad group |
			quad := {
				        subject.
				        predicate.
				        object.
				        graph }.
			group := nil.
			quad do: [ :term | (term isNotNil and: [ term isBlankNode ]) ifTrue: [ group := self group: group with: term in: groups ] ].
			group ifNotNil: [ group second add: quad ] ].
	^ groups values asIdentitySet asArray collect: [ :each | self on: each second ]
]

{ #category : 'private' }
LDNodeColoring >> blankNodesDo: aBlock [

	quads do: [ :quad | quad do: [ :term | (term isNotNil and: [ term isBlankNode ]) ifTrue: [ aBlock value: term ] ] ]
]

{ #category : 'private' }
LDNodeColoring >> colorCount [

	^ colors values asSet size
]

{ #category : 'private' }
LDNodeColoring >> colorOf: aTerm [

	aTerm ifNil: [ ^ 3 ].
	^ aTerm isBlankNode
		  ifTrue: [ colors at: aTerm ]
		  ifFalse: [ aTerm hash ]
]

{ #category : 'private' }
LDNodeColoring >> mix: anInteger with: otherInteger [
	"A number of 56 bits, in two halves. The order of the two numbers matters."

	| low high |
	low := ((anInteger bitAnd: 16rFFFFFFF) hashMultiply + otherInteger bitAnd: 16rFFFFFFF) hashMultiply.
	high := (((anInteger bitShift: -28) + low) hashMultiply + (otherInteger bitShift: -28) bitAnd: 16rFFFFFFF) hashMultiply.
	^ (high bitShift: 28) + low
]

{ #category : 'accessing' }
LDNodeColoring >> nodesByColor [

	| nodes |
	nodes := Dictionary new: colors size.
	colors keysAndValuesDo: [ :node :color | nodes at: color put: node ].
	^ nodes
]

{ #category : 'accessing' }
LDNodeColoring >> nodesWithColor: aColor [

	^ Array streamContents: [ :stream | colors keysAndValuesDo: [ :node :color | color = aColor ifTrue: [ stream nextPut: node ] ] ]
]

{ #category : 'accessing' }
LDNodeColoring >> quads [

	^ quads
]

{ #category : 'computing' }
LDNodeColoring >> refine [
	"Compute the colors again and again, until this separates no more nodes."

	| count newCount |
	newCount := self colorCount.
	[
		count := newCount.
		self refineOnce.
		newCount := self colorCount.
		newCount > count and: [ newCount < colors size ] ] whileTrue
]

{ #category : 'private' }
LDNodeColoring >> refineOnce [
	"The new color of a node comes from its old one, and from the sum over its facts, so that the order of the facts does not matter."

	| sums |
	sums := IdentityDictionary new: colors size.
	quads do: [ :quad |
			| factColor |
			factColor := 7.
			quad do: [ :term | factColor := self mix: factColor with: (self colorOf: term) ].
			quad withIndexDo: [ :term :index |
					(term isNotNil and: [ term isBlankNode ]) ifTrue: [
						sums at: term put: (sums at: term ifAbsent: [ 0 ]) + (self mix: factColor with: index) ] ] ].
	colors := sums associations inject: (IdentityDictionary new: colors size) into: [ :new :each |
			          new at: each key put: (self mix: (colors at: each key) with: each value).
			          new ]
]

{ #category : 'private' }
LDNodeColoring >> separate: aNode [

	colors := colors copy.
	colors at: aNode put: 2.
	self refine
]

{ #category : 'computing' }
LDNodeColoring >> separating: aNode [
	"A copy of me in which this node is not like the others, with all that follows from it."

	^ self copy separate: aNode
]

{ #category : 'initialization' }
LDNodeColoring >> setQuads: aCollection [

	quads := aCollection.
	colors := IdentityDictionary new.
	self blankNodesDo: [ :node | colors at: node put: 1 ].
	self refine
]

{ #category : 'accessing' }
LDNodeColoring >> signature [
	"The colors in order. Two sides that are the same have the same signature."

	^ colors values asArray sort
]

{ #category : 'accessing' }
LDNodeColoring >> size [
	"The number of blank nodes."

	^ colors size
]

{ #category : 'accessing' }
LDNodeColoring >> smallestGroup [
	"Of the groups of nodes with the same color, the smallest that has more than one node, or nil when each node has its own color. The color breaks a tie, so that both sides choose the same group."

	| groups |
	colors size = self colorCount ifTrue: [ ^ nil ].
	groups := Dictionary new.
	colors keysAndValuesDo: [ :node :color | (groups at: color ifAbsentPut: [ OrderedCollection new ]) add: node ].
	^ (groups associations select: [ :each | each value size > 1 ]) detectMin: [ :each | each value size << 60 + each key ]
]
