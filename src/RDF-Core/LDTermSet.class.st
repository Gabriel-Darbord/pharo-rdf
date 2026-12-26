"
I am the terms at the end of a path in the index of a graph, when there are two or more. A single term stands there for itself, and answers the same messages.
"
Class {
	#name : 'LDTermSet',
	#superclass : 'Set',
	#category : 'RDF-Core-Graphs',
	#package : 'RDF-Core',
	#tag : 'Graphs'
}

{ #category : 'index' }
LDTermSet >> leafAdding: aTerm [

	self add: aTerm
]

{ #category : 'index' }
LDTermSet >> leafDo: aBlock [

	self do: aBlock
]

{ #category : 'index' }
LDTermSet >> leafIncludes: aTerm [

	^ self includes: aTerm
]

{ #category : 'index' }
LDTermSet >> leafRemoving: aTerm [

	self remove: aTerm ifAbsent: [ ].
	^ self size = 1
		  ifTrue: [ self anyOne ]
		  ifFalse: [ self ]
]

{ #category : 'index' }
LDTermSet >> leafSize [

	^ self size
]
