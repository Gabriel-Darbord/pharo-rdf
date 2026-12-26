"
I name a thing with an IRI, a web address that can have any letter. Two of me are equal when their texts are the same, character by character, as RDF says.

	'http://example.org/ana' asIri.
	LDIri from: 'http://example.org/ana'

An IRI in a graph is always absolute. LDIriReference makes an absolute one from a relative one.
"
Class {
	#name : 'LDIri',
	#superclass : 'LDTerm',
	#instVars : [
		'value',
		'hash'
	],
	#category : 'RDF-Core-Terms',
	#package : 'RDF-Core',
	#tag : 'Terms'
}

{ #category : 'instance creation' }
LDIri class >> from: aString [
	"Answer the IRI with this text. Signal an error when it is not an absolute IRI."

	(LDIriReference isAbsolute: aString) ifFalse: [ LDInvalidTerm signal: 'This is not an absolute IRI: ' , aString printString ].
	^ self unchecked: aString asString
]

{ #category : 'instance creation' }
LDIri class >> unchecked: aString [
	"For readers, which checked the text already."

	^ self new setValue: aString
]

{ #category : 'comparing' }
LDIri >> = anObject [

	^ self == anObject or: [ self class == anObject class and: [ self hash = anObject hash and: [ value = anObject value ] ] ]
]

{ #category : 'converting' }
LDIri >> asIri [

	^ self
]

{ #category : 'comparing' }
LDIri >> compareToSameKind: anIri [

	^ LDCharacters compare: value with: anIri value
]

{ #category : 'comparing' }
LDIri >> hash [

	^ hash ifNil: [ hash := value hash ]
]

{ #category : 'testing' }
LDIri >> isIri [

	^ true
]

{ #category : 'accessing' }
LDIri >> localName [
	"My text after the last # or /, for people to read."

	| index |
	index := value findLast: [ :each | each = $# or: [ each = $/ ] ].
	^ (index = 0 or: [ index = value size ])
		  ifTrue: [ value ]
		  ifFalse: [ value allButFirst: index ]
]

{ #category : 'initialization' }
LDIri >> setValue: aString [

	value := aString
]

{ #category : 'comparing' }
LDIri >> sortRank [

	^ 1
]

{ #category : 'accessing' }
LDIri >> value [
	"My text."

	^ value
]

{ #category : 'writing' }
LDIri >> writeNTriplesOn: aStream [

	aStream
		nextPut: $<;
		nextPutAll: value;
		nextPut: $>
]
