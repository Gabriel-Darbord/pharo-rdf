"
I am sh:minExclusive: each value is greater than my limit.
"
Class {
	#name : 'LDMinExclusiveConstraint',
	#superclass : 'LDLimitConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDMinExclusiveConstraint class >> parameter [

	^ #minExclusive
]

{ #category : 'checking' }
LDMinExclusiveConstraint >> fits: aLiteral [

	^ self is: parameter below: aLiteral
]

{ #category : 'explaining' }
LDMinExclusiveConstraint >> relation [

	^ 'greater than'
]
