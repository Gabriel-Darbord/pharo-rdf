"
I am the text of a number, taken apart: -1.25e3 has the mantissa -125, 2 decimals and the exponent 3.

	(LDNumberText from: '-1.25e3') asFloat

#from: answers nil for a text that is not a number.
"
Class {
	#name : 'LDNumberText',
	#superclass : 'Object',
	#instVars : [
		'mantissa',
		'decimals',
		'exponent',
		'hasPoint',
		'hasExponent'
	],
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'instance creation' }
LDNumberText class >> from: aString [
	"Answer nil when the text is not a number."

	| text |
	text := self new.
	^ (text readFrom: aString)
		  ifTrue: [ text ]
		  ifFalse: [ nil ]
]

{ #category : 'instance creation' }
LDNumberText class >> mantissa: anInteger exponent: otherInteger [

	^ self new setMantissa: anInteger decimals: 0 exponent: otherInteger
]

{ #category : 'converting' }
LDNumberText >> asExactNumber [

	^ decimals = 0
		  ifTrue: [ self asInteger ]
		  ifFalse: [ self asInteger / (10 raisedTo: decimals) ]
]

{ #category : 'converting' }
LDNumberText >> asFloat [
	"The nearest float. A huge exponent must not make a huge integer, so numbers that are far out of range are answered at once."

	| scale magnitude |
	mantissa = 0 ifTrue: [ ^ mantissa asFloat ].
	scale := exponent - decimals.
	magnitude := (mantissa abs numberOfDigitsInBase: 10) + scale.
	magnitude > 400 ifTrue: [ ^ Float infinity * mantissa sign ].
	magnitude < -400 ifTrue: [ ^ 0.0 * mantissa sign ].
	^ (mantissa * (10 raisedTo: scale)) asFloat
]

{ #category : 'converting' }
LDNumberText >> asInteger [
	"The text -0 is the integer 0."

	^ mantissa truncated
]

{ #category : 'initialization' }
LDNumberText >> digitsFrom: aStream [

	^ String streamContents: [ :stream |
		  [ aStream atEnd not and: [ LDCharacters isAsciiDigit: aStream peek ] ] whileTrue: [ stream nextPut: aStream next ] ]
]

{ #category : 'testing' }
LDNumberText >> hasExponent [

	^ hasExponent
]

{ #category : 'testing' }
LDNumberText >> isInteger [

	^ hasPoint not and: [ hasExponent not ]
]

{ #category : 'initialization' }
LDNumberText >> readExponentFrom: aStream [

	| negative digits |
	exponent := 0.
	hasExponent := (aStream peekFor: $e) or: [ aStream peekFor: $E ].
	hasExponent ifFalse: [ ^ aStream atEnd ].
	negative := aStream peek = $-.
	(negative or: [ aStream peek = $+ ]) ifTrue: [ aStream next ].
	digits := self digitsFrom: aStream.
	digits isEmpty ifTrue: [ ^ false ].
	exponent := digits asInteger.
	negative ifTrue: [ exponent := exponent negated ].
	^ aStream atEnd
]

{ #category : 'initialization' }
LDNumberText >> readFrom: aString [
	"Answer whether the whole text is a number."

	| stream negative digits |
	stream := aString readStream.
	negative := stream peek = $-.
	(negative or: [ stream peek = $+ ]) ifTrue: [ stream next ].
	digits := self digitsFrom: stream.
	decimals := 0.
	hasPoint := stream peekFor: $..
	hasPoint ifTrue: [
			| rest |
			rest := self digitsFrom: stream.
			decimals := rest size.
			digits := digits , rest ].
	digits isEmpty ifTrue: [ ^ false ].
	mantissa := digits asInteger.
	negative ifTrue: [
			mantissa := mantissa = 0
				            ifTrue: [ Float negativeZero ]
				            ifFalse: [ mantissa negated ] ].
	^ self readExponentFrom: stream
]

{ #category : 'converting' }
LDNumberText >> scientific [
	"The canonical form of XML Schema: one digit before the point and at least one after it."

	| digits power |
	mantissa = 0 ifTrue: [ ^ '0.0E0' ].
	digits := mantissa printString.
	power := exponent - decimals + digits size - 1.
	[ digits size > 1 and: [ digits last = $0 ] ] whileTrue: [ digits := digits allButLast ].
	^ String streamContents: [ :stream |
			  stream
				  nextPut: digits first;
				  nextPut: $..
			  digits size = 1
				  ifTrue: [ stream nextPut: $0 ]
				  ifFalse: [ stream nextPutAll: digits allButFirst ].
			  stream
				  nextPut: $E;
				  print: power ]
]

{ #category : 'initialization' }
LDNumberText >> setMantissa: anInteger decimals: aCount exponent: otherInteger [

	mantissa := anInteger.
	decimals := aCount.
	exponent := otherInteger.
	hasPoint := hasExponent := false
]
