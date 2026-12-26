"
I give a number, called a color, to each blank node of some facts. The color depends only on the facts around the node, and not on its label. So the same node in a copy of the facts has the same color.

I start with one color for all, and compute new ones from the colors of the neighbors until there are no more different colors than before. LDIsomorphism uses me.

Some nodes are twins: they have exactly the same facts, as the two values in ""_:x :has [], []"". I keep one of them, and its first color says how many it stands for. So a node with a thousand such values costs no more than a node with one.
"
Class {
	#name : 'LDNodeColoring',
	#superclass : 'Object',
	#instVars : [
		'quads',
		'colors',
		'twins'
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
LDNodeColoring >> factsAround: nodes [
	"A dictionary with the facts of each of the nodes. In a fact, nil is in the place of the node, and the second part says where this is."

	| facts |
	facts := IdentityDictionary new.
	nodes do: [ :node | facts at: node put: Set new ].
	quads do: [ :quad |
			quad do: [ :node |
					facts at: node ifPresent: [ :known |
							known add: {
									(quad collect: [ :term |
											 term == node
												 ifTrue: [ nil ]
												 ifFalse: [ term ] ]).
									(quad collect: [ :term | term == node ]) } ] ] ].
	^ facts
]

{ #category : 'private' }
LDNodeColoring >> mix: anInteger with: otherInteger [
	"A number of 56 bits, in two halves that depend on both numbers in different ways. The order of the two matters. The shifts are needed: with products and sums alone, different numbers fall together after some rounds."

	| low high otherLow otherHigh |
	low := anInteger bitAnd: 16rFFFFFFF.
	high := (anInteger bitShift: -28) bitAnd: 16rFFFFFFF.
	otherLow := otherInteger bitAnd: 16rFFFFFFF.
	otherHigh := (otherInteger bitShift: -28) bitAnd: 16rFFFFFFF.
	otherLow := (low + otherHigh) hashMultiply bitXor: otherLow.
	otherHigh := (high + otherInteger bitAnd: 16rFFFFFFF) hashMultiply bitXor: low.
	low := (otherLow bitXor: otherLow >> 13) hashMultiply.
	high := (otherHigh bitXor: otherHigh >> 15) hashMultiply.
	low := (low + high) hashMultiply.
	high := (high bitXor: low >> 9) hashMultiply.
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

{ #category : 'private' }
LDNodeColoring >> nodesWithSimilarFacts [
	"Groups of two nodes or more. A number made from the facts of a node separates nearly all that are not twins."

	| sums groups |
	sums := IdentityDictionary new: colors size.
	quads do: [ :quad |
			quad asIdentitySet do: [ :node |
					(node isNotNil and: [ node isBlankNode ]) ifTrue: [
							| fact |
							fact := quad inject: 7 into: [ :sum :term |
									        self mix: sum with: (term == node
											         ifTrue: [ 0 ]
											         ifFalse: [ term hash ]) ].
							sums at: node put: (sums at: node ifAbsent: [ 0 ]) + fact ] ] ].
	groups := Dictionary new.
	sums keysAndValuesDo: [ :node :sum | (groups at: sum ifAbsentPut: [ OrderedCollection new ]) add: node ].
	^ groups values select: [ :each | each size > 1 ]
]

{ #category : 'accessing' }
LDNodeColoring >> quads [

	^ quads
]

{ #category : 'computing' }
LDNodeColoring >> refine [
	"Compute the colors again and again, until this separates no more nodes. Two colors can fall together by chance: then I keep the colors from before, so that each choice of LDIsomorphism leaves fewer nodes to choose from."

	| count newCount previous |
	newCount := self colorCount.
	[
		count := newCount.
		previous := colors.
		self refineOnce.
		newCount := self colorCount.
		newCount < count ifTrue: [ colors := previous ].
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
LDNodeColoring >> removeTwins [
	"Keep one node of each group of twins, and give it a color that says how many there are."

	| groups facts removed |
	groups := self nodesWithSimilarFacts.
	groups ifEmpty: [ ^ self ].
	facts := self factsAround: groups flattened.
	removed := IdentitySet new.
	groups do: [ :nodes |
			self twinsAmong: nodes facts: facts do: [ :node :others |
					twins at: node put: others.
					colors at: node put: (self mix: 1 with: others size).
					removed addAll: others ] ].
	removed do: [ :each | colors removeKey: each ].
	quads := quads reject: [ :quad | quad anySatisfy: [ :term | removed includes: term ] ]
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
	twins := IdentityDictionary new.
	colors size > 2 ifTrue: [ self removeTwins ].
	self refine
]

{ #category : 'accessing' }
LDNodeColoring >> signature [
	"The colors in order. Two sides that are the same have the same signature."

	^ colors values asArray sort
]

{ #category : 'accessing' }
LDNodeColoring >> size [
	"The number of blank nodes. Twins count as one."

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

{ #category : 'private' }
LDNodeColoring >> twinsAmong: nodes facts: facts do: aBlock [
	"The nodes can be of several groups of twins, when the numbers of these are the same by chance. The block gets the first node of each group, and the others."

	| rest |
	rest := nodes.
	[ rest size > 1 ] whileTrue: [
			| first others |
			first := rest first.
			others := OrderedCollection new.
			rest := rest allButFirst reject: [ :each |
					        | isTwin |
					        isTwin := (facts at: each) = (facts at: first).
					        isTwin ifTrue: [ others add: each ].
					        isTwin ].
			others ifNotEmpty: [ aBlock value: first value: others ] ]
]

{ #category : 'accessing' }
LDNodeColoring >> twinsOf: aNode [
	"The other nodes that this one stands for."

	^ twins at: aNode ifAbsent: [ #(  ) ]
]
