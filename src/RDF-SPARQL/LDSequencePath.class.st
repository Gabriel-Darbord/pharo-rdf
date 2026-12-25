"
I follow several paths one after the other: ex:knows/ex:name.
"
Class {
	#name : 'LDSequencePath',
	#superclass : 'LDPath',
	#instVars : [
		'steps'
	],
	#category : 'RDF-SPARQL-Paths',
	#package : 'RDF-SPARQL',
	#tag : 'Paths'
}

{ #category : 'instance creation' }
LDSequencePath class >> of: aCollection [

	^ self basicNew setSteps: (aCollection collect: [ :each | each asPath ] as: Array)
]

{ #category : 'planning' }
LDSequencePath >> canBeEmpty [

	^ steps allSatisfy: [ :each | each canBeEmpty ]
]

{ #category : 'accessing' }
LDSequencePath >> estimateFactsIn: aGraph [

	^ steps max: [ :each | each estimateFactsIn: aGraph ]
]

{ #category : 'following' }
LDSequencePath >> follow: anIndex from: aNode in: aGraph do: aBlock [

	anIndex > steps size ifTrue: [ ^ aBlock value: aNode ].
	(steps at: anIndex) from: aNode in: aGraph do: [ :next |
			self
				follow: anIndex + 1
				from: next
				in: aGraph
				do: aBlock ]
]

{ #category : 'following' }
LDSequencePath >> from: aNode in: aGraph do: aBlock [

	self
		follow: 1
		from: aNode
		in: aGraph
		do: aBlock
]

{ #category : 'following' }
LDSequencePath >> in: aGraph do: aBlock [

	steps first in: aGraph do: [ :start :next |
			self
				follow: 2
				from: next
				in: aGraph
				do: [ :end | aBlock value: start value: end ] ]
]

{ #category : 'comparing' }
LDSequencePath >> parts [

	^ steps
]

{ #category : 'rewriting' }
LDSequencePath >> patternsFrom: aSubject to: anObject in: aNamer [
	"The nodes between the steps become hidden variables."

	| node |
	node := aSubject.
	^ Array streamContents: [ :patterns |
			  steps doWithIndex: [ :each :index |
					  | next |
					  next := index = steps size
						          ifTrue: [ anObject ]
						          ifFalse: [ aNamer nextHiddenVariable ].
					  patterns nextPutAll: (each patternsFrom: node to: next in: aNamer).
					  node := next ] ]
]

{ #category : 'following' }
LDSequencePath >> reversed [

	^ self class of: (steps reversed collect: [ :each | each reversed ])
]

{ #category : 'initialization' }
LDSequencePath >> setSteps: anArray [

	steps := anArray
]

{ #category : 'accessing' }
LDSequencePath >> steps [

	^ steps
]

{ #category : 'writing' }
LDSequencePath >> writeOn: aSparqlWriter [

	steps do: [ :each | aSparqlWriter writeStep: each ] separatedBy: [ aSparqlWriter nextPutAll: '/' ]
]
