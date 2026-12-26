"
I am a rule for the number of values.
"
Class {
	#name : 'LDCountConstraint',
	#superclass : 'LDConstraint',
	#instVars : [
		'limit'
	],
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'checking' }
LDCountConstraint >> allows: aNumber [

	^ self subclassResponsibility
]

{ #category : 'checking' }
LDCountConstraint >> check: values of: aNode in: anLDValidation do: aBlock [

	(self allows: (self count: values in: anLDValidation)) ifFalse: [
		aBlock value: (self faultAt: aNode value: nil in: anLDValidation) ]
]

{ #category : 'checking' }
LDCountConstraint >> count: values in: anLDValidation [
	"How many of the values count."

	^ values size
]

{ #category : 'explaining' }
LDCountConstraint >> explain: aFault [

	^ 'There are {1} values for {2}, and there must be {3} {4}.' format: {
			  aFault values size.
			  (LDSparqlWriter textOf: aFault path with: shape prefixes).
			  self relation.
			  limit }
]

{ #category : 'accessing' }
LDCountConstraint >> limit [

	^ limit
]

{ #category : 'explaining' }
LDCountConstraint >> relation [

	^ self subclassResponsibility
]

{ #category : 'initialization' }
LDCountConstraint >> setValue: aTerm from: aShapesReader [

	shape isPropertyShape ifFalse: [
			LDError signal: 'The shape {1} has sh:{2}, but no sh:path.' format: {
					shape node asNTriples.
					self class parameter } ].
	limit := aShapesReader numberFrom: aTerm for: self class parameter
]
