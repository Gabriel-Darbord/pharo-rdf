"
I read the facts of a text. Each fact goes to a block as soon as it is read, so I can read a file that is larger than the memory:

	(LDTurtleReader on: '<http://example.org/a> a <http://example.org/B> .')
		quadsDo: [ :subject :predicate :object :graph | Transcript show: subject; cr ]

The graph is nil for the default graph. After reading, #prefixes answers those that the text declares.

The base is the address of the text. IRIs that are not absolute are resolved with it. A text without a base, and that declares none, cannot have such IRIs.

Two blank nodes with the same label are the same node in one text, and never in two. So each reader is used once.
"
Class {
	#name : 'LDReader',
	#superclass : 'Object',
	#instVars : [
		'source',
		'base',
		'prefixes',
		'nodes',
		'action'
	],
	#category : 'RDF-Formats-Reading',
	#package : 'RDF-Formats',
	#tag : 'Reading'
}

{ #category : 'instance creation' }
LDReader class >> on: aStringOrStream [
	"A string, some bytes in UTF-8, or a stream on one of the two."

	^ self new setSource: aStringOrStream
]

{ #category : 'accessing' }
LDReader >> base: anIriOrNil [
	"The address of the text, as a string or an LDIri. It must be absolute."

	base := anIriOrNil ifNotNil: [ LDIriReference on: anIriOrNil asIri value ]
]

{ #category : 'reading' }
LDReader >> emit: aSubject predicate: aPredicate object: anObject graph: aName [

	action
		value: aSubject
		value: aPredicate
		value: anObject
		value: aName
]

{ #category : 'initialization' }
LDReader >> initialize [

	super initialize.
	prefixes := LDPrefixes new.
	nodes := Dictionary new
]

{ #category : 'reading' }
LDReader >> nodeLabeled: aString [

	^ nodes at: aString ifAbsentPut: [ LDBlankNode labeled: aString ]
]

{ #category : 'accessing' }
LDReader >> prefixes [

	^ prefixes
]

{ #category : 'enumerating' }
LDReader >> quadsDo: aBlock [
	"Give the subject, the predicate, the object and the graph of each fact to the block."

	action := aBlock.
	self read
]

{ #category : 'reading' }
LDReader >> read [
	"Read the whole text."

	self subclassResponsibility
]

{ #category : 'reading' }
LDReader >> resolve: aString [
	"The IRI for this text, which can be relative to the base."

	| text |
	text := (LDIriReference isAbsolute: aString)
		        ifTrue: [ aString ]
		        ifFalse: [
				        base ifNil: [ source signal: 'The IRI <{1}> is relative, and the text has no base.' format: { aString } ].
				        base resolve: aString ].
	^ LDIri unchecked: text
]

{ #category : 'initialization' }
LDReader >> setSource: aStringOrStream [

	source := LDSource on: aStringOrStream
]
