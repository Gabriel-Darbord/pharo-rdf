"
I am xsd:double. My values are the floats of Pharo.
"
Class {
	#name : 'LDDoubleDatatype',
	#superclass : 'LDNumberDatatype',
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'initialization' }
LDDoubleDatatype class >> addKnownTo: aDictionary [

	self add: self new named: #double to: aDictionary
]

{ #category : 'values' }
LDDoubleDatatype >> convert: aNumber [

	^ aNumber asFloat
]

{ #category : 'arithmetic' }
LDDoubleDatatype >> divide: aNumber by: otherNumber [
	"Pharo signals an error for a division by zero, and IEEE 754 answers an infinity."

	otherNumber = 0.0 ifFalse: [ ^ self literalFor: aNumber / otherNumber ].
	(aNumber = 0.0 or: [ aNumber isNaN ]) ifTrue: [ ^ self literalFor: Float nan ].
	^ self literalFor: (aNumber < 0 = (otherNumber asIEEE32BitWord > 0)
			   ifTrue: [ Float infinity ]
			   ifFalse: [ Float negativeInfinity ])
]

{ #category : 'values' }
LDDoubleDatatype >> lexicalOf: aFloat [
	"The canonical form of XML Schema, as 1.5E3."

	| text |
	aFloat isNaN ifTrue: [ ^ 'NaN' ].
	aFloat isInfinite ifTrue: [
			^ aFloat > 0
				  ifTrue: [ 'INF' ]
				  ifFalse: [ '-INF' ] ].
	text := self shortestTextOf: aFloat abs.
	^ aFloat sign < 0 | (aFloat = 0.0 and: [ aFloat asIEEE32BitWord > 0 ])
		  ifTrue: [ '-' , text scientific ]
		  ifFalse: [ text scientific ]
]

{ #category : 'accessing' }
LDDoubleDatatype >> promotionRank [

	^ 4
]

{ #category : 'private' }
LDDoubleDatatype >> shortestTextOf: aFloat [
	"The shortest number that reads back as the same float. Pharo prints it."

	^ LDNumberText from: aFloat printString
]

{ #category : 'values' }
LDDoubleDatatype >> valueOf: aLiteral [

	| text |
	text := aLiteral lexical.
	(text = 'INF' or: [ text = '+INF' ]) ifTrue: [ ^ Float infinity ].
	text = '-INF' ifTrue: [ ^ Float negativeInfinity ].
	text = 'NaN' ifTrue: [ ^ Float nan ].
	^ super valueOf: aLiteral
]

{ #category : 'values' }
LDDoubleDatatype >> valueOfText: aNumberText [

	^ self convert: aNumberText asFloat
]
