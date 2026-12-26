Extension { #name : 'LDLiteral' }

{ #category : '*RDF-SPARQL' }
LDLiteral >> compute: aTerm with: aBlock [
	"Give the datatype of the result and both values to the block. Nil, an error for SPARQL, when one of us is no number."

	| type |
	(self isNumeric and: [ aTerm isNumeric ]) ifFalse: [ ^ nil ].
	type := self type commonTypeOf: self with: aTerm.
	^ aBlock value: type value: (type convert: self value) value: (type convert: aTerm value)
]

{ #category : '*RDF-SPARQL' }
LDLiteral >> dividedBy: aTerm [

	^ self compute: aTerm with: [ :type :one :other | type divide: one by: other ]
]

{ #category : '*RDF-SPARQL' }
LDLiteral >> effectiveBoolean [
	"What I am as a condition. An empty text, zero and NaN are false, and so is a number or a boolean whose text is wrong. Nil when I am no condition."

	| type |
	self isText ifTrue: [ ^ lexical isNotEmpty ].
	type := self type.
	type isNumeric ifTrue: [ ^ self value isNotNil and: [ (self value = 0 or: [ self value isNaN ]) not ] ].
	datatype = LDXsd boolean ifTrue: [ ^ self value = true ].
	^ nil
]

{ #category : '*RDF-SPARQL' }
LDLiteral >> minus: aTerm [

	^ self compute: aTerm with: [ :type :one :other | type subtract: other from: one ]
]

{ #category : '*RDF-SPARQL' }
LDLiteral >> negatedNumber [

	^ self isNumeric ifTrue: [ self type resultType literalFor: self value negated ] ifFalse: [ nil ]
]

{ #category : '*RDF-SPARQL' }
LDLiteral >> plus: aTerm [

	^ self compute: aTerm with: [ :type :one :other | type add: other to: one ]
]

{ #category : '*RDF-SPARQL' }
LDLiteral >> times: aTerm [

	^ self compute: aTerm with: [ :type :one :other | type multiply: one by: other ]
]
