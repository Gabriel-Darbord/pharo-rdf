"
I am a limit for the size of each value. Values are compared as in SPARQL. A value that cannot be compared is a fault.
"
Class {
	#name : 'LDLimitConstraint',
	#superclass : 'LDValueConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'checking' }
LDLimitConstraint >> accepts: aTerm in: anLDValidation [

	^ aTerm isLiteralTerm and: [ self fits: aTerm ]
]

{ #category : 'explaining' }
LDLimitConstraint >> explanation [

	^ 'is not ' , self relation , ' ' , (self nameOf: parameter)
]

{ #category : 'checking' }
LDLimitConstraint >> fits: aLiteral [

	^ self subclassResponsibility
]

{ #category : 'private' }
LDLimitConstraint >> is: aLiteral below: otherLiteral [
	"False also when the two cannot be compared."

	^ (aLiteral isValueLessThan: otherLiteral) = true
]

{ #category : 'private' }
LDLimitConstraint >> is: aLiteral notAbove: otherLiteral [

	^ (self is: aLiteral below: otherLiteral) or: [ (aLiteral hasSameValueAs: otherLiteral) = true ]
]

{ #category : 'explaining' }
LDLimitConstraint >> relation [

	^ self subclassResponsibility
]

{ #category : 'initialization' }
LDLimitConstraint >> setValue: aTerm from: aShapesReader [

	aTerm isLiteralTerm ifFalse: [ aShapesReader refuse: aTerm for: self class parameter because: 'a literal' ].
	parameter := aTerm
]
