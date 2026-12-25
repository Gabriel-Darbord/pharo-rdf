"
I give the characters of an XML text. When it comes as bytes, its first bytes tell the encoding: a mark, or the word after encoding= in the first line.

UTF-8 is read in pieces. A text in another encoding is read into memory at once.
"
Class {
	#name : 'LDXmlSource',
	#superclass : 'LDSource',
	#instVars : [
		'isStarted'
	],
	#category : 'RDF-Formats-XML',
	#package : 'RDF-Formats',
	#tag : 'XML'
}

{ #category : 'private' }
LDXmlSource >> decode: aByteArray [

	| encoding rest |
	isStarted ifTrue: [ ^ super decode: aByteArray ].
	isStarted := true.
	encoding := self encodingOf: aByteArray.
	(#( 'utf8' 'usascii' 'ascii' ) includes: encoding) ifTrue: [ ^ super decode: aByteArray ].
	(ZnCharacterEncoder knownEncodingIdentifiers includes: encoding) ifFalse: [ self refuseEncoding: encoding ].
	rest := stream upToEnd.
	^ [ (ZnCharacterEncoder newForEncoding: encoding) decodeBytes: aByteArray , rest ]
		  on: Error
		  do: [ self refuseEncoding: encoding ]
]

{ #category : 'private' }
LDXmlSource >> encodingOf: aByteArray [
	"The name has small letters and digits only. UTF-16 is seen without its mark too: XML begins with <."

	| line start |
	((aByteArray beginsWith: #[ 254 255 ]) or: [ aByteArray beginsWith: #[ 0 60 ] ]) ifTrue: [ ^ 'utf16be' ].
	((aByteArray beginsWith: #[ 255 254 ]) or: [ aByteArray beginsWith: #[ 60 0 ] ]) ifTrue: [ ^ 'utf16le' ].
	line := (aByteArray first: (200 min: aByteArray size)) asString copyUpTo: $>.
	start := line findString: 'encoding'.
	start = 0 ifTrue: [ ^ 'utf8' ].
	line := line allButFirst: start + 7.
	line := line copyAfter: (line detect: [ :each | '"''' includes: each ] ifNone: [ ^ 'utf8' ]).
	^ (line copyUpTo: (line detect: [ :each | '"''' includes: each ] ifNone: [ ^ 'utf8' ])) asLowercase select: [ :each |
		  LDCharacters isAsciiAlphanumeric: each ]
]

{ #category : 'private' }
LDXmlSource >> refuseEncoding: aString [

	buffer := ''.
	limit := 0.
	position := 1.
	tokenStart := 1.
	self signalHere: ('This text cannot be read in its encoding, {1}.' format: { aString })
]

{ #category : 'initialization' }
LDXmlSource >> setStream: aStream [

	isStarted := false.
	super setStream: aStream
]
