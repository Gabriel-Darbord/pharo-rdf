"
I am sh:disjoint: no value is also a value of another predicate.
"
Class {
	#name : 'LDDisjointConstraint',
	#superclass : 'LDPairConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDDisjointConstraint class >> parameter [

	^ #disjoint
]

{ #category : 'checking' }
LDDisjointConstraint >> compare: values with: others do: aBlock [

	values do: [ :each | (others includes: each) ifTrue: [ aBlock value: each ] ]
]

{ #category : 'explaining' }
LDDisjointConstraint >> explain: aFault [

	^ '{1} is also a value of {2}.' format: {
			  (self nameOf: aFault value).
			  (self nameOf: predicate) }
]
