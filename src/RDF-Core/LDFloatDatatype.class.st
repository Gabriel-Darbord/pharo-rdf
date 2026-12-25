"
I am xsd:float, with 32 bits. My values are floats of Pharo that are rounded to 32 bits after each operation. I write the shortest text that reads back as the same 32 bits.
"
Class {
	#name : 'LDFloatDatatype',
	#superclass : 'LDDoubleDatatype',
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'initialization' }
LDFloatDatatype class >> addKnownTo: aDictionary [

	self add: self new named: #float to: aDictionary
]

{ #category : 'values' }
LDFloatDatatype >> convert: aNumber [

	| float |
	float := aNumber asFloat.
	^ (float isNaN or: [ float isInfinite ])
		  ifTrue: [ float ]
		  ifFalse: [ Float fromIEEE32Bit: float asIEEE32BitWord ]
]

{ #category : 'accessing' }
LDFloatDatatype >> promotionRank [

	^ 3
]

{ #category : 'private' }
LDFloatDatatype >> shortestTextOf: aFloat [
	"Nine digits are always enough for 32 bits."

	| exact magnitude |
	aFloat = 0.0 ifTrue: [ ^ super shortestTextOf: aFloat ].
	exact := aFloat asTrueFraction.
	magnitude := exact floorLog: 10.
	1 to: 9 do: [ :digits |
			| scale mantissa |
			scale := 10 raisedTo: magnitude - digits + 1.
			mantissa := (exact / scale) rounded.
			(self convert: mantissa * scale) = aFloat ifTrue: [ ^ LDNumberText mantissa: mantissa exponent: magnitude - digits + 1 ] ].
	^ super shortestTextOf: aFloat
]
