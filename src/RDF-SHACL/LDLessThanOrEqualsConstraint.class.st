"
I am sh:lessThanOrEquals: each value is less than each value of another predicate, or the same.
"
Class {
	#name : 'LDLessThanOrEqualsConstraint',
	#superclass : 'LDLessThanConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDLessThanOrEqualsConstraint class >> parameter [

	^ #lessThanOrEquals
]

{ #category : 'checking' }
LDLessThanOrEqualsConstraint >> isLiteral: aLiteral right: other [

	^ (super isLiteral: aLiteral right: other) or: [ (aLiteral hasSameValueAs: other) = true ]
]

{ #category : 'explaining' }
LDLessThanOrEqualsConstraint >> relation [

	^ 'less than or equal to'
]
