"
I am xsd:decimal. My values are integers and fractions, so they are exact.
"
Class {
	#name : 'LDDecimalDatatype',
	#superclass : 'LDNumberDatatype',
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'initialization' }
LDDecimalDatatype class >> addKnownTo: aDictionary [

	self add: self new named: #decimal to: aDictionary
]

{ #category : 'values' }
LDDecimalDatatype >> convert: aNumber [
	"A number with a text that ends stays exact. The others are rounded."

	| exact places |
	exact := aNumber isFloat
		         ifTrue: [ aNumber asTrueFraction ]
		         ifFalse: [ aNumber ].
	(self decimalPlacesOf: exact) ifNotNil: [ ^ exact ].
	places := self precision - (exact abs floorLog: 10) - 1.
	^ (exact * (10 raisedTo: places)) rounded / (10 raisedTo: places)
]

{ #category : 'values' }
LDDecimalDatatype >> decimalPlacesOf: aNumber [
	"How many digits after the point the number needs, or nil when there is no end. The denominator of an integer is 1."

	| rest twos fives |
	rest := aNumber denominator.
	twos := fives := 0.
	[ rest \\ 2 = 0 ] whileTrue: [
			rest := rest // 2.
			twos := twos + 1 ].
	[ rest \\ 5 = 0 ] whileTrue: [
			rest := rest // 5.
			fives := fives + 1 ].
	^ rest = 1
		  ifTrue: [ twos max: fives ]
		  ifFalse: [ nil ]
]

{ #category : 'arithmetic' }
LDDecimalDatatype >> divide: aNumber by: otherNumber [

	^ otherNumber = 0
		  ifTrue: [ nil ]
		  ifFalse: [ self literalFor: aNumber / otherNumber ]
]

{ #category : 'values' }
LDDecimalDatatype >> lexicalOf: aNumber [

	| places digits |
	places := self decimalPlacesOf: aNumber.
	places = 0 ifTrue: [ ^ aNumber printString ].
	digits := (aNumber abs * (10 raisedTo: places)) printString.
	digits := digits padLeftTo: places + 1 with: $0.
	^ String streamContents: [ :stream |
			  aNumber < 0 ifTrue: [ stream nextPut: $- ].
			  stream
				  nextPutAll: (digits allButLast: places);
				  nextPut: $.;
				  nextPutAll: (digits last: places) ]
]

{ #category : 'values' }
LDDecimalDatatype >> objectFor: aNumber [
	"A scaled decimal, which prints as people write such numbers."

	^ aNumber asScaledDecimal: (self decimalPlacesOf: aNumber)
]

{ #category : 'accessing' }
LDDecimalDatatype >> precision [
	"The number of digits that are kept of a result that has no end."

	^ 28
]

{ #category : 'accessing' }
LDDecimalDatatype >> promotionRank [

	^ 2
]

{ #category : 'values' }
LDDecimalDatatype >> valueOfText: aNumberText [

	^ aNumberText hasExponent
		  ifTrue: [ nil ]
		  ifFalse: [ aNumberText asExactNumber ]
]
