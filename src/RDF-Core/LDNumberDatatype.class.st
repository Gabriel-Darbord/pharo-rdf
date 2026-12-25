"
I am a datatype of numbers. I also make the results of arithmetic.

The values are numbers of Pharo: an integer for xsd:integer, an integer or a fraction for xsd:decimal, and a float for xsd:double and xsd:float. A fraction is exact, so 0.1 + 0.2 is exactly 0.3. A division with a result without end, as 1 / 3, is rounded to 28 digits when its text is written, as the decimal numbers of Python do.

An operation on two types is done in the type with the greater #promotionRank: integer, decimal, float, double.
"
Class {
	#name : 'LDNumberDatatype',
	#superclass : 'LDDatatype',
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'arithmetic' }
LDNumberDatatype >> add: aNumber to: otherNumber [

	^ self literalFor: otherNumber + aNumber
]

{ #category : 'comparing' }
LDNumberDatatype >> commonTypeOf: aLiteral with: otherLiteral [

	| one other |
	one := aLiteral type resultType.
	other := otherLiteral type resultType.
	^ one promotionRank >= other promotionRank
		  ifTrue: [ one ]
		  ifFalse: [ other ]
]

{ #category : 'comparing' }
LDNumberDatatype >> compare: aLiteral with: otherLiteral [
	"Exact, so that the order is the same whatever the types are. NaN comes first."

	| one other |
	one := aLiteral value.
	other := otherLiteral value.
	one isNaN ifTrue: [
			^ other isNaN
				  ifTrue: [ 0 ]
				  ifFalse: [ -1 ] ].
	other isNaN ifTrue: [ ^ 1 ].
	one < other ifTrue: [ ^ -1 ].
	^ one = other
		  ifTrue: [ 0 ]
		  ifFalse: [ 1 ]
]

{ #category : 'values' }
LDNumberDatatype >> convert: aNumber [
	"The nearest of my values."

	^ self subclassResponsibility
]

{ #category : 'arithmetic' }
LDNumberDatatype >> divide: aNumber by: otherNumber [
	"Answer a literal, or nil for a division by zero."

	^ self subclassResponsibility
]

{ #category : 'comparing' }
LDNumberDatatype >> is: aLiteral equalTo: otherLiteral [

	^ self with: aLiteral with: otherLiteral do: [ :one :other | one = other ]
]

{ #category : 'comparing' }
LDNumberDatatype >> is: aLiteral lessThan: otherLiteral [

	^ self with: aLiteral with: otherLiteral do: [ :one :other | one < other ]
]

{ #category : 'testing' }
LDNumberDatatype >> isNumeric [

	^ true
]

{ #category : 'values' }
LDNumberDatatype >> literalFor: aNumber [

	| value |
	value := self convert: aNumber.
	^ (super literalFor: value) setValue: value
]

{ #category : 'arithmetic' }
LDNumberDatatype >> multiply: aNumber by: otherNumber [

	^ self literalFor: aNumber * otherNumber
]

{ #category : 'accessing' }
LDNumberDatatype >> promotionRank [

	^ self subclassResponsibility
]

{ #category : 'accessing' }
LDNumberDatatype >> resultType [
	"The datatype of the result of an operation in me: xsd:integer for all datatypes made from it."

	^ self
]

{ #category : 'arithmetic' }
LDNumberDatatype >> subtract: aNumber from: otherNumber [

	^ self literalFor: otherNumber - aNumber
]

{ #category : 'values' }
LDNumberDatatype >> valueOf: aLiteral [

	^ (LDNumberText from: aLiteral lexical) ifNotNil: [ :text | self valueOfText: text ]
]

{ #category : 'values' }
LDNumberDatatype >> valueOfText: aNumberText [
	"Answer a number, or nil when I do not allow this form."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
LDNumberDatatype >> valueSpace [

	^ #number
]

{ #category : 'comparing' }
LDNumberDatatype >> with: aLiteral with: otherLiteral do: aBlock [
	"Give both values to the block, converted to the same type."

	| type |
	type := self commonTypeOf: aLiteral with: otherLiteral.
	^ aBlock value: (type convert: aLiteral value) value: (type convert: otherLiteral value)
]
