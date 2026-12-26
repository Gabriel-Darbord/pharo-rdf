"
I read the terms, which look the same in N-Triples, N-Quads, Turtle, TriG and SPARQL. My subclasses add the rest of each language.

The same IRI is often written many times. I keep those I have seen, so that a graph has one object for each. The number kept has a limit, for the memory.
"
Class {
	#name : 'LDTermReader',
	#superclass : 'LDReader',
	#instVars : [
		'iris',
		'names',
		'depth'
	],
	#category : 'RDF-Formats-Reading',
	#package : 'RDF-Formats',
	#tag : 'Reading'
}

{ #category : 'accessing' }
LDTermReader >> base: anIriOrNil [

	super base: anIriOrNil.
	iris := Dictionary new
]

{ #category : 'terms' }
LDTermReader >> canBeginLabel: aCharacter [

	^ self canBeginLocalName: aCharacter
]

{ #category : 'names' }
LDTermReader >> canBeginLocalName: aCharacter [

	^ aCharacter = $_ or: [ (LDCharacters isAsciiDigit: aCharacter) or: [ LDCharacters isNameStart: aCharacter ] ]
]

{ #category : 'names' }
LDTermReader >> characterAfterPoints [

	| offset |
	offset := 1.
	[ (source peekAt: offset) = $. ] whileTrue: [ offset := offset + 1 ].
	^ source peekAt: offset
]

{ #category : 'initialization' }
LDTermReader >> initialize [

	super initialize.
	iris := Dictionary new.
	names := Dictionary new.
	depth := 0
]

{ #category : 'numbers' }
LDTermReader >> isExponentAt: anOffset [
	"The letter e, perhaps a sign, and a digit."

	| next |
	next := source peekAt: anOffset.
	(next = $e or: [ next = $E ]) ifFalse: [ ^ false ].
	next := source peekAt: anOffset + 1.
	(next = $- or: [ next = $+ ]) ifTrue: [ next := source peekAt: anOffset + 2 ].
	^ next isNotNil and: [ LDCharacters isAsciiDigit: next ]
]

{ #category : 'numbers' }
LDTermReader >> isFractionNext [
	"The source is at a point. In 1.e5 there is no digit after it, but an exponent."

	| next |
	next := source peekAt: 1.
	^ next isNotNil and: [ (LDCharacters isAsciiDigit: next) or: [ self isExponentAt: 1 ] ]
]

{ #category : 'names' }
LDTermReader >> isLocalNameAfterPoints [

	^ self characterAfterPoints ifNil: [ false ] ifNotNil: [ :next | (LDCharacters isNamePart: next) or: [ ':%\' includes: next ] ]
]

{ #category : 'names' }
LDTermReader >> isNameAfterPoints [

	^ self characterAfterPoints ifNil: [ false ] ifNotNil: [ :next | LDCharacters isNamePart: next ]
]

{ #category : 'names' }
LDTermReader >> keep: aName in: aDictionary for: aPrefix [

	^ aDictionary at: aName ifAbsent: [
			  aDictionary size >= self maxKept ifTrue: [ aDictionary removeAll ].
			  aDictionary at: aName put: (LDIri unchecked:
					   (prefixes at: aPrefix ifAbsent: [ source signal: 'The prefix "{1}:" is not declared.' format: { aPrefix } ]) , aName) ]
]

{ #category : 'accessing' }
LDTermReader >> maxDepth [
	"How many brackets can be open at once. Each takes some memory, and a damaged text could open them without end."

	^ 10000
]

{ #category : 'accessing' }
LDTermReader >> maxKept [
	"How many different IRIs are kept to be used again."

	^ 100000
]

{ #category : 'reading' }
LDTermReader >> need: aCharacter [
	"Go over this character, after spaces. It must be there."

	source skipSpaces.
	(source skipIf: aCharacter) ifFalse: [ source signalExpected: (source describe: aCharacter) ]
]

{ #category : 'reading' }
LDTermReader >> nest: aBlock [
	"Run the block, one bracket deeper."

	| result |
	depth := depth + 1.
	depth > self maxDepth ifTrue: [ source signal: 'Too many brackets are open here.' ].
	result := aBlock value.
	depth := depth - 1.
	^ result
]

{ #category : 'names' }
LDTermReader >> readBase [

	source skipSpaces.
	self base: self readIriReference
]

{ #category : 'terms' }
LDTermReader >> readBlankNode [
	"A blank node with a label. The source is at the underscore."

	source beginToken.
	source next.
	(source skipIf: $:) ifFalse: [ source signalExpected: '":"' ].
	(source peek isNotNil and: [ self canBeginLabel: source peek ]) ifFalse: [ source signalExpected: 'the label of a blank node' ].
	^ self nodeLabeled: self readLabel
]

{ #category : 'terms' }
LDTermReader >> readDatatype [

	^ self readIriReference
]

{ #category : 'names' }
LDTermReader >> readDottedName [
	"Letters, digits, and points that are not at the end."

	| name |
	name := source span: LDCharacters nameParts.
	(source peek = $. and: [ self isNameAfterPoints ]) ifFalse: [ ^ name ].
	^ String streamContents: [ :stream |
			  stream nextPutAll: name.
			  [ source peek = $. and: [ self isNameAfterPoints ] ] whileTrue: [
					  [ source skipIf: $. ] whileTrue: [ stream nextPut: $. ].
					  stream nextPutAll: (source span: LDCharacters nameParts) ] ]
]

{ #category : 'strings' }
LDTermReader >> readHexDigits: aCount [

	| code |
	code := 0.
	aCount timesRepeat: [
			| next |
			next := source peek.
			(next isNotNil and: [ LDCharacters isHexDigit: next ]) ifFalse: [ source signalExpected: 'a hexadecimal digit' ].
			code := code * 16 + next asUppercase digitValue.
			source skip: 1 ].
	(code > 16r10FFFF or: [ code between: 16rD800 and: 16rDFFF ]) ifTrue: [
		source signalHere: 'The number before this place is not the number of a character.' ].
	^ Character value: code
]

{ #category : 'iris' }
LDTermReader >> readIriReference [
	"An IRI between angle brackets."

	| text |
	source beginToken.
	(source skipIf: $<) ifFalse: [ source signalExpected: 'an IRI' ].
	text := source span: LDCharacters iriParts.
	(source skipIf: $>) ifFalse: [ text := self readRestOfIriAfter: text ].
	^ iris at: text ifAbsent: [
			  iris size >= self maxKept ifTrue: [ iris := Dictionary new ].
			  iris at: text put: (self resolve: text) ]
]

{ #category : 'terms' }
LDTermReader >> readLabel [

	^ self readDottedName
]

{ #category : 'strings' }
LDTermReader >> readLanguageTag [
	"The source is after the @."

	| letters |
	^ String streamContents: [ :stream |
			  letters := self readWhile: [ :each | LDCharacters isAsciiLetter: each ].
			  letters ifEmpty: [ source signalExpected: 'a language' ].
			  stream nextPutAll: letters.
			  [ source skipIf: $- ] whileTrue: [
					  letters := self readWhile: [ :each | LDCharacters isAsciiAlphanumeric: each ].
					  letters ifEmpty: [ source signalExpected: 'a letter or a digit' ].
					  stream
						  nextPut: $-;
						  nextPutAll: letters ] ]
]

{ #category : 'terms' }
LDTermReader >> readLiteral [
	"A string, with its language or its datatype. There can be spaces between them."

	| text |
	text := self readString.
	self skipBetweenTokens.
	(source skipIf: $@) ifTrue: [ ^ LDLiteral string: text language: self readLanguageTag ].
	(source peek = $^ and: [ (source peekAt: 1) = $^ ]) ifTrue: [
			source skip: 2.
			self skipBetweenTokens.
			^ LDLiteral lexical: text datatype: self readDatatype ].
	^ LDLiteral string: text
]

{ #category : 'names' }
LDTermReader >> readLocalName [
	"What comes after the colon."

	| next name |
	next := source peek ifNil: [ ^ '' ].
	((LDCharacters isNamePart: next) and: [ (self canBeginLocalName: next) not ]) ifTrue: [ ^ '' ].
	name := source span: LDCharacters nameParts.
	next := source peek.
	(next isNil or: [ ('.:%\' includes: next) not ]) ifTrue: [ ^ name ].
	^ String streamContents: [ :stream |
			  stream nextPutAll: name.
			  self readRestOfLocalNameOn: stream ]
]

{ #category : 'strings' }
LDTermReader >> readLongString: aQuote [

	^ String streamContents: [ :stream |
			  | count |
			  count := 0.
			  [ count = 3 ] whileFalse: [
					  (source skipIf: aQuote)
						  ifTrue: [ count := count + 1 ]
						  ifFalse: [
								  source atEnd ifTrue: [ source signal: 'This string has no end.' ].
								  count timesRepeat: [ stream nextPut: aQuote ].
								  count := 0.
								  self readStringPartOn: stream ] ] ]
]

{ #category : 'names' }
LDTermReader >> readNameAfter: aPrefix [
	"The source is at the colon."

	| known |
	source next.
	known := names at: aPrefix ifAbsentPut: [ Dictionary new ].
	^ self keep: self readLocalName in: known for: aPrefix
]

{ #category : 'names' }
LDTermReader >> readNameEscapeOn: aStream [

	source next.
	(source peek isNotNil and: [ '_~.-!$&''()*+,;=/?#@%' includes: source peek ]) ifFalse: [
		source signalExpected: 'a character that a name can escape' ].
	aStream nextPut: source next
]

{ #category : 'numbers' }
LDTermReader >> readNumber [
	"An integer, a decimal or a double, with the text as it is written. A point belongs to the number only when a digit or an exponent comes after it."

	| type |
	source beginToken.
	(source skipIf: $-) ifFalse: [ source skipIf: $+ ].
	type := LDXsd integer.
	source skipAll: LDCharacters digits.
	(source peek = $. and: [ self isFractionNext ]) ifTrue: [
			source next.
			source skipAll: LDCharacters digits.
			type := LDXsd decimal ].
	(self isExponentAt: 0) ifTrue: [
			source skip: 2.
			source skipAll: LDCharacters digits.
			type := LDXsd double ].
	(source token anySatisfy: [ :each | LDCharacters isAsciiDigit: each ]) ifFalse: [ source signalExpected: 'a digit' ].
	^ LDLiteral lexical: source token datatype: type
]

{ #category : 'names' }
LDTermReader >> readPartOfLocalNameOn: aStream [
	"A character that is no letter and no digit. Answer false when the name ends before it. A name cannot begin with a point."

	| next |
	next := source peek.
	next = $: ifTrue: [
			aStream nextPut: source next.
			^ true ].
	next = $. ifTrue: [
			(aStream position > 0 and: [ self isLocalNameAfterPoints ]) ifFalse: [ ^ false ].
			aStream nextPut: source next.
			^ true ].
	next = $% ifTrue: [
			self readPercentOn: aStream.
			^ true ].
	next = $\ ifTrue: [
			self readNameEscapeOn: aStream.
			^ true ].
	^ false
]

{ #category : 'names' }
LDTermReader >> readPercentOn: aStream [
	"It stays as it is written: it is a part of the IRI."

	aStream nextPut: source next.
	2 timesRepeat: [
			| next |
			next := source peek.
			(next isNotNil and: [ LDCharacters isHexDigit: next ]) ifFalse: [ source signalExpected: 'a hexadecimal digit after "%"' ].
			aStream nextPut: source next ]
]

{ #category : 'names' }
LDTermReader >> readPrefix [

	| prefix |
	source skipSpaces.
	prefix := self readWord.
	(source skipIf: $:) ifFalse: [ source signalExpected: '":" after the prefix' ].
	source skipSpaces.
	names removeKey: prefix ifAbsent: [ ].
	prefixes at: prefix put: self readIriReference value
]

{ #category : 'iris' }
LDTermReader >> readRestOfIriAfter: aString [
	"The IRI has an escape, or a character that it cannot have."

	^ String streamContents: [ :stream |
			  stream nextPutAll: aString.
			  [ source skipIf: $> ] whileFalse: [
					  source peek = $\
						  ifTrue: [
								  | character |
								  source next.
								  character := self readUnicodeEscape.
								  (LDCharacters is: character asInteger in: LDCharacters iriParts) ifFalse: [
									  source signal: 'This IRI has a character that no IRI can have.' ].
								  stream nextPut: character ]
						  ifFalse: [ source signalExpected: 'the end of the IRI, ">",' ].
					  stream nextPutAll: (source span: LDCharacters iriParts) ] ]
]

{ #category : 'names' }
LDTermReader >> readRestOfLocalNameOn: aStream [

	[ self readPartOfLocalNameOn: aStream ] whileTrue: [ aStream nextPutAll: (source span: LDCharacters nameParts) ]
]

{ #category : 'strings' }
LDTermReader >> readShortString: aQuote [

	| text |
	text := source span: LDCharacters plainText.
	(source skipIf: aQuote) ifTrue: [ ^ text ].
	^ String streamContents: [ :stream |
			  stream nextPutAll: text.
			  [ source skipIf: aQuote ] whileFalse: [
					  (source atEnd or: [ source isAtLineEnd ]) ifTrue: [
						  source signalExpected: 'the end of the string, ' , (source describe: aQuote) , ',' ].
					  self readStringPartOn: stream ] ]
]

{ #category : 'strings' }
LDTermReader >> readString [
	"The text between quotation marks, one or three. The source is at the first one."

	| quote |
	source beginToken.
	quote := source next.
	(source skipIf: quote) ifFalse: [ ^ self readShortString: quote ].
	(source skipIf: quote) ifFalse: [ ^ '' ].
	^ self readLongString: quote
]

{ #category : 'strings' }
LDTermReader >> readStringEscape [

	| index next |
	next := source peek ifNil: [ source signalExpected: 'the rest of the string' ].
	index := 'tbnrf"''\' indexOf: next.
	index = 0 ifTrue: [
			(next = $u or: [ next = $U ]) ifFalse: [ source signalExpected: 'one of tbnrfuU"''\ after the backslash' ].
			^ self readUnicodeEscape ].
	source skip: 1.
	^ Character value: (#( 9 8 10 13 12 34 39 92 ) at: index)
]

{ #category : 'strings' }
LDTermReader >> readStringPartOn: aStream [
	"An escape, or a character that needs care, and the plain text after it."

	| next |
	next := source next.
	aStream nextPut: (next = $\
			 ifTrue: [ self readStringEscape ]
			 ifFalse: [ next ]).
	aStream nextPutAll: (source span: LDCharacters plainText)
]

{ #category : 'strings' }
LDTermReader >> readUnicodeEscape [
	"The character after a backslash: u and four digits, or U and eight."

	(source skipIf: $u) ifTrue: [ ^ self readHexDigits: 4 ].
	(source skipIf: $U) ifTrue: [ ^ self readHexDigits: 8 ].
	source signalExpected: 'u or U after the backslash'
]

{ #category : 'reading' }
LDTermReader >> readWhile: aBlock [

	^ String streamContents: [ :stream |
			  | next |
			  [
				  next := source peek.
				  next isNotNil and: [ aBlock value: next ] ] whileTrue: [
					  stream nextPut: next.
					  source skip: 1 ] ]
]

{ #category : 'names' }
LDTermReader >> readWord [
	"A keyword, or the prefix of a name. It is empty when no letter comes."

	| next |
	source beginToken.
	next := source peek.
	^ (next isNotNil and: [ LDCharacters isNameStart: next ])
		  ifTrue: [ self readDottedName ]
		  ifFalse: [ '' ]
]

{ #category : 'terms' }
LDTermReader >> skipBetweenTokens [
	"Go over what can stand between two parts of a literal."

	source skipSpaces
]
