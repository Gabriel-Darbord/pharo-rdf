"
I am xsd:duration, xsd:dayTimeDuration or xsd:yearMonthDuration. My values are LDDurations. I know which letters my texts can have.
"
Class {
	#name : 'LDDurationDatatype',
	#superclass : 'LDDatatype',
	#instVars : [
		'allowed'
	],
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'initialization' }
LDDurationDatatype class >> addKnownTo: aDictionary [

	#( duration 'YMDTHMS' dayTimeDuration 'DTHMS' yearMonthDuration 'YM' ) pairsDo: [ :type :letters |
		self add: (self new setAllowed: letters) named: type to: aDictionary ]
]

{ #category : 'testing' }
LDDurationDatatype >> allowsLettersOf: aString [
	"The M of months comes before the T, and that of minutes after it."

	| parts |
	parts := $T split: aString.
	^ (allowed includes: $T)
		  ifTrue: [ (allowed includes: $Y) or: [ parts first noneSatisfy: [ :each | 'YM' includes: each ] ] ]
		  ifFalse: [ parts size = 1 and: [ (aString includes: $D) not ] ]
]

{ #category : 'comparing' }
LDDurationDatatype >> is: aLiteral lessThan: otherLiteral [

	^ aLiteral value isShorterThan: otherLiteral value
]

{ #category : 'values' }
LDDurationDatatype >> lexicalOf: aDuration [

	^ aDuration lexical
]

{ #category : 'reading' }
LDDurationDatatype >> numberFrom: aStream [

	^ (LDNumberText from: (String streamContents: [ :stream |
				    [ aStream atEnd not and: [ aStream peek = $. or: [ LDCharacters isAsciiDigit: aStream peek ] ] ] whileTrue: [
					    stream nextPut: aStream next ] ])) ifNotNil: [ :text | text asExactNumber ]
]

{ #category : 'values' }
LDDurationDatatype >> objectFor: aDuration [

	^ aDuration months = 0
		  ifTrue: [ aDuration asDuration ]
		  ifFalse: [ aDuration ]
]

{ #category : 'reading' }
LDDurationDatatype >> readParts: associations from: aStream do: aBlock [
	"Read numbers with these letters, as far as they come in this order. Answer false when a number has no letter that fits."

	| rest number |
	rest := associations.
	[ aStream atEnd not and: [ LDCharacters isAsciiDigit: aStream peek ] ] whileTrue: [
			| start index |
			start := aStream position.
			number := self numberFrom: aStream.
			number ifNil: [ ^ false ].
			aStream atEnd ifTrue: [ ^ false ].
			index := rest findFirst: [ :each | each key = aStream peek ].
			index = 0 ifTrue: [
					aStream position: start.
					^ true ].
			(number isInteger or: [ aStream peek = $S ]) ifFalse: [ ^ false ].
			aStream next.
			aBlock value: number * (rest at: index) value.
			rest := rest allButFirst: index ].
	^ true
]

{ #category : 'initialization' }
LDDurationDatatype >> setAllowed: aString [

	allowed := aString
]

{ #category : 'values' }
LDDurationDatatype >> valueOf: aLiteral [
	"P, then years, months and days, then T with hours, minutes and seconds. Each part comes at most once and in this order, and one at least is there."

	| stream negative months seconds count |
	stream := aLiteral lexical readStream.
	negative := stream peekFor: $-.
	(stream peekFor: $P) ifFalse: [ ^ nil ].
	months := seconds := count := 0.
	(self
		 readParts: {
				 ($Y -> 12).
				 ($M -> 1) }
		 from: stream
		 do: [ :number |
				 months := months + number.
				 count := count + 1 ]) ifFalse: [ ^ nil ].
	(self readParts: { ($D -> 86400) } from: stream do: [ :number |
			 seconds := seconds + number.
			 count := count + 1 ]) ifFalse: [ ^ nil ].
	(stream peekFor: $T) ifTrue: [
			stream atEnd ifTrue: [ ^ nil ].
			(self
				 readParts: {
						 ($H -> 3600).
						 ($M -> 60).
						 ($S -> 1) }
				 from: stream
				 do: [ :number |
						 seconds := seconds + number.
						 count := count + 1 ]) ifFalse: [ ^ nil ] ].
	(count > 0 and: [ stream atEnd and: [ self allowsLettersOf: aLiteral lexical ] ]) ifFalse: [ ^ nil ].
	^ negative
		  ifTrue: [ LDDuration months: months negated seconds: seconds negated ]
		  ifFalse: [ LDDuration months: months seconds: seconds ]
]

{ #category : 'accessing' }
LDDurationDatatype >> valueSpace [

	^ #duration
]
