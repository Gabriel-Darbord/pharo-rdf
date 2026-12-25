"
I know which characters the names in Turtle, SPARQL and XML can have.

	LDCharacters isNameStart: $a.
	LDCharacters isNamePart: $-

My table has one byte for each character below 256, with a bit for each question. The others are in ranges.
"
Class {
	#name : 'LDCharacters',
	#superclass : 'Object',
	#classInstVars : [
		'classes'
	],
	#category : 'RDF-Core-Terms',
	#package : 'RDF-Core',
	#tag : 'Terms'
}

{ #category : 'private' }
LDCharacters class >> classOf: aCharacter [

	^ classes at: aCharacter asInteger + 1
]

{ #category : 'comparing' }
LDCharacters class >> compare: aString with: otherString [
	"By the numbers of the characters in Unicode, as the standards ask."

	| common |
	common := aString size min: otherString size.
	1 to: common do: [ :index |
			| one other |
			one := (aString at: index) asInteger.
			other := (otherString at: index) asInteger.
			one = other ifFalse: [ ^ one - other ] ].
	^ aString size - otherString size
]

{ #category : 'private' }
LDCharacters class >> computeIsNamePart: code [

	(self computeIsNameStart: code) ifTrue: [ ^ true ].
	(code between: 48 and: 57) ifTrue: [ ^ true ].
	^ code = 45 or: [
		  code = 95 or: [ code = 16rB7 or: [ (code between: 16r300 and: 16r36F) or: [ code between: 16r203F and: 16r2040 ] ] ] ]
]

{ #category : 'private' }
LDCharacters class >> computeIsNameStart: code [

	(code between: 65 and: 90) ifTrue: [ ^ true ].
	(code between: 97 and: 122) ifTrue: [ ^ true ].
	code < 16rC0 ifTrue: [ ^ false ].
	code <= 16r2FF ifTrue: [ ^ code ~= 16rD7 and: [ code ~= 16rF7 ] ].
	code < 16r370 ifTrue: [ ^ false ].
	code <= 16r1FFF ifTrue: [ ^ code ~= 16r37E ].
	(code between: 16r200C and: 16r200D) ifTrue: [ ^ true ].
	(code between: 16r2070 and: 16r218F) ifTrue: [ ^ true ].
	(code between: 16r2C00 and: 16r2FEF) ifTrue: [ ^ true ].
	(code between: 16r3001 and: 16rD7FF) ifTrue: [ ^ true ].
	(code between: 16rF900 and: 16rFDCF) ifTrue: [ ^ true ].
	(code between: 16rFDF0 and: 16rFFFD) ifTrue: [ ^ true ].
	^ code between: 16r10000 and: 16rEFFFF
]

{ #category : 'writing' }
LDCharacters class >> escape: aString on: aStream [
	"Write the text of a string as N-Triples, Turtle and SPARQL need it between quotation marks."

	aString do: [ :each |
			(self isEscapedInString: each)
				ifTrue: [ self escapeCharacter: each on: aStream ]
				ifFalse: [ aStream nextPut: each ] ]
]

{ #category : 'writing' }
LDCharacters class >> escapeCharacter: aCharacter on: aStream [

	| index |
	aStream nextPut: $\.
	index := #( 34 92 10 13 9 8 12 ) indexOf: aCharacter asInteger.
	index > 0 ifTrue: [ ^ aStream nextPut: ('"\nrtbf' at: index) ].
	aStream nextPut: $u.
	aCharacter asInteger
		printOn: aStream
		base: 16
		length: 4
		padded: true
]

{ #category : 'initialization' }
LDCharacters class >> initialize [
	"Bit 1: the first letter of a name (PN_CHARS_BASE). Bit 2: a later one (PN_CHARS). Bit 4: a character that an IRI cannot have. Bit 8: a character that a string must escape."

	<script>
	classes := ByteArray new: 256.
	0 to: 255 do: [ :code |
			| character bits |
			character := Character value: code.
			bits := 0.
			(self computeIsNameStart: code) ifTrue: [ bits := bits + 1 ].
			(self computeIsNamePart: code) ifTrue: [ bits := bits + 2 ].
			(code <= 32 or: [ '<>"{}|^`\' includes: character ]) ifTrue: [ bits := bits + 4 ].
			(code < 32 or: [ code = 127 or: [ '"\' includes: character ] ]) ifTrue: [ bits := bits + 8 ].
			classes at: code + 1 put: bits ]
]

{ #category : 'testing' }
LDCharacters class >> isAsciiAlphanumeric: aCharacter [

	^ (self isAsciiLetter: aCharacter) or: [ self isAsciiDigit: aCharacter ]
]

{ #category : 'testing' }
LDCharacters class >> isAsciiDigit: aCharacter [

	^ aCharacter between: $0 and: $9
]

{ #category : 'testing' }
LDCharacters class >> isAsciiLetter: aCharacter [

	^ (aCharacter between: $a and: $z) or: [ aCharacter between: $A and: $Z ]
]

{ #category : 'testing' }
LDCharacters class >> isEscapedInString: aCharacter [

	| code |
	code := aCharacter asInteger.
	^ code < 256 and: [ (classes at: code + 1) anyMask: 8 ]
]

{ #category : 'testing' }
LDCharacters class >> isForbiddenInIri: aCharacter [

	| code |
	code := aCharacter asInteger.
	^ code < 256 and: [ (classes at: code + 1) anyMask: 4 ]
]

{ #category : 'testing' }
LDCharacters class >> isHexDigit: aCharacter [

	^ (self isAsciiDigit: aCharacter) or: [ (aCharacter between: $a and: $f) or: [ aCharacter between: $A and: $F ] ]
]

{ #category : 'testing' }
LDCharacters class >> isNamePart: aCharacter [
	"The rule PN_CHARS of Turtle and SPARQL."

	| code |
	code := aCharacter asInteger.
	^ code < 256
		  ifTrue: [ (classes at: code + 1) anyMask: 2 ]
		  ifFalse: [ self computeIsNamePart: code ]
]

{ #category : 'testing' }
LDCharacters class >> isNameStart: aCharacter [
	"The rule PN_CHARS_BASE of Turtle and SPARQL."

	| code |
	code := aCharacter asInteger.
	^ code < 256
		  ifTrue: [ (classes at: code + 1) anyMask: 1 ]
		  ifFalse: [ self computeIsNameStart: code ]
]
