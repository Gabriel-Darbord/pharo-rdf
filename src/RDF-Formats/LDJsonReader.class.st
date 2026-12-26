"
I read a text in JSON, and answer dictionaries, arrays, strings, true, false and nil.

	(LDJsonReader on: '{""a"": [""x"", true]}') read

I follow the standard, RFC 8259, to the letter. The reader of Pharo also takes texts that are no JSON: it makes an object of any class that the text names, and it does not see what comes after the first value. That is no way to read what a server sends.

A name that is there twice in one object is an error, because one of the two values would be lost. A number is a literal with its text, as no format here needs the value.
"
Class {
	#name : 'LDJsonReader',
	#superclass : 'Object',
	#instVars : [
		'source',
		'depth'
	],
	#category : 'RDF-Formats-JSON',
	#package : 'RDF-Formats',
	#tag : 'JSON'
}

{ #category : 'instance creation' }
LDJsonReader class >> on: aStringOrStream [
	"A string, some bytes in UTF-8, or a stream on one of the two."

	^ self new setSource: (LDSource on: aStringOrStream)
]

{ #category : 'accessing' }
LDJsonReader >> maxDepth [
	"How many brackets can be open at once. Each takes some memory, and a damaged text could open them without end."

	^ 10000
]

{ #category : 'reading' }
LDJsonReader >> read [
	"The one value of the text."

	| value |
	value := self readValue.
	self skipSpaces.
	source atEnd ifFalse: [ source signalExpected: 'the end of the text' ].
	^ value
]

{ #category : 'private' }
LDJsonReader >> readArray [

	^ Array streamContents: [ :stream | self readItemsUntil: $] with: [ stream nextPut: self readValue ] ]
]

{ #category : 'strings' }
LDJsonReader >> readCharacter [

	| next |
	next := source peek ifNil: [ source signalExpected: 'the end of the string' ].
	next asInteger < 32 ifTrue: [ source signalExpected: 'the end of the string' ].
	source skip: 1.
	^ next = $\
		  ifTrue: [ self readEscape ]
		  ifFalse: [ next ]
]

{ #category : 'strings' }
LDJsonReader >> readEscape [
	"The character after a backslash."

	| index |
	(source skipIf: $u) ifTrue: [ ^ self readNumberedCharacter ].
	index := '"\/bfnrt' indexOf: source peek.
	index = 0 ifTrue: [ source signalExpected: 'one of the characters "\/bfnrtu' ].
	source skip: 1.
	^ Character value: (#( 34 92 47 8 12 10 13 9 ) at: index)
]

{ #category : 'private' }
LDJsonReader >> readFieldIn: aDictionary [

	| name |
	self skipSpaces.
	name := self readString.
	(aDictionary includesKey: name) ifTrue: [ source signal: 'The name "{1}" is there twice.' format: { name } ].
	self skipSpaces.
	(source skipIf: $:) ifFalse: [ source signalExpected: '":" after the name' ].
	aDictionary at: name put: self readValue
]

{ #category : 'strings' }
LDJsonReader >> readHexDigits [

	| code |
	code := 0.
	4 timesRepeat: [
			| next |
			next := source peek.
			(next isNotNil and: [ LDCharacters isHexDigit: next ]) ifFalse: [ source signalExpected: 'a hexadecimal digit' ].
			code := code * 16 + next asUppercase digitValue.
			source skip: 1 ].
	^ code
]

{ #category : 'private' }
LDJsonReader >> readItemsUntil: aCharacter with: aBlock [
	"The block reads one item. Commas separate the items, and the character closes them."

	depth := depth + 1.
	depth > self maxDepth ifTrue: [ source signal: 'Too many brackets are open here.' ].
	source skip: 1.
	self skipSpaces.
	(source skipIf: aCharacter) ifFalse: [
			[
				aBlock value.
				self skipSpaces.
				source skipIf: $, ] whileTrue.
			(source skipIf: aCharacter) ifFalse: [ source signalExpected: 'a comma or "' , aCharacter asString , '"' ] ].
	depth := depth - 1
]

{ #category : 'private' }
LDJsonReader >> readNumber [

	source skipIf: $-.
	(source skipIf: $0) ifFalse: [ self skipDigits ].
	(source skipIf: $.) ifTrue: [ self skipDigits ].
	((source skipIf: $e) or: [ source skipIf: $E ]) ifTrue: [
			(source skipIf: $+) ifFalse: [ source skipIf: $- ].
			self skipDigits ].
	^ LDLiteral lexical: source token datatype: LDXsd double
]

{ #category : 'strings' }
LDJsonReader >> readNumberedCharacter [
	"A character above 16rFFFF is written as two numbers, one from each of two ranges."

	| code low |
	code := self readHexDigits.
	(code between: 16rDC00 and: 16rDFFF) ifTrue: [ self signalNoCharacter ].
	(code between: 16rD800 and: 16rDBFF) ifFalse: [ ^ Character value: code ].
	((source skipIf: $\) and: [ source skipIf: $u ]) ifFalse: [ self signalNoCharacter ].
	low := self readHexDigits.
	(low between: 16rDC00 and: 16rDFFF) ifFalse: [ self signalNoCharacter ].
	^ Character value: 16r10000 + (code - 16rD800 * 16r400) + (low - 16rDC00)
]

{ #category : 'private' }
LDJsonReader >> readObject [

	| fields |
	fields := Dictionary new.
	self readItemsUntil: $} with: [ self readFieldIn: fields ].
	^ fields
]

{ #category : 'strings' }
LDJsonReader >> readString [

	(source skipIf: $") ifFalse: [ source signalExpected: 'a name between quotation marks' ].
	^ String streamContents: [ :stream | [ source skipIf: $" ] whileFalse: [ stream nextPut: self readCharacter ] ]
]

{ #category : 'private' }
LDJsonReader >> readValue [

	| next |
	self skipSpaces.
	next := source peek ifNil: [ source signalExpected: 'a value' ].
	next = ${ ifTrue: [ ^ self readObject ].
	next = $[ ifTrue: [ ^ self readArray ].
	next = $" ifTrue: [ ^ self readString ].
	(next = $- or: [ LDCharacters isAsciiDigit: next ]) ifTrue: [ ^ self readNumber ].
	^ self readWord
]

{ #category : 'private' }
LDJsonReader >> readWord [

	| word |
	word := source span: LDCharacters nameParts.
	word isEmpty ifTrue: [ source signalExpected: 'a value' ].
	word = 'true' ifTrue: [ ^ true ].
	word = 'false' ifTrue: [ ^ false ].
	word = 'null' ifTrue: [ ^ nil ].
	source signal: 'The word "{1}" is no value in JSON.' format: { word }
]

{ #category : 'initialization' }
LDJsonReader >> setSource: aSource [

	source := aSource.
	depth := 0
]

{ #category : 'strings' }
LDJsonReader >> signalNoCharacter [

	source signalHere: 'The number before this place is not the number of a character.'
]

{ #category : 'private' }
LDJsonReader >> skipDigits [

	(source span: LDCharacters digits) isEmpty ifTrue: [ source signalExpected: 'a digit' ]
]

{ #category : 'private' }
LDJsonReader >> skipSpaces [

	source skipAll: LDCharacters spaces.
	source beginToken
]
