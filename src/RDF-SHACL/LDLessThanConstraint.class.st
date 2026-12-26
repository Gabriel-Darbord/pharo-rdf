"
I am sh:lessThan: each value is less than each value of another predicate. Values that cannot be compared are a fault.
"
Class {
	#name : 'LDLessThanConstraint',
	#superclass : 'LDPairConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDLessThanConstraint class >> parameter [

	^ #lessThan
]

{ #category : 'checking' }
LDLessThanConstraint >> compare: values with: others do: aBlock [

	values do: [ :each | others do: [ :other | (self is: each right: other) ifFalse: [ aBlock value: each ] ] ]
]

{ #category : 'explaining' }
LDLessThanConstraint >> explain: aFault [

	^ '{1} is not {2} every value of {3}.' format: {
			  (self nameOf: aFault value).
			  self relation.
			  (self nameOf: predicate) }
]

{ #category : 'checking' }
LDLessThanConstraint >> is: aTerm right: other [
	"Two IRIs cannot be compared, so they are wrong."

	(aTerm isLiteralTerm and: [ other isLiteralTerm ]) ifFalse: [ ^ false ].
	^ self isLiteral: aTerm right: other
]

{ #category : 'checking' }
LDLessThanConstraint >> isLiteral: aLiteral right: other [

	^ (aLiteral isValueLessThan: other) = true
]

{ #category : 'explaining' }
LDLessThanConstraint >> otherFactsOf: aFault in: aGraph [

	^ aGraph triplesWithSubject: aFault focusNode predicate: predicate object: nil
]

{ #category : 'explaining' }
LDLessThanConstraint >> relation [

	^ 'less than'
]
