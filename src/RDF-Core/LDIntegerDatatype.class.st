"
I am xsd:integer, or a datatype made from it with a least and a greatest value, such as xsd:byte. A limit that is nil does not exist.
"
Class {
	#name : 'LDIntegerDatatype',
	#superclass : 'LDNumberDatatype',
	#instVars : [
		'minimum',
		'maximum'
	],
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'initialization' }
LDIntegerDatatype class >> addKnownTo: aDictionary [

	{
		#( integer nil nil ).
		#( nonNegativeInteger 0 nil ).
		#( positiveInteger 1 nil ).
		#( nonPositiveInteger nil 0 ).
		#( negativeInteger nil -1 ) } do: [ :each |
		self add: (self new setMinimum: each second maximum: each third) named: each first to: aDictionary ].
	#( byte 8 short 16 int 32 long 64 ) pairsDo: [ :name :bits |
			self add: (self new setMinimum: (1 bitShift: bits - 1) negated maximum: (1 bitShift: bits - 1) - 1) named: name to: aDictionary.
			self add: (self new setMinimum: 0 maximum: (1 bitShift: bits) - 1) named: 'unsigned' , name capitalized to: aDictionary ]
]

{ #category : 'values' }
LDIntegerDatatype >> convert: aNumber [

	^ aNumber truncated
]

{ #category : 'arithmetic' }
LDIntegerDatatype >> divide: anInteger by: otherInteger [

	^ (LDDatatype at: LDXsd decimal) divide: anInteger by: otherInteger
]

{ #category : 'values' }
LDIntegerDatatype >> lexicalOf: anInteger [

	^ anInteger printString
]

{ #category : 'accessing' }
LDIntegerDatatype >> promotionRank [

	^ 1
]

{ #category : 'accessing' }
LDIntegerDatatype >> resultType [

	^ LDDatatype at: LDXsd integer
]

{ #category : 'initialization' }
LDIntegerDatatype >> setMinimum: anInteger maximum: otherInteger [

	minimum := anInteger.
	maximum := otherInteger
]

{ #category : 'values' }
LDIntegerDatatype >> valueOfText: aNumberText [

	| value |
	aNumberText isInteger ifFalse: [ ^ nil ].
	value := aNumberText asInteger.
	minimum ifNotNil: [ value < minimum ifTrue: [ ^ nil ] ].
	maximum ifNotNil: [ value > maximum ifTrue: [ ^ nil ] ].
	^ value
]
