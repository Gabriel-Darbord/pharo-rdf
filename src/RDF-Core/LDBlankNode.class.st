"
I am a node without a name. I am equal only to myself: two nodes with the same label, from two files, are two nodes.

	LDBlankNode new.
	LDBlankNode labeled: 'b1'

My label is only for reading and writing. A node that has none gets one from its number. The numbers grow with each new node, so nodes are sorted in the order in which they were made.
"
Class {
	#name : 'LDBlankNode',
	#superclass : 'LDTerm',
	#instVars : [
		'label',
		'number'
	],
	#classInstVars : [
		'lastNumber'
	],
	#category : 'RDF-Core-Terms',
	#package : 'RDF-Core',
	#tag : 'Terms'
}

{ #category : 'instance creation' }
LDBlankNode class >> labeled: aString [

	^ self new setLabel: aString
]

{ #category : 'private' }
LDBlankNode class >> nextNumber [

	^ lastNumber := (lastNumber ifNil: [ 0 ]) + 1
]

{ #category : 'comparing' }
LDBlankNode >> compareToSameKind: aBlankNode [
	"The standard gives no order."

	^ number - aBlankNode number
]

{ #category : 'accessing' }
LDBlankNode >> givenLabel [
	"The label that a file or a program gave me, or nil."

	^ label
]

{ #category : 'initialization' }
LDBlankNode >> initialize [

	super initialize.
	number := self class nextNumber
]

{ #category : 'testing' }
LDBlankNode >> isBlankNode [

	^ true
]

{ #category : 'accessing' }
LDBlankNode >> label [

	^ label ifNil: [ 'n' , number printString ]
]

{ #category : 'accessing' }
LDBlankNode >> number [

	^ number
]

{ #category : 'initialization' }
LDBlankNode >> setLabel: aString [

	label := aString
]

{ #category : 'comparing' }
LDBlankNode >> sortRank [

	^ 0
]

{ #category : 'writing' }
LDBlankNode >> writeNTriplesOn: aStream [

	aStream
		nextPutAll: '_:';
		nextPutAll: self label
]
