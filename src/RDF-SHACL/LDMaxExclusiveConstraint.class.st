"
I am sh:maxExclusive: each value is less than my limit.
"
Class {
	#name : 'LDMaxExclusiveConstraint',
	#superclass : 'LDLimitConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDMaxExclusiveConstraint class >> parameter [

	^ #maxExclusive
]

{ #category : 'checking' }
LDMaxExclusiveConstraint >> fits: aLiteral [

	^ self is: aLiteral below: parameter
]

{ #category : 'explaining' }
LDMaxExclusiveConstraint >> relation [

	^ 'less than'
]
