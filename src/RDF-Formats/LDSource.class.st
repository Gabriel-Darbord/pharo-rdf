"
I give the characters of a text to a reader, and I know the line and the column of each.

	| source |
	source := LDSource on: 'ex:name 12'.
	source span: LDCharacters nameParts

I read a stream in pieces and keep only the piece at work, so a file can be larger than the memory. The stream can have characters, or bytes in UTF-8.

A reader calls #beginToken where a word begins. From there on the text stays in my buffer, and #signal: names this place.
"
Class {
	#name : 'LDSource',
	#superclass : 'Object',
	#instVars : [
		'stream',
		'decoder',
		'buffer',
		'position',
		'limit',
		'tokenStart',
		'lines',
		'columns',
		'afterReturn'
	],
	#category : 'RDF-Formats-Reading',
	#package : 'RDF-Formats',
	#tag : 'Reading'
}

{ #category : 'instance creation' }
LDSource class >> on: aStringOrStream [
	"A string, some bytes in UTF-8, or a stream on one of the two."

	^ self new setStream: aStringOrStream readStream
]

{ #category : 'accessing' }
LDSource class >> pieceSize [
	"How many characters or bytes are read at once."

	^ 65536
]

{ #category : 'testing' }
LDSource >> atEnd [

	^ self peek isNil
]

{ #category : 'reading' }
LDSource >> beginToken [
	"What comes next is one word for the reader, until the next time."

	tokenStart := position
]

{ #category : 'private' }
LDSource >> countUntil: anIndex [
	"Count the lines and the columns up to this place in the buffer. A return and a line feed together end one line."

	1 to: anIndex do: [ :index |
			| code |
			code := (buffer at: index) asInteger.
			(code = 13 or: [ code = 10 ])
				ifTrue: [
						(code = 10 and: [ afterReturn ]) ifFalse: [ lines := lines + 1 ].
						columns := 1 ]
				ifFalse: [ columns := columns + 1 ].
			afterReturn := code = 13 ]
]

{ #category : 'private' }
LDSource >> decode: aByteArray [

	^ [ decoder decode: aByteArray ]
		  on: LDUtf8Error
		  do: [ :error | self refuseBytesAfter: error readable ]
]

{ #category : 'errors' }
LDSource >> describe: aCharacter [

	| code |
	code := aCharacter asInteger.
	code = 10 ifTrue: [ ^ 'the end of the line' ].
	code = 13 ifTrue: [ ^ 'the end of the line' ].
	code = 32 ifTrue: [ ^ 'a space' ].
	^ (code < 32 or: [ code between: 127 and: 159 ])
		  ifTrue: [ 'the character number ' , code printString ]
		  ifFalse: [ aCharacter asString surroundedBy: '"' ]
]

{ #category : 'private' }
LDSource >> fill [
	"Read the next piece, and forget what comes before the word at work. Answer whether there was a piece. A piece is at least as long as the word at work, so that a long word is not copied again and again."

	| piece kept |
	piece := (self nextPiece: (self class pieceSize max: limit - tokenStart)) ifNil: [ ^ false ].
	self countUntil: tokenStart - 1.
	kept := buffer copyFrom: tokenStart to: limit.
	buffer := kept isEmpty
		          ifTrue: [ piece ]
		          ifFalse: [ kept , piece ].
	position := position - tokenStart + 1.
	tokenStart := 1.
	limit := buffer size.
	^ true
]

{ #category : 'testing' }
LDSource >> isAtLineEnd [

	| next |
	next := self peek.
	^ next = Character lf or: [ next = Character cr ]
]

{ #category : 'reading' }
LDSource >> next [

	| character |
	character := self peek.
	character ifNotNil: [ position := position + 1 ].
	^ character
]

{ #category : 'private' }
LDSource >> nextPiece: aSize [
	"Answer nil at the end."

	| piece |
	stream ifNil: [ ^ nil ].
	[
		piece := stream next: aSize.
		piece isEmpty ifTrue: [
				stream := nil.
				decoder isInsideCharacter ifTrue: [ self refuseBytesAfter: '' ].
				^ nil ].
		piece isString ifFalse: [ piece := self decode: piece ].
		piece isEmpty ] whileTrue.
	^ piece
]

{ #category : 'reading' }
LDSource >> peek [
	"The next character, or nil at the end."

	position > limit ifTrue: [ self fill ifFalse: [ ^ nil ] ].
	^ buffer at: position
]

{ #category : 'reading' }
LDSource >> peekAt: anInteger [
	"The character after the next ones, as many as the number says. Nil when the text ends before it."

	[ position + anInteger > limit ] whileTrue: [ self fill ifFalse: [ ^ nil ] ].
	^ buffer at: position + anInteger
]

{ #category : 'errors' }
LDSource >> position [
	"The place of the next character. #signal:at: can name it later."

	^ position
]

{ #category : 'private' }
LDSource >> refuseBytesAfter: aString [

	self countUntil: limit.
	buffer := aString.
	limit := buffer size.
	position := limit + 1.
	self signalHere: 'These bytes are not text in UTF-8.'
]

{ #category : 'reading' }
LDSource >> returnToToken [
	"Read the word again from its beginning."

	position := tokenStart
]

{ #category : 'initialization' }
LDSource >> setStream: aStream [

	stream := aStream.
	decoder := LDUtf8Decoder new.
	buffer := ''.
	position := 1.
	tokenStart := 1.
	limit := 0.
	lines := 1.
	columns := 1.
	afterReturn := false.
	self peek = (Character value: 16rFEFF) ifTrue: [ self skipByteOrderMark ]
]

{ #category : 'errors' }
LDSource >> signal: aString [
	"The problem is with the word that began last."

	self signal: aString at: tokenStart
]

{ #category : 'private' }
LDSource >> signal: aString at: anIndex [

	self countUntil: anIndex - 1.
	^ LDSyntaxError signal: aString line: lines column: columns
]

{ #category : 'errors' }
LDSource >> signal: aString format: anArray [

	self signal: (aString format: anArray)
]

{ #category : 'errors' }
LDSource >> signalExpected: aString [
	"The next character is not what the reader needs."

	| next |
	next := self peek.
	self signalHere: (next ifNil: [ 'The text ends, but {1} must come here.' format: { aString } ] ifNotNil: [
				 '{1} must come here, not {2}.' format: {
						 aString capitalized.
						 (self describe: next) } ])
]

{ #category : 'errors' }
LDSource >> signalHere: aString [
	"The problem is with the next character."

	self signal: aString at: position
]

{ #category : 'reading' }
LDSource >> skip: anInteger [
	"Go over characters that were seen by #peek or #peekAt:."

	position := position + anInteger
]

{ #category : 'reading' }
LDSource >> skipAll: aKind [

	[
		[ position <= limit and: [ LDCharacters is: (buffer at: position) asInteger in: aKind ] ] whileTrue: [ position := position + 1 ].
		position > limit and: [ self fill ] ] whileTrue
]

{ #category : 'private' }
LDSource >> skipByteOrderMark [
	"It is no part of the text, and takes no column."

	buffer := buffer allButFirst.
	limit := limit - 1
]

{ #category : 'reading' }
LDSource >> skipIf: aCharacter [
	"Go over the next character when it is this one, and answer whether it was."

	self peek = aCharacter ifFalse: [ ^ false ].
	position := position + 1.
	^ true
]

{ #category : 'reading' }
LDSource >> skipLine [
	"Go to the end of the line."

	[ self atEnd or: [ self isAtLineEnd ] ] whileFalse: [
			position := position + 1.
			tokenStart := position ]
]

{ #category : 'reading' }
LDSource >> skipSpaces [
	"Go over spaces, ends of lines, and comments that begin with #."

	[
		self skipAll: LDCharacters spaces.
		tokenStart := position.
		self skipIf: $# ] whileTrue: [ self skipLine ]
]

{ #category : 'reading' }
LDSource >> span: aKind [
	"The text of the next characters that are all of this kind. It can be empty."

	| offset |
	offset := position - tokenStart.
	self skipAll: aKind.
	^ buffer copyFrom: tokenStart + offset to: position - 1
]

{ #category : 'reading' }
LDSource >> token [
	"The text read since the word began."

	^ buffer copyFrom: tokenStart to: position - 1
]
