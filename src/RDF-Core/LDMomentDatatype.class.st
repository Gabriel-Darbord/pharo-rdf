"
I am a datatype of dates and times: xsd:dateTime, xsd:date, xsd:time, xsd:gYear and the like. My values are LDMoments.

My layout says how the text is made. Y, M, D, h, m and s stand for a part of the date, and any other character for itself. The layout of xsd:date is Y-M-D. A time zone can follow.
"
Class {
	#name : 'LDMomentDatatype',
	#superclass : 'LDDatatype',
	#instVars : [
		'layout'
	],
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'initialization' }
LDMomentDatatype class >> addKnownTo: aDictionary [

	#( dateTime 'Y-M-DTh:m:s' dateTimeStamp 'Y-M-DTh:m:s' date 'Y-M-D' time 'h:m:s' gYear 'Y' gYearMonth 'Y-M' gMonth '--M' gMonthDay
	   '--M-D' gDay '---D' ) pairsDo: [ :type :layout | self add: (self new setLayout: layout) named: type to: aDictionary ]
]

{ #category : 'comparing' }
LDMomentDatatype >> compare: aLiteral with: otherLiteral [

	^ (aLiteral value secondsSinceEpoch - otherLiteral value secondsSinceEpoch) sign
]

{ #category : 'reading' }
LDMomentDatatype >> digitsFrom: aStream [

	^ String streamContents: [ :stream |
		  [ aStream atEnd not and: [ LDCharacters isAsciiDigit: aStream peek ] ] whileTrue: [ stream nextPut: aStream next ] ]
]

{ #category : 'testing' }
LDMomentDatatype >> hasPart: aLetter [

	^ layout includes: aLetter
]

{ #category : 'comparing' }
LDMomentDatatype >> is: aLiteral equalTo: otherLiteral [

	^ aLiteral value isEqualTo: otherLiteral value
]

{ #category : 'comparing' }
LDMomentDatatype >> is: aLiteral lessThan: otherLiteral [

	^ aLiteral value isBefore: otherLiteral value
]

{ #category : 'values' }
LDMomentDatatype >> lexicalOf: aMoment [

	^ String streamContents: [ :stream |
			  layout do: [ :each | self writePart: each of: aMoment on: stream ].
			  aMoment offset ifNotNil: [ :offset | stream nextPutAll: (self textOfOffset: offset) ] ]
]

{ #category : 'reading' }
LDMomentDatatype >> moveHour24Of: aMoment [
	"The end of a day is the beginning of the next one. A time has no day, so there it is the beginning of any day."

	aMoment hour = 24 ifFalse: [ ^ self ].
	aMoment hour: 0.
	(self hasPart: $D) ifTrue: [ aMoment goToNextDay ]
]

{ #category : 'values' }
LDMomentDatatype >> objectFor: aMoment [

	iri = LDXsd dateTime ifTrue: [ ^ aMoment asDateAndTime ].
	iri = LDXsd date ifTrue: [ ^ aMoment asDate ].
	iri = LDXsd time ifTrue: [ ^ aMoment asDateAndTime asTime ].
	^ aMoment
]

{ #category : 'reading' }
LDMomentDatatype >> readOffsetFrom: aStream into: aMoment [
	"Read a time zone, if there is one, up to the end of the text."

	| negative hours minutes |
	aStream atEnd ifTrue: [ ^ true ].
	(aStream peekFor: $Z) ifTrue: [
			aMoment offset: 0.
			^ aStream atEnd ].
	negative := aStream peekFor: $-.
	(negative or: [ aStream peekFor: $+ ]) ifFalse: [ ^ false ].
	(self readTwoDigitsFrom: aStream do: [ :number | hours := number ]) ifFalse: [ ^ false ].
	(aStream peekFor: $:) ifFalse: [ ^ false ].
	(self readTwoDigitsFrom: aStream do: [ :number | minutes := number ]) ifFalse: [ ^ false ].
	(minutes < 60 and: [ hours * 60 + minutes <= 840 ]) ifFalse: [ ^ false ].
	aMoment offset: (negative
			 ifTrue: [ hours * -60 - minutes ]
			 ifFalse: [ hours * 60 + minutes ]).
	^ aStream atEnd
]

{ #category : 'reading' }
LDMomentDatatype >> readPart: aCharacter from: aStream into: aMoment [
	"Read the part of the date that this character of my layout stands for. Answer whether it was there."

	aCharacter = $Y ifTrue: [ ^ self readYearFrom: aStream into: aMoment ].
	aCharacter = $s ifTrue: [ ^ self readSecondFrom: aStream into: aMoment ].
	aCharacter = $M ifTrue: [ ^ self readTwoDigitsFrom: aStream do: [ :number | aMoment month: number ] ].
	aCharacter = $D ifTrue: [ ^ self readTwoDigitsFrom: aStream do: [ :number | aMoment day: number ] ].
	aCharacter = $h ifTrue: [ ^ self readTwoDigitsFrom: aStream do: [ :number | aMoment hour: number ] ].
	aCharacter = $m ifTrue: [ ^ self readTwoDigitsFrom: aStream do: [ :number | aMoment minute: number ] ].
	^ aStream peekFor: aCharacter
]

{ #category : 'reading' }
LDMomentDatatype >> readSecondFrom: aStream into: aMoment [

	| digits |
	(self readTwoDigitsFrom: aStream do: [ :number | aMoment second: number ]) ifFalse: [ ^ false ].
	(aStream peekFor: $.) ifFalse: [ ^ true ].
	digits := self digitsFrom: aStream.
	digits ifEmpty: [ ^ false ].
	aMoment second: aMoment second + (digits asInteger / (10 raisedTo: digits size)).
	^ true
]

{ #category : 'reading' }
LDMomentDatatype >> readTwoDigitsFrom: aStream do: aBlock [

	| digits |
	digits := aStream next: (2 min: aStream size - aStream position).
	(digits size = 2 and: [ digits allSatisfy: [ :each | LDCharacters isAsciiDigit: each ] ]) ifFalse: [ ^ false ].
	aBlock value: digits asInteger.
	^ true
]

{ #category : 'reading' }
LDMomentDatatype >> readYearFrom: aStream into: aMoment [
	"Four digits, or more when the first one is not zero."

	| negative digits |
	negative := aStream peekFor: $-.
	digits := self digitsFrom: aStream.
	(digits size < 4 or: [ digits size > 4 and: [ digits first = $0 ] ]) ifTrue: [ ^ false ].
	aMoment year: (negative
			 ifTrue: [ digits asInteger negated ]
			 ifFalse: [ digits asInteger ]).
	^ true
]

{ #category : 'testing' }
LDMomentDatatype >> requiresOffset [

	^ iri = (LDXsd iri: #dateTimeStamp)
]

{ #category : 'initialization' }
LDMomentDatatype >> setLayout: aString [

	layout := aString
]

{ #category : 'accessing' }
LDMomentDatatype >> sortRank [

	^ 5
]

{ #category : 'writing' }
LDMomentDatatype >> textOfOffset: anInteger [

	anInteger = 0 ifTrue: [ ^ 'Z' ].
	^ String streamContents: [ :stream |
			  stream nextPut: (anInteger < 0
					   ifTrue: [ $- ]
					   ifFalse: [ $+ ]).
			  anInteger abs // 60
				  printOn: stream
				  base: 10
				  length: 2
				  padded: true.
			  stream nextPut: $:.
			  anInteger abs \\ 60
				  printOn: stream
				  base: 10
				  length: 2
				  padded: true ]
]

{ #category : 'values' }
LDMomentDatatype >> valueOf: aLiteral [

	| stream moment |
	stream := aLiteral lexical readStream.
	moment := LDMoment new.
	layout do: [ :each | (self readPart: each from: stream into: moment) ifFalse: [ ^ nil ] ].
	(self readOffsetFrom: stream into: moment) ifFalse: [ ^ nil ].
	(self requiresOffset and: [ moment offset isNil ]) ifTrue: [ ^ nil ].
	moment isValid ifFalse: [ ^ nil ].
	self moveHour24Of: moment.
	^ moment
]

{ #category : 'accessing' }
LDMomentDatatype >> valueSpace [
	"A date does not compare with a time."

	^ #moment -> layout
]

{ #category : 'writing' }
LDMomentDatatype >> writePart: aCharacter of: aMoment on: aStream [

	aCharacter = $Y ifTrue: [ ^ self writeYear: aMoment year on: aStream ].
	aCharacter = $M ifTrue: [
			^ aMoment month
				  printOn: aStream
				  base: 10
				  length: 2
				  padded: true ].
	aCharacter = $D ifTrue: [
			^ aMoment day
				  printOn: aStream
				  base: 10
				  length: 2
				  padded: true ].
	aCharacter = $h ifTrue: [
			^ aMoment hour
				  printOn: aStream
				  base: 10
				  length: 2
				  padded: true ].
	aCharacter = $m ifTrue: [
			^ aMoment minute
				  printOn: aStream
				  base: 10
				  length: 2
				  padded: true ].
	aCharacter = $s ifTrue: [ ^ self writeSecond: aMoment second on: aStream ].
	aStream nextPut: aCharacter
]

{ #category : 'writing' }
LDMomentDatatype >> writeSecond: aNumber on: aStream [

	aNumber < 10 ifTrue: [ aStream nextPut: $0 ].
	aStream nextPutAll: ((LDDatatype at: LDXsd decimal) lexicalOf: aNumber)
]

{ #category : 'writing' }
LDMomentDatatype >> writeYear: anInteger on: aStream [

	anInteger < 0 ifTrue: [ aStream nextPut: $- ].
	aStream nextPutAll: (anInteger abs printString padLeftTo: 4 with: $0)
]
