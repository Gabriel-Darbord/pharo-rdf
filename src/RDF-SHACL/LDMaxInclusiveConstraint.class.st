"
I am sh:maxInclusive: each value is my limit or less.
"
Class {
	#name : 'LDMaxInclusiveConstraint',
	#superclass : 'LDLimitConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDMaxInclusiveConstraint class >> parameter [

	^ #maxInclusive
]

{ #category : 'checking' }
LDMaxInclusiveConstraint >> fits: aLiteral [

	^ self is: aLiteral notAbove: parameter
]

{ #category : 'explaining' }
LDMaxInclusiveConstraint >> relation [

	^ 'less than or equal to'
]
