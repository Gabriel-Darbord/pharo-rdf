"
I turn pieces of bytes in UTF-8 into text. A character can be cut between two pieces: I keep its first bytes for the next piece.

	LDUtf8Decoder new decode: #[ 104 195 169 ]

I refuse what the standard refuses: a byte that is not in its place, a character written with too many bytes, a surrogate, and a number above 16r10FFFF. The decoder of Pharo refuses them too, but it does not tell where, and it drops the character 16rFEFF at the beginning of each piece.
"
Class {
	#name : 'LDUtf8Decoder',
	#superclass : 'Object',
	#instVars : [
		'rest'
	],
	#category : 'RDF-Formats-Reading',
	#package : 'RDF-Formats',
	#tag : 'Reading'
}

{ #category : 'private' }
LDUtf8Decoder >> characterIn: bytes at: index size: size ifWrong: aBlock [

	| code |
	code := (bytes at: index) bitAnd: (#( 31 15 7 ) at: size - 1).
	index + 1 to: index + size - 1 do: [ :each |
			| byte |
			byte := bytes at: each.
			(byte bitAnd: 16rC0) = 16r80 ifFalse: [ ^ aBlock value ].
			code := (code bitShift: 6) + (byte bitAnd: 63) ].
	(code < (#( 16r80 16r800 16r10000 ) at: size - 1) or: [ code > 16r10FFFF or: [ code between: 16rD800 and: 16rDFFF ] ]) ifTrue: [
		^ aBlock value ].
	^ Character value: code
]

{ #category : 'decoding' }
LDUtf8Decoder >> decode: aByteArray [

	| bytes |
	(rest isEmpty and: [ self isAscii: aByteArray ]) ifTrue: [ ^ aByteArray asString ].
	bytes := rest , aByteArray.
	rest := #[  ].
	^ String new: bytes size streamContents: [ :text |
			  | index |
			  index := 1.
			  [ index <= bytes size ] whileTrue: [
					  | byte size |
					  byte := bytes at: index.
					  byte < 128
						  ifTrue: [
								  text nextPut: (Character value: byte).
								  index := index + 1 ]
						  ifFalse: [
								  size := self sizeFrom: byte ifWrong: [ self refuse: text ].
								  index + size - 1 > bytes size
									  ifTrue: [ rest := bytes copyFrom: index to: bytes size ]
									  ifFalse: [
											  text nextPut: (self
													   characterIn: bytes
													   at: index
													   size: size
													   ifWrong: [ self refuse: text ]) ].
								  index := index + size ] ] ]
]

{ #category : 'initialization' }
LDUtf8Decoder >> initialize [

	super initialize.
	rest := #[  ]
]

{ #category : 'private' }
LDUtf8Decoder >> isAscii: aByteArray [

	1 to: aByteArray size do: [ :index | (aByteArray at: index) > 127 ifTrue: [ ^ false ] ].
	^ true
]

{ #category : 'testing' }
LDUtf8Decoder >> isInsideCharacter [
	"Whether the bytes until now end in the middle of a character."

	^ rest isNotEmpty
]

{ #category : 'private' }
LDUtf8Decoder >> refuse: aTextStream [

	LDUtf8Error new
		readable: aTextStream contents;
		signal: 'These bytes are not text in UTF-8'
]

{ #category : 'private' }
LDUtf8Decoder >> sizeFrom: aByte ifWrong: aBlock [
	"The number of bytes of the character that begins with this one."

	(aByte between: 16rC2 and: 16rDF) ifTrue: [ ^ 2 ].
	(aByte between: 16rE0 and: 16rEF) ifTrue: [ ^ 3 ].
	(aByte between: 16rF0 and: 16rF4) ifTrue: [ ^ 4 ].
	^ aBlock value
]
