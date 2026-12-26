"
I tell whether two graphs, or two datasets, are the same when their blank nodes have other names. I also find which node stands for which.

	| one other |
	one := LDGraph new.
	one add: { LDBlankNode new. LDRdfs label. 'Ana' }.
	other := LDGraph new.
	other add: { LDBlankNode new. LDRdfs label. 'Ana' }.
	(LDIsomorphism from: one to: other) mapping

Each side is an LDNodeColoring. It gives a number to each blank node, from the facts around it. Nodes with different numbers cannot stand for each other. When several nodes have the same number, I choose one pair, and go on with what this says about the others. When a choice fails, I try the next one. In the end the mapping is checked fact by fact, so a wrong number can cost time but cannot give a wrong answer.
"
Class {
	#name : 'LDIsomorphism',
	#superclass : 'Object',
	#instVars : [
		'left',
		'right'
	],
	#category : 'RDF-Core-Graphs',
	#package : 'RDF-Core',
	#tag : 'Graphs'
}

{ #category : 'instance creation' }
LDIsomorphism class >> from: aGraph to: otherGraph [
	"Both are graphs, or both are datasets."

	^ self new setLeft: aGraph right: otherGraph
]

{ #category : 'private' }
LDIsomorphism >> groundFactsOf: aGraph do: aBlock [

	aGraph quadsDo: [ :subject :predicate :object :graph |
			(subject isBlankNode or: [ object isBlankNode or: [ graph isNotNil and: [ graph isBlankNode ] ] ]) ifFalse: [
					aBlock value: {
							subject.
							predicate.
							object.
							graph } ] ]
]

{ #category : 'private' }
LDIsomorphism >> map: aColoring to: otherColoring into: aMapping [
	"Add the pairs of nodes to the mapping and answer true, or answer false when the two are not the same."

	| group separated |
	aColoring signature = otherColoring signature ifFalse: [ ^ false ].
	group := aColoring smallestGroup ifNil: [ ^ self mapByColor: aColoring to: otherColoring into: aMapping ].
	separated := aColoring separating: group value first.
	^ (otherColoring nodesWithColor: group key) anySatisfy: [ :node |
		  self map: separated to: (otherColoring separating: node) into: aMapping ]
]

{ #category : 'private' }
LDIsomorphism >> mapByColor: aColoring to: otherColoring into: aMapping [
	"Each color has one node on each side. Check it on the facts, because two colors can be the same by chance."

	| pairs others facts |
	aColoring quads size = otherColoring quads size ifFalse: [ ^ false ].
	others := otherColoring nodesByColor.
	pairs := IdentityDictionary new.
	aColoring nodesByColor keysAndValuesDo: [ :color :node |
			| other |
			other := others at: color.
			(aColoring twinsOf: node) size = (otherColoring twinsOf: other) size ifFalse: [ ^ false ].
			pairs at: node put: other.
			(aColoring twinsOf: node) with: (otherColoring twinsOf: other) do: [ :twin :otherTwin | pairs at: twin put: otherTwin ] ].
	facts := otherColoring quads asSet.
	(aColoring quads allSatisfy: [ :quad | facts includes: (quad collect: [ :term | pairs at: term ifAbsent: [ term ] ]) ]) ifFalse: [
		^ false ].
	aMapping addAll: pairs.
	^ true
]

{ #category : 'computing' }
LDIsomorphism >> mapping [
	"A dictionary from the blank nodes of the first to those of the second, or nil when the two are not the same."

	| mapping candidates |
	self sameFactsWithoutBlankNodes ifFalse: [ ^ nil ].
	mapping := IdentityDictionary new.
	candidates := Dictionary new.
	(LDNodeColoring partsOf: right) do: [ :each | (candidates at: each signature ifAbsentPut: [ OrderedCollection new ]) add: each ].
	(LDNodeColoring partsOf: left) do: [ :part |
			| similar found |
			similar := candidates at: part signature ifAbsent: [ ^ nil ].
			found := similar detect: [ :each | self map: part to: each into: mapping ] ifNone: [ ^ nil ].
			similar remove: found ].
	^ (candidates allSatisfy: [ :each | each isEmpty ]) ifTrue: [ mapping ]
]

{ #category : 'private' }
LDIsomorphism >> sameFactsWithoutBlankNodes [

	| facts |
	facts := Set new.
	self groundFactsOf: left do: [ :each | facts add: each ].
	self groundFactsOf: right do: [ :each | facts remove: each ifAbsent: [ ^ false ] ].
	^ facts isEmpty
]

{ #category : 'initialization' }
LDIsomorphism >> setLeft: aGraph right: otherGraph [

	left := aGraph.
	right := otherGraph
]
