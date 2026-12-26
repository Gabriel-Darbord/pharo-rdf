"
I have the functions of SPARQL 1.1. Each is a method that takes terms and answers a term, or nil for an error. #table gives the selector for each word and number of arguments.

A program can add functions of its own, which a query calls by their IRI: see LDQueryOptions.
"
Class {
	#name : 'LDFunctions',
	#superclass : 'Object',
	#instVars : [
		'execution',
		'regexes'
	],
	#classInstVars : [
		'table'
	],
	#category : 'RDF-SPARQL-Functions',
	#package : 'RDF-SPARQL',
	#tag : 'Functions'
}

{ #category : 'testing' }
LDFunctions class >> allows: aNumber argumentsFor: aWord [

	^ (self includes: aWord) and: [ ((self table at: aWord) includesKey: aNumber) or: [ self takesAnyNumber: aWord ] ]
]

{ #category : 'instance creation' }
LDFunctions class >> for: anExecution [

	^ self new setExecution: anExecution
]

{ #category : 'testing' }
LDFunctions class >> includes: aWord [

	^ self table includesKey: aWord
]

{ #category : 'accessing' }
LDFunctions class >> messages [

	^ #( #( 'BOUND' 1 nil ) #( 'IF' 3 nil ) #( 'COALESCE' -1 nil ) #( 'STR' 1 textOf: ) #( 'LANG' 1 languageOf: )
	     #( 'LANGMATCHES' 2 is:inLanguages: ) #( 'DATATYPE' 1 datatypeOf: ) #( 'IRI' 1 iriOf: ) #( 'URI' 1 iriOf: )
	     #( 'BNODE' 0 newNode ) #( 'BNODE' 1 nodeFor: ) #( 'STRDT' 2 literal:datatype: ) #( 'STRLANG' 2 literal:language: )
	     #( 'UUID' 0 newIri ) #( 'STRUUID' 0 newUuid ) #( 'SAMETERM' 2 is:sameTermAs: ) #( 'ISIRI' 1 isIri: ) #( 'ISURI' 1 isIri: )
	     #( 'ISBLANK' 1 isBlankNode: ) #( 'ISLITERAL' 1 isLiteral: ) #( 'ISNUMERIC' 1 isNumeric: ) #( 'RAND' 0 random )
	     #( 'ABS' 1 absolute: ) #( 'CEIL' 1 ceilingOf: ) #( 'FLOOR' 1 floorOf: ) #( 'ROUND' 1 roundedOf: ) #( 'CONCAT' -1 concatenate: )
	     #( 'STRLEN' 1 lengthOf: ) #( 'UCASE' 1 uppercaseOf: ) #( 'LCASE' 1 lowercaseOf: ) #( 'ENCODE_FOR_URI' 1 encodeForIri: )
	     #( 'CONTAINS' 2 is:containing: ) #( 'STRSTARTS' 2 is:beginningWith: ) #( 'STRENDS' 2 is:endingWith: )
	     #( 'STRBEFORE' 2 partOf:before: ) #( 'STRAFTER' 2 partOf:after: ) #( 'SUBSTR' 2 partOf:from: ) #( 'SUBSTR' 3 partOf:from:length: )
	     #( 'REGEX' 2 is:matching: ) #( 'REGEX' 3 is:matching:flags: ) #( 'REPLACE' 3 replaceIn:pattern:with: )
	     #( 'REPLACE' 4 replaceIn:pattern:with:flags: ) #( 'NOW' 0 now ) #( 'YEAR' 1 yearOf: ) #( 'MONTH' 1 monthOf: )
	     #( 'DAY' 1 dayOf: ) #( 'HOURS' 1 hoursOf: ) #( 'MINUTES' 1 minutesOf: ) #( 'SECONDS' 1 secondsOf: )
	     #( 'TIMEZONE' 1 timeZoneOf: ) #( 'TZ' 1 timeZoneTextOf: ) #( 'MD5' 1 md5Of: ) #( 'SHA1' 1 sha1Of: ) #( 'SHA256' 1 sha256Of: )
	     #( 'SHA384' 1 sha384Of: ) #( 'SHA512' 1 sha512Of: ) )
]

{ #category : 'accessing' }
LDFunctions class >> selectorFor: aWord with: aNumber [

	^ (self table at: aWord) at: aNumber ifAbsent: [ (self table at: aWord) at: -1 ]
]

{ #category : 'accessing' }
LDFunctions class >> table [
	"The word of each function, how many arguments it takes, and my message for it. The number -1 stands for any number of them: the message then takes an array. The words without a message have a class of their own among the expressions."

	^ table ifNil: [
			  table := Dictionary new.
			  self messages do: [ :each | (table at: each first ifAbsentPut: [ Dictionary new ]) at: each second put: each third ].
			  table ]
]

{ #category : 'testing' }
LDFunctions class >> takesAnyNumber: aWord [

	^ (self table at: aWord) includesKey: -1
]

{ #category : 'numbers' }
LDFunctions >> absolute: aTerm [

	aTerm isNumeric ifFalse: [ ^ nil ].
	^ aTerm type resultType literalFor: aTerm value abs
]

{ #category : 'accessing' }
LDFunctions >> blockFor: anIri with: aNumber [
	"The function with this IRI: a conversion to a datatype, or one that the program gave. It takes the terms, and answers a term or nil."

	(execution functionNamed: anIri) ifNotNil: [ :block |
		^ [ :terms | (block valueWithArguments: terms) ifNotNil: [ :result | result asRdfTerm ] ] ].
	(aNumber = 1 and: [ self convertedDatatypes includes: anIri ]) ifTrue: [ ^ [ :terms | self convert: terms first to: anIri ] ].
	LDError signal: ('No function has the IRI {1} and {2} arguments.' format: {
				 anIri asNTriples.
				 aNumber })
]

{ #category : 'numbers' }
LDFunctions >> ceilingOf: aTerm [

	^ self numberFrom: aTerm with: [ :number | number ceiling ]
]

{ #category : 'strings' }
LDFunctions >> concatenate: terms [
	"The result has a language when all the texts have the same one."

	| text |
	(terms allSatisfy: [ :each | each isText ]) ifFalse: [ ^ nil ].
	text := String streamContents: [ :stream | terms do: [ :each | stream nextPutAll: each lexical ] ].
	^ (terms isNotEmpty and: [ terms allSatisfy: [ :each | each hasSameLanguageAs: terms first ] ])
		  ifTrue: [ self stringLike: terms first with: text ]
		  ifFalse: [ LDLiteral string: text ]
]

{ #category : 'conversions' }
LDFunctions >> convert: aTerm to: anIri [
	"The table is in part 17.5 of SPARQL 1.1 Query. A text is read as a literal of the new datatype. The result has the usual text of its value, as true for 1."

	anIri = LDXsd string ifTrue: [ ^ self convertToString: aTerm ].
	aTerm isLiteralTerm ifFalse: [ ^ nil ].
	(self isPlain: aTerm) ifTrue: [ ^ self read: aTerm lexical as: anIri ].
	aTerm datatype = anIri ifTrue: [ ^ self read: aTerm lexical as: anIri ].
	aTerm value ifNil: [ ^ nil ].
	aTerm isNumeric ifTrue: [ ^ self convertNumber: aTerm value to: anIri ].
	^ aTerm datatype = LDXsd boolean
		  ifTrue: [ self convertBoolean: aTerm value to: anIri ]
		  ifFalse: [ nil ]
]

{ #category : 'conversions' }
LDFunctions >> convertBoolean: aBoolean to: anIri [

	^ anIri = LDXsd dateTime
		  ifTrue: [ nil ]
		  ifFalse: [ (LDDatatype at: anIri) literalFor: aBoolean asBit ]
]

{ #category : 'conversions' }
LDFunctions >> convertNumber: aNumber to: anIri [

	anIri = LDXsd dateTime ifTrue: [ ^ nil ].
	anIri = LDXsd boolean ifTrue: [ ^ (aNumber = 0 or: [ aNumber isNaN ]) not asRdfTerm ].
	(aNumber isFloat and: [ (aNumber isNaN or: [ aNumber isInfinite ]) and: [ anIri = LDXsd integer or: [ anIri = LDXsd decimal ] ] ])
		ifTrue: [ ^ nil ].
	^ (LDDatatype at: anIri) literalFor: aNumber
]

{ #category : 'conversions' }
LDFunctions >> convertToString: aTerm [
	"XPath writes a double between a millionth and a million, and zero, without an exponent."

	| value text |
	(aTerm isLiteralTerm and: [ aTerm isText not ]) ifFalse: [ ^ self textOf: aTerm ].
	value := aTerm value ifNil: [ ^ nil ].
	text := aTerm type lexicalOf: value.
	value isFloat ifFalse: [ ^ text asRdfTerm ].
	value = 0 ifTrue: [ ^ (text copyUpTo: $.) asRdfTerm ].
	(value abs >= 1.0e-6 and: [ value abs < 1.0e6 ]) ifFalse: [ ^ text asRdfTerm ].
	^ ((LDDatatype at: LDXsd decimal) lexicalOf: (LDNumberText from: text) asExactNumber) asRdfTerm
]

{ #category : 'conversions' }
LDFunctions >> convertedDatatypes [

	^ {
		  LDXsd string.
		  LDXsd boolean.
		  LDXsd integer.
		  LDXsd decimal.
		  LDXsd double.
		  LDXsd float.
		  LDXsd dateTime }
]

{ #category : 'terms' }
LDFunctions >> datatypeOf: aTerm [

	^ aTerm isLiteralTerm
		  ifTrue: [ aTerm datatype ]
		  ifFalse: [ nil ]
]

{ #category : 'dates' }
LDFunctions >> dayOf: aTerm [

	^ self part: $D of: aTerm with: [ :moment | moment day asRdfTerm ]
]

{ #category : 'strings' }
LDFunctions >> encodeForIri: aTerm [
	"Every byte in UTF-8 that is not a letter, a digit or one of -_.~ becomes a % and two digits."

	aTerm isText ifFalse: [ ^ nil ].
	^ (String streamContents: [ :stream |
			   aTerm lexical utf8Encoded do: [ :byte |
					   | character |
					   character := Character value: byte.
					   ((LDCharacters isAsciiAlphanumeric: character) or: [ '-_.~' includes: character ])
						   ifTrue: [ stream nextPut: character ]
						   ifFalse: [
								   stream nextPut: $%.
								   byte
									   printOn: stream
									   base: 16
									   length: 2
									   padded: true ] ] ]) asRdfTerm
]

{ #category : 'numbers' }
LDFunctions >> floorOf: aTerm [

	^ self numberFrom: aTerm with: [ :number | number floor ]
]

{ #category : 'hashes' }
LDFunctions >> hashOf: aTerm with: aBlock [
	"The bytes of the text in UTF-8 go to the block. The result is written with small letters."

	^ (self isPlain: aTerm)
		  ifTrue: [ (aBlock value: aTerm lexical utf8Encoded) hex asLowercase asRdfTerm ]
		  ifFalse: [ nil ]
]

{ #category : 'dates' }
LDFunctions >> hoursOf: aTerm [

	^ self part: $h of: aTerm with: [ :moment | moment hour asRdfTerm ]
]

{ #category : 'terms' }
LDFunctions >> iriOf: aTerm [

	aTerm isIri ifTrue: [ ^ aTerm ].
	^ (self isPlain: aTerm)
		  ifTrue: [ execution resolve: aTerm lexical ]
		  ifFalse: [ nil ]
]

{ #category : 'strings' }
LDFunctions >> is: aTerm beginningWith: aPart [

	^ (self is: aTerm comparableWith: aPart)
		  ifTrue: [ (aTerm lexical beginsWith: aPart lexical) asRdfTerm ]
		  ifFalse: [ nil ]
]

{ #category : 'private' }
LDFunctions >> is: aTerm comparableWith: otherTerm [
	"SPARQL compares two texts when the second has no language, or the same one as the first."

	^ aTerm isText and: [ otherTerm isText and: [ otherTerm language isNil or: [ aTerm hasSameLanguageAs: otherTerm ] ] ]
]

{ #category : 'strings' }
LDFunctions >> is: aTerm containing: aPart [

	^ (self is: aTerm comparableWith: aPart)
		  ifTrue: [ (aPart lexical isEmpty or: [ aTerm lexical includesSubstring: aPart lexical ]) asRdfTerm ]
		  ifFalse: [ nil ]
]

{ #category : 'strings' }
LDFunctions >> is: aTerm endingWith: aPart [

	^ (self is: aTerm comparableWith: aPart)
		  ifTrue: [ (aPart lexical isEmpty or: [ aTerm lexical endsWith: aPart lexical ]) asRdfTerm ]
		  ifFalse: [ nil ]
]

{ #category : 'terms' }
LDFunctions >> is: aTerm inLanguages: aRange [
	"The range * is for any language, and en is also for en-GB."

	| language range |
	((self isPlain: aTerm) and: [ self isPlain: aRange ]) ifFalse: [ ^ nil ].
	language := aTerm lexical asLowercase.
	range := aRange lexical asLowercase.
	range = '*' ifTrue: [ ^ language isNotEmpty asRdfTerm ].
	^ (language = range or: [ language beginsWith: range , '-' ]) asRdfTerm
]

{ #category : 'patterns' }
LDFunctions >> is: aTerm matching: aPattern [

	^ self is: aTerm matching: aPattern flags: '' asRdfTerm
]

{ #category : 'patterns' }
LDFunctions >> is: aTerm matching: aPattern flags: flags [

	aTerm isText ifFalse: [ ^ nil ].
	^ (self regexFor: aPattern flags: flags) ifNotNil: [ :regex | (regex matches: aTerm lexical) asRdfTerm ]
]

{ #category : 'testing' }
LDFunctions >> is: aTerm sameTermAs: otherTerm [

	^ (aTerm = otherTerm) asRdfTerm
]

{ #category : 'testing' }
LDFunctions >> isBlankNode: aTerm [

	^ aTerm isBlankNode asRdfTerm
]

{ #category : 'testing' }
LDFunctions >> isIri: aTerm [

	^ aTerm isIri asRdfTerm
]

{ #category : 'testing' }
LDFunctions >> isLiteral: aTerm [

	^ aTerm isLiteralTerm asRdfTerm
]

{ #category : 'testing' }
LDFunctions >> isNumeric: aTerm [

	^ aTerm isNumeric asRdfTerm
]

{ #category : 'private' }
LDFunctions >> isPlain: aTerm [
	"Whether it is a text without a language."

	^ aTerm isText and: [ aTerm language isNil ]
]

{ #category : 'terms' }
LDFunctions >> languageOf: aTerm [

	^ aTerm isLiteralTerm
		  ifTrue: [ (aTerm language ifNil: [ '' ]) asRdfTerm ]
		  ifFalse: [ nil ]
]

{ #category : 'strings' }
LDFunctions >> lengthOf: aTerm [

	^ aTerm isText
		  ifTrue: [ aTerm lexical size asRdfTerm ]
		  ifFalse: [ nil ]
]

{ #category : 'terms' }
LDFunctions >> literal: aTerm datatype: anIri [

	^ ((self isPlain: aTerm) and: [ anIri isIri and: [ anIri ~= LDRdf langString ] ])
		  ifTrue: [ LDLiteral lexical: aTerm lexical datatype: anIri ]
		  ifFalse: [ nil ]
]

{ #category : 'terms' }
LDFunctions >> literal: aTerm language: aTag [

	^ ((self isPlain: aTerm) and: [ (self isPlain: aTag) and: [ LDLiteral isLanguageTag: aTag lexical ] ])
		  ifTrue: [ LDLiteral string: aTerm lexical language: aTag lexical ]
		  ifFalse: [ nil ]
]

{ #category : 'strings' }
LDFunctions >> lowercaseOf: aTerm [

	^ aTerm isText
		  ifTrue: [ self stringLike: aTerm with: aTerm lexical asLowercase ]
		  ifFalse: [ nil ]
]

{ #category : 'hashes' }
LDFunctions >> md5Of: aTerm [

	^ self hashOf: aTerm with: [ :bytes | MD5 hashMessage: bytes ]
]

{ #category : 'dates' }
LDFunctions >> minutesOf: aTerm [

	^ self part: $m of: aTerm with: [ :moment | moment minute asRdfTerm ]
]

{ #category : 'dates' }
LDFunctions >> monthOf: aTerm [

	^ self part: $M of: aTerm with: [ :moment | moment month asRdfTerm ]
]

{ #category : 'terms' }
LDFunctions >> newIri [

	^ LDIri unchecked: 'urn:uuid:' , UUID new asString asLowercase
]

{ #category : 'terms' }
LDFunctions >> newNode [

	^ LDBlankNode new
]

{ #category : 'terms' }
LDFunctions >> newUuid [

	^ UUID new asString asLowercase asRdfTerm
]

{ #category : 'terms' }
LDFunctions >> nodeFor: aTerm [

	^ (self isPlain: aTerm)
		  ifTrue: [ execution nodeFor: aTerm lexical ]
		  ifFalse: [ nil ]
]

{ #category : 'dates' }
LDFunctions >> now [
	"The same moment in the whole query."

	^ execution moment
]

{ #category : 'numbers' }
LDFunctions >> numberFrom: aTerm with: aBlock [
	"The result in the datatype of the number. NaN and the infinities are their own result."

	| number result |
	aTerm isNumeric ifFalse: [ ^ nil ].
	number := aTerm value.
	result := (number isFloat and: [ number isNaN or: [ number isInfinite ] ])
		          ifTrue: [ number ]
		          ifFalse: [ aBlock value: number ].
	(number isFloat and: [ result = 0 and: [ number < 0 ] ]) ifTrue: [ result := Float negativeZero ].
	^ aTerm type resultType literalFor: result
]

{ #category : 'dates' }
LDFunctions >> part: aLetter of: aTerm with: aBlock [
	"A part of a date or a time, when its datatype has the part."

	(aTerm isLiteralTerm and: [ aTerm type hasPart: aLetter ]) ifFalse: [ ^ nil ].
	^ aTerm value ifNotNil: aBlock
]

{ #category : 'strings' }
LDFunctions >> partOf: aTerm after: aPart [

	| index |
	(self is: aTerm comparableWith: aPart) ifFalse: [ ^ nil ].
	index := self placeOf: aPart in: aTerm.
	index = 0 ifTrue: [ ^ '' asRdfTerm ].
	^ self stringLike: aTerm with: (aTerm lexical allButFirst: index + aPart lexical size - 1)
]

{ #category : 'strings' }
LDFunctions >> partOf: aTerm before: aPart [
	"When the part is not there, the result is an empty text without a language."

	| index |
	(self is: aTerm comparableWith: aPart) ifFalse: [ ^ nil ].
	index := self placeOf: aPart in: aTerm.
	index = 0 ifTrue: [ ^ '' asRdfTerm ].
	^ self stringLike: aTerm with: (aTerm lexical first: index - 1)
]

{ #category : 'strings' }
LDFunctions >> partOf: aTerm from: aNumber [

	^ self partOf: aTerm where: (self placeFrom: aNumber) to: Float infinity
]

{ #category : 'strings' }
LDFunctions >> partOf: aTerm from: aNumber length: otherNumber [

	| start |
	start := self placeFrom: aNumber.
	^ self partOf: aTerm where: start to: ((self placeFrom: otherNumber) ifNotNil: [ :length | start ifNotNil: [ start + length ] ])
]

{ #category : 'strings' }
LDFunctions >> partOf: aTerm where: start to: end [
	"The characters whose place is at the start or later, and before the end. The first place is 1."

	| text first last |
	(aTerm isText and: [ start isNotNil and: [ end isNotNil ] ]) ifFalse: [ ^ nil ].
	text := aTerm lexical.
	(start < end and: [ start <= text size and: [ end > 1 ] ]) ifFalse: [ ^ self stringLike: aTerm with: '' ].
	first := start < 1
		         ifTrue: [ 1 ]
		         ifFalse: [ start asInteger ].
	last := end > text size
		        ifTrue: [ text size ]
		        ifFalse: [ end asInteger - 1 ].
	^ self stringLike: aTerm with: (text copyFrom: first to: last)
]

{ #category : 'strings' }
LDFunctions >> placeFrom: aTerm [
	"A rounded number, or nil when it is no number. NaN is before no character, so it stays."

	aTerm isNumeric ifFalse: [ ^ nil ].
	^ (self roundedOf: aTerm) value
]

{ #category : 'strings' }
LDFunctions >> placeOf: aPart in: aTerm [

	^ aPart lexical isEmpty
		  ifTrue: [ 1 ]
		  ifFalse: [ aTerm lexical indexOfSubCollection: aPart lexical ]
]

{ #category : 'numbers' }
LDFunctions >> random [

	^ execution random next asRdfTerm
]

{ #category : 'conversions' }
LDFunctions >> read: aString as: anIri [

	| literal |
	literal := LDLiteral lexical: (aString trimBoth: [ :each | #( 9 10 13 32 ) includes: each asInteger ]) datatype: anIri.
	^ literal value ifNotNil: [ :value | literal type literalFor: value ]
]

{ #category : 'patterns' }
LDFunctions >> regexFor: aPattern flags: flags [
	"The same pattern is used for many solutions, so I keep it. Nil when it is wrong."

	((self isPlain: aPattern) and: [ self isPlain: flags ]) ifFalse: [ ^ nil ].
	^ regexes at: aPattern lexical -> flags lexical ifAbsentPut: [
			  [ LDRegex pattern: aPattern lexical flags: flags lexical ]
				  on: LDError
				  do: [ nil ] ]
]

{ #category : 'patterns' }
LDFunctions >> replaceIn: aTerm pattern: aPattern with: aReplacement [

	^ self
		  replaceIn: aTerm
		  pattern: aPattern
		  with: aReplacement
		  flags: '' asRdfTerm
]

{ #category : 'patterns' }
LDFunctions >> replaceIn: aTerm pattern: aPattern with: aReplacement flags: flags [

	(aTerm isText and: [ self isPlain: aReplacement ]) ifFalse: [ ^ nil ].
	^ (self regexFor: aPattern flags: flags) ifNotNil: [ :regex |
			  [ self stringLike: aTerm with: (regex replace: aTerm lexical with: aReplacement lexical) ]
				  on: LDError
				  do: [ nil ] ]
]

{ #category : 'numbers' }
LDFunctions >> roundedOf: aTerm [
	"Halves go up, also below zero."

	^ self numberFrom: aTerm with: [ :number |
			  | exact |
			  exact := number isFloat
				           ifTrue: [ number asTrueFraction ]
				           ifFalse: [ number ].
			  (exact + (1 / 2)) floor ]
]

{ #category : 'dates' }
LDFunctions >> secondsOf: aTerm [

	^ self part: $s of: aTerm with: [ :moment | (LDDatatype at: LDXsd decimal) literalFor: moment second ]
]

{ #category : 'initialization' }
LDFunctions >> setExecution: anExecution [

	execution := anExecution.
	regexes := Dictionary new
]

{ #category : 'hashes' }
LDFunctions >> sha1Of: aTerm [

	^ self hashOf: aTerm with: [ :bytes | SHA1 hashMessage: bytes ]
]

{ #category : 'hashes' }
LDFunctions >> sha256Of: aTerm [

	^ self hashOf: aTerm with: [ :bytes | SHA256 hashMessage: bytes ]
]

{ #category : 'hashes' }
LDFunctions >> sha384Of: aTerm [

	^ self hashOf: aTerm with: [ :bytes | LDSha512 hash384: bytes ]
]

{ #category : 'hashes' }
LDFunctions >> sha512Of: aTerm [

	^ self hashOf: aTerm with: [ :bytes | LDSha512 hash512: bytes ]
]

{ #category : 'private' }
LDFunctions >> stringLike: aLiteral with: aString [
	"A part of a text keeps the language of the text."

	^ aLiteral language ifNil: [ LDLiteral string: aString ] ifNotNil: [ :language | LDLiteral string: aString language: language ]
]

{ #category : 'terms' }
LDFunctions >> textOf: aTerm [

	aTerm isBlankNode ifTrue: [ ^ nil ].
	^ (aTerm isIri
		   ifTrue: [ aTerm value ]
		   ifFalse: [ aTerm lexical ]) asRdfTerm
]

{ #category : 'dates' }
LDFunctions >> timeZoneOf: aTerm [
	"An error when the moment has no time zone."

	^ self part: $Y of: aTerm with: [ :moment |
		  moment offset ifNotNil: [ :offset |
			  (LDDatatype named: #dayTimeDuration) literalFor: (LDDuration months: 0 seconds: offset * 60) ] ]
]

{ #category : 'dates' }
LDFunctions >> timeZoneTextOf: aTerm [
	"As it is written in the literal. It is empty when there is none."

	^ self part: $Y of: aTerm with: [ :moment |
			  (moment offset ifNil: [ '' ] ifNotNil: [
					   aTerm lexical last = $Z
						   ifTrue: [ 'Z' ]
						   ifFalse: [ aTerm lexical last: 6 ] ]) asRdfTerm ]
]

{ #category : 'strings' }
LDFunctions >> uppercaseOf: aTerm [

	^ aTerm isText
		  ifTrue: [ self stringLike: aTerm with: aTerm lexical asUppercase ]
		  ifFalse: [ nil ]
]

{ #category : 'dates' }
LDFunctions >> yearOf: aTerm [

	^ self part: $Y of: aTerm with: [ :moment | moment year asRdfTerm ]
]
