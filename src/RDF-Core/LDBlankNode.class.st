"
I am a thing without a name. I am equal to myself only: two blank nodes with the same label, read from two files, are two things.

	LDBlankNode new.
	LDBlankNode labeled: 'ana'

My label is only for people. A writer gives new labels when two nodes in one graph have the same.
"
Class {
	#name : 'LDBlankNode',
	#superclass : 'LDTerm',
	#instVars : [
		'label'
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
LDBlankNode class >> nextLabel [

	lastNumber := (lastNumber ifNil: [ 0 ]) + 1.
	^ 'n' , lastNumber printString
]

{ #category : 'comparing' }
LDBlankNode >> compareToSameKind: aBlankNode [
	"The standard gives no order. This one is always the same for the same nodes."

	self == aBlankNode ifTrue: [ ^ 0 ].
	^ (LDCharacters compare: self label with: aBlankNode label) = 0
		  ifTrue: [ self identityHash - aBlankNode identityHash ]
		  ifFalse: [ LDCharacters compare: self label with: aBlankNode label ]
]

{ #category : 'testing' }
LDBlankNode >> isBlankNode [

	^ true
]

{ #category : 'accessing' }
LDBlankNode >> label [

	^ label ifNil: [ label := self class nextLabel ]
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
