"
I am sh:minInclusive: each value is my limit or greater.
"
Class {
	#name : 'LDMinInclusiveConstraint',
	#superclass : 'LDLimitConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDMinInclusiveConstraint class >> parameter [

	^ #minInclusive
]

{ #category : 'checking' }
LDMinInclusiveConstraint >> fits: aLiteral [

	^ self is: parameter notAbove: aLiteral
]

{ #category : 'explaining' }
LDMinInclusiveConstraint >> relation [

	^ 'greater than or equal to'
]
