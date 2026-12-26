"
I am a value: a text, with the IRI of its datatype, and with a language when it is a text of a language.

	LDLiteral string: 'Ana'.
	LDLiteral string: 'chat' language: 'fr'.
	LDLiteral lexical: '007' datatype: LDXsd integer.
	12 asRdfTerm asObject

Two of me are equal, with =, when they are the same term: the same text, datatype and language. So 7 and 007 are not equal, but #hasSameValueAs: answers true for them.

My value is computed once, by the LDDatatype of my datatype. It is nil when the text does not fit the datatype, as in ""abc""^^xsd:integer. Such a literal is allowed in a graph.
"
Class {
	#name : 'LDLiteral',
	#superclass : 'LDTerm',
	#instVars : [
		'lexical',
		'datatype',
		'language',
		'value'
	],
	#category : 'RDF-Core-Terms',
	#package : 'RDF-Core',
	#tag : 'Terms'
}

{ #category : 'instance creation' }
LDLiteral class >> isLanguageTag: aString [
	"Letters, then parts of letters and digits, each after a dash."

	| parts |
	(aString isEmpty or: [ aString last = $- ]) ifTrue: [ ^ false ].
	parts := $- split: aString.
	^ (parts allSatisfy: [ :part | part isNotEmpty and: [ part allSatisfy: [ :each | LDCharacters isAsciiAlphanumeric: each ] ] ])
		  and: [ parts first allSatisfy: [ :each | LDCharacters isAsciiLetter: each ] ]
]

{ #category : 'instance creation' }
LDLiteral class >> lexical: aString datatype: anIri [

	^ self new setLexical: aString asString datatype: anIri asIri language: nil
]

{ #category : 'instance creation' }
LDLiteral class >> string: aString [

	^ self new setLexical: aString asString datatype: LDXsd string language: nil
]

{ #category : 'instance creation' }
LDLiteral class >> string: aString language: aLanguageTag [

	(self isLanguageTag: aLanguageTag) ifFalse: [ LDInvalidTerm signal: 'This is not a language tag: ' , aLanguageTag printString ].
	^ self new setLexical: aString asString datatype: LDRdf langString language: aLanguageTag asString
]

{ #category : 'comparing' }
LDLiteral >> = anObject [

	self == anObject ifTrue: [ ^ true ].
	^ self class == anObject class and: [
		  lexical = anObject lexical and: [ datatype = anObject datatype and: [ self hasSameLanguageAs: anObject ] ] ]
]

{ #category : 'converting' }
LDLiteral >> asObject [

	^ self value ifNil: [ self ] ifNotNil: [ :known | self type objectFor: known ]
]

{ #category : 'comparing' }
LDLiteral >> compareTextTo: aLiteral [

	| difference |
	difference := LDCharacters compare: lexical with: aLiteral lexical.
	difference = 0 ifFalse: [ ^ difference ].
	difference := datatype compareTo: aLiteral datatype.
	difference = 0 ifFalse: [ ^ difference ].
	^ LDCharacters compare: (language ifNil: [ '' ]) asLowercase with: (aLiteral language ifNil: [ '' ]) asLowercase
]

{ #category : 'comparing' }
LDLiteral >> compareToSameKind: aLiteral [
	"Values that can be compared come in their order, and the kinds of values one after the other."

	| difference |
	(self isComparableWith: aLiteral) ifTrue: [
			difference := self type compare: self with: aLiteral.
			difference = 0 ifFalse: [ ^ difference ] ].
	difference := self type sortRank - aLiteral type sortRank.
	difference = 0 ifFalse: [ ^ difference ].
	^ self compareTextTo: aLiteral
]

{ #category : 'accessing' }
LDLiteral >> datatype [
	"The IRI of my datatype."

	^ datatype
]

{ #category : 'comparing' }
LDLiteral >> hasSameLanguageAs: aLiteral [
	"RDF compares languages without regard to case."

	language ifNil: [ ^ aLiteral language isNil ].
	^ aLiteral language isNotNil and: [ language sameAs: aLiteral language ]
]

{ #category : 'comparing' }
LDLiteral >> hasSameValueAs: aTerm [

	aTerm isLiteralTerm ifFalse: [ ^ false ].
	(self isComparableWith: aTerm) ifTrue: [ ^ self type is: self equalTo: aTerm ].
	self = aTerm ifTrue: [ ^ true ].
	"The value of a text with a language is never the value of another literal. Of all others, the standard says that a difference is not known."
	^ (language isNotNil or: [ aTerm language isNotNil ])
		  ifTrue: [ false ]
		  ifFalse: [ nil ]
]

{ #category : 'comparing' }
LDLiteral >> hash [

	^ lexical hash bitXor: datatype hash
]

{ #category : 'comparing' }
LDLiteral >> isComparableWith: aLiteral [

	^ self type valueSpace = aLiteral type valueSpace and: [ self value isNotNil and: [ aLiteral value isNotNil ] ]
]

{ #category : 'testing' }
LDLiteral >> isIllTyped [

	^ self type isKnown and: [ self value isNil ]
]

{ #category : 'testing' }
LDLiteral >> isLiteralTerm [

	^ true
]

{ #category : 'testing' }
LDLiteral >> isNumeric [
	"Whether I am a number of XML Schema, with a text that fits."

	^ self type isNumeric and: [ self value isNotNil ]
]

{ #category : 'testing' }
LDLiteral >> isString [
	"Whether my datatype is xsd:string."

	^ datatype = LDXsd string
]

{ #category : 'testing' }
LDLiteral >> isText [
	"Whether I am an xsd:string, or a text with a language."

	^ language isNotNil or: [ self isString ]
]

{ #category : 'comparing' }
LDLiteral >> isValueLessThan: aTerm [
	"Answer true or false, or nil when the two have no order."

	^ (aTerm isLiteralTerm and: [ self isComparableWith: aTerm ])
		  ifTrue: [ self type is: self lessThan: aTerm ]
		  ifFalse: [ nil ]
]

{ #category : 'accessing' }
LDLiteral >> language [
	"My language tag, or nil."

	^ language
]

{ #category : 'accessing' }
LDLiteral >> lexical [
	"My text, as it was written."

	^ lexical
]

{ #category : 'initialization' }
LDLiteral >> setLexical: aString datatype: anIri language: aLanguageTag [

	lexical := aString.
	datatype := anIri.
	language := aLanguageTag
]

{ #category : 'initialization' }
LDLiteral >> setValue: anObject [

	value := anObject
]

{ #category : 'comparing' }
LDLiteral >> sortRank [

	^ 2
]

{ #category : 'accessing' }
LDLiteral >> type [
	"What is known about my datatype."

	^ LDDatatype at: datatype
]

{ #category : 'accessing' }
LDLiteral >> value [
	"The value that my datatype gives to my text, or nil when the text does not fit it or when the datatype is unknown."

	value ifNil: [ value := (self type valueOf: self) ifNil: [ self ] ].
	^ value == self
		  ifTrue: [ nil ]
		  ifFalse: [ value ]
]

{ #category : 'writing' }
LDLiteral >> writeNTriplesOn: aStream [

	aStream nextPut: $".
	LDCharacters escape: lexical on: aStream.
	aStream nextPut: $".
	self writeSuffixOn: aStream writingIriWith: [ :iri | iri writeNTriplesOn: aStream ]
]

{ #category : 'writing' }
LDLiteral >> writeSuffixOn: aStream writingIriWith: aBlock [

	language ifNotNil: [
			^ aStream
				  nextPut: $@;
				  nextPutAll: language ].
	self isString ifTrue: [ ^ self ].
	aStream nextPutAll: '^^'.
	aBlock value: datatype
]
