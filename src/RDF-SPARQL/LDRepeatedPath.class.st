"
I follow a path several times: ex:knows* for any number of times, ex:knows+ for at least once, ex:knows? for at most once.

I give each node once, so a circle in the graph does not hold me. A path of no step leads from every node to itself, also when no fact is about the node.
"
Class {
	#name : 'LDRepeatedPath',
	#superclass : 'LDPath',
	#instVars : [
		'path',
		'allowsNone',
		'allowsMany'
	],
	#category : 'RDF-SPARQL-Paths',
	#package : 'RDF-SPARQL',
	#tag : 'Paths'
}

{ #category : 'instance creation' }
LDRepeatedPath class >> on: aPath allowsNone: aBoolean allowsMany: otherBoolean [

	^ self basicNew setPath: aPath allowsNone: aBoolean allowsMany: otherBoolean
]

{ #category : 'testing' }
LDRepeatedPath >> allowsMany [

	^ allowsMany
]

{ #category : 'testing' }
LDRepeatedPath >> allowsNone [
	"Whether a node leads to itself without any step."

	^ allowsNone
]

{ #category : 'planning' }
LDRepeatedPath >> canBeEmpty [

	^ allowsNone or: [ path canBeEmpty ]
]

{ #category : 'accessing' }
LDRepeatedPath >> estimateFactsIn: aGraph [

	| facts |
	facts := path estimateFactsIn: aGraph.
	allowsMany ifTrue: [ facts := facts * 10 ].
	^ allowsNone
		  ifTrue: [ facts + aGraph subjectCount + aGraph objectCount ]
		  ifFalse: [ facts ]
]

{ #category : 'following' }
LDRepeatedPath >> from: aNode in: aGraph do: aBlock [

	| found waiting |
	found := Set new.
	allowsNone ifTrue: [
			found add: aNode.
			aBlock value: aNode ].
	waiting := OrderedCollection with: aNode.
	[ waiting isEmpty ] whileFalse: [
			path from: waiting removeFirst in: aGraph do: [ :next |
					(found includes: next) ifFalse: [
							found add: next.
							allowsMany ifTrue: [ waiting add: next ].
							aBlock value: next ] ] ]
]

{ #category : 'following' }
LDRepeatedPath >> in: aGraph do: aBlock [

	self startsIn: aGraph do: [ :start | self from: start in: aGraph do: [ :end | aBlock value: start value: end ] ]
]

{ #category : 'comparing' }
LDRepeatedPath >> parts [

	^ {
		  path.
		  allowsNone.
		  allowsMany }
]

{ #category : 'accessing' }
LDRepeatedPath >> path [

	^ path
]

{ #category : 'following' }
LDRepeatedPath >> reversed [

	^ self class on: path reversed allowsNone: allowsNone allowsMany: allowsMany
]

{ #category : 'initialization' }
LDRepeatedPath >> setPath: aPath allowsNone: aBoolean allowsMany: otherBoolean [

	path := aPath.
	allowsNone := aBoolean.
	allowsMany := otherBoolean
]

{ #category : 'following' }
LDRepeatedPath >> startsIn: aGraph do: aBlock [
	"Each node where a way can begin, once."

	| starts |
	allowsNone ifTrue: [ ^ aGraph nodesDo: aBlock ].
	starts := Set new.
	path in: aGraph do: [ :start :end | starts add: start ].
	starts do: aBlock
]

{ #category : 'writing' }
LDRepeatedPath >> writeOn: aSparqlWriter [

	aSparqlWriter
		writeStep: path;
		nextPutAll: (allowsMany
				 ifFalse: [ '?' ]
				 ifTrue: [
						 allowsNone
							 ifTrue: [ '*' ]
							 ifFalse: [ '+' ] ])
]
