"
I write a graph or a dataset on a stream of characters, so that reading it gives the same facts.

	String streamContents: [ :stream |
		(LDTurtleWriter on: stream) write: (LDGraph new add: { LDRdf type. LDRdfs label. 'type' }; yourself) ]

The facts are sorted, so that the same graph gives the same text, and a change of a file shows what changed.

Two blank nodes from two files can have the same label. I give each node one label, its own when no other node took it.
"
Class {
	#name : 'LDWriter',
	#superclass : 'Object',
	#instVars : [
		'stream',
		'labels',
		'takenLabels'
	],
	#category : 'RDF-Formats-Writing',
	#package : 'RDF-Formats',
	#tag : 'Writing'
}

{ #category : 'instance creation' }
LDWriter class >> on: aStream [

	^ self new setStream: aStream
]

{ #category : 'private' }
LDWriter >> graphNamesOf: aDataset [

	^ self sort: aDataset graphNames asArray
]

{ #category : 'private' }
LDWriter >> isLabel: aString [
	"Letters, digits, dashes and underscores only: every format takes them."

	^ aString isNotEmpty and: [
			  (LDCharacters isAsciiLetter: aString first) and: [
				  aString allSatisfy: [ :each | (LDCharacters isAsciiAlphanumeric: each) or: [ '-_' includes: each ] ] ] ]
]

{ #category : 'private' }
LDWriter >> labelOf: aNode [

	^ labels at: aNode ifAbsentPut: [
			  | label |
			  label := aNode givenLabel.
			  (label isNil or: [ (takenLabels includes: label) or: [ (self isLabel: label) not ] ]) ifTrue: [ label := self newLabel ].
			  takenLabels add: label ]
]

{ #category : 'private' }
LDWriter >> needOneGraph: aGraphOrDataset [
	"The default graph. Signal an error when facts of named graphs would be lost."

	| dataset |
	dataset := aGraphOrDataset asDataset.
	dataset size = dataset defaultGraph size ifFalse: [
		LDError signal: 'This format has no named graphs. TriG and N-Quads have them.' ].
	^ dataset defaultGraph
]

{ #category : 'private' }
LDWriter >> newLabel [

	| number |
	number := labels size + 1.
	[ takenLabels includes: 'b' , number printString ] whileTrue: [ number := number + 1 ].
	^ 'b' , number printString
]

{ #category : 'private' }
LDWriter >> objectsOf: aSubject predicate: aPredicate in: aGraph [

	^ self sort: (aGraph objectsOf: aSubject predicate: aPredicate)
]

{ #category : 'private' }
LDWriter >> predicatesOf: aSubject in: aGraph [
	"The type comes first."

	| predicates |
	predicates := OrderedCollection new.
	aGraph predicatesOf: aSubject do: [ :each | each = LDRdf type ifFalse: [ predicates add: each ] ].
	self sort: predicates.
	(aGraph countSubject: aSubject predicate: LDRdf type object: nil) > 0 ifTrue: [ predicates addFirst: LDRdf type ].
	^ predicates
]

{ #category : 'initialization' }
LDWriter >> setStream: aStream [

	stream := aStream.
	labels := IdentityDictionary new.
	takenLabels := Set new
]

{ #category : 'private' }
LDWriter >> sort: terms [

	^ terms sort: [ :one :other | (one compareTo: other) <= 0 ]
]

{ #category : 'private' }
LDWriter >> subjectsOf: aGraph [

	^ self sort: (Array new: aGraph subjectCount streamContents: [ :terms | aGraph subjectsDo: [ :each | terms nextPut: each ] ])
]

{ #category : 'writing' }
LDWriter >> write: aGraphOrDataset [

	self subclassResponsibility
]
