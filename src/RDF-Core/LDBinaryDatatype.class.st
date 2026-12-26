"
I am xsd:hexBinary or xsd:base64Binary. My values are byte arrays. My decoder is the selector of the message that reads a text.
"
Class {
	#name : 'LDBinaryDatatype',
	#superclass : 'LDDatatype',
	#instVars : [
		'decoder'
	],
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'initialization' }
LDBinaryDatatype class >> addKnownTo: aDictionary [

	#( hexBinary bytesFromHex: base64Binary bytesFromBase64: ) pairsDo: [ :type :decoder |
		self add: (self new setDecoder: decoder) named: type to: aDictionary ]
]

{ #category : 'decoding' }
LDBinaryDatatype >> bytesFromBase64: aString [
	"XML Schema allows a space between two characters."

	| text padding |
	text := aString reject: [ :each | each = Character space ].
	padding := text size - (text findLast: [ :each | each ~= $= ]).
	(text size \\ 4 = 0 and: [ padding <= 2 ]) ifFalse: [ ^ nil ].
	((text allButLast: padding) allSatisfy: [ :each | each = $+ or: [ each = $/ or: [ LDCharacters isAsciiAlphanumeric: each ] ] ])
		ifFalse: [ ^ nil ].
	^ text base64Decoded
]

{ #category : 'decoding' }
LDBinaryDatatype >> bytesFromHex: aString [

	(aString size even and: [ aString allSatisfy: [ :each | LDCharacters isHexDigit: each ] ]) ifFalse: [ ^ nil ].
	^ ByteArray readHexFrom: aString
]

{ #category : 'values' }
LDBinaryDatatype >> lexicalOf: aByteArray [

	^ decoder = #bytesFromHex:
		  ifTrue: [ aByteArray hex asUppercase ]
		  ifFalse: [ aByteArray base64Encoded ]
]

{ #category : 'initialization' }
LDBinaryDatatype >> setDecoder: aSelector [

	decoder := aSelector
]

{ #category : 'accessing' }
LDBinaryDatatype >> sortRank [

	^ 7
]

{ #category : 'values' }
LDBinaryDatatype >> valueOf: aLiteral [

	^ self perform: decoder with: aLiteral lexical
]

{ #category : 'accessing' }
LDBinaryDatatype >> valueSpace [

	^ #binary -> iri
]
