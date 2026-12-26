"
I am sh:equals: the values are the same as those of another predicate.
"
Class {
	#name : 'LDEqualsConstraint',
	#superclass : 'LDPairConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDEqualsConstraint class >> parameter [

	^ #equals
]

{ #category : 'checking' }
LDEqualsConstraint >> compare: values with: others do: aBlock [

	values do: [ :each | (others includes: each) ifFalse: [ aBlock value: each ] ].
	others do: [ :each | (values includes: each) ifFalse: [ aBlock value: each ] ]
]

{ #category : 'explaining' }
LDEqualsConstraint >> explain: aFault [

	^ '{1} is not both here and a value of {2}.' format: {
			  (self nameOf: aFault value).
			  (self nameOf: predicate) }
]
