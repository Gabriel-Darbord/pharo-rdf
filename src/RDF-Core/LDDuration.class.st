"
I am the value of a duration of XML Schema: some months, and some seconds. A month has no fixed number of days, so a month and 30 days have no order.

	(LDDuration months: 0 seconds: 5400) lexical
"
Class {
	#name : 'LDDuration',
	#superclass : 'Object',
	#instVars : [
		'months',
		'seconds'
	],
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'instance creation' }
LDDuration class >> months: anInteger seconds: aNumber [

	^ self new setMonths: anInteger seconds: aNumber
]

{ #category : 'comparing' }
LDDuration >> = anObject [

	^ self class = anObject class and: [ months = anObject months and: [ seconds = anObject seconds ] ]
]

{ #category : 'converting' }
LDDuration >> asDuration [

	^ Duration seconds: seconds truncated nanoSeconds: (seconds fractionPart * 1000000000) truncated
]

{ #category : 'comparing' }
LDDuration >> hash [

	^ months hash bitXor: seconds hash
]

{ #category : 'comparing' }
LDDuration >> isShorterThan: aDuration [
	"Answer true or false, or nil. XML Schema adds both to four dates, and asks for the same answer for each."

	| answers |
	answers := #( #( 1696 9 ) #( 1697 2 ) #( 1903 3 ) #( 1903 7 ) )
		           collect: [ :start |
			           (self secondsAfterYear: start first month: start second)
			           < (aDuration secondsAfterYear: start first month: start second) ]
		           as: Set.
	^ answers size = 1
		  ifTrue: [ answers anyOne ]
		  ifFalse: [ nil ]
]

{ #category : 'converting' }
LDDuration >> lexical [
	"The canonical text of XML Schema."

	| rest |
	(months = 0 and: [ seconds = 0 ]) ifTrue: [ ^ 'PT0S' ].
	rest := seconds abs.
	^ String streamContents: [ :stream |
			  (months < 0 or: [ seconds < 0 ]) ifTrue: [ stream nextPut: $- ].
			  stream nextPut: $P.
			  self write: months abs // 12 letter: $Y on: stream.
			  self write: months abs \\ 12 letter: $M on: stream.
			  self write: rest // 86400 letter: $D on: stream.
			  rest := rest \\ 86400.
			  rest = 0 ifFalse: [
					  stream nextPut: $T.
					  self write: rest // 3600 letter: $H on: stream.
					  self write: rest \\ 3600 // 60 letter: $M on: stream.
					  self write: rest \\ 60 letter: $S on: stream ] ]
]

{ #category : 'accessing' }
LDDuration >> months [

	^ months
]

{ #category : 'printing' }
LDDuration >> printOn: aStream [

	aStream nextPutAll: self lexical
]

{ #category : 'accessing' }
LDDuration >> seconds [

	^ seconds
]

{ #category : 'private' }
LDDuration >> secondsAfterYear: aYear month: aMonth [

	| month |
	month := aYear * 12 + aMonth - 1 + months.
	^ (LDMoment daysSinceEpochOfYear: month // 12 month: month \\ 12 + 1 day: 1) * 86400 + seconds
]

{ #category : 'initialization' }
LDDuration >> setMonths: anInteger seconds: aNumber [

	months := anInteger.
	seconds := aNumber
]

{ #category : 'private' }
LDDuration >> write: aNumber letter: aCharacter on: aStream [

	aNumber = 0 ifTrue: [ ^ self ].
	aStream
		nextPutAll: ((LDDatatype at: LDXsd decimal) lexicalOf: aNumber);
		nextPut: aCharacter
]
