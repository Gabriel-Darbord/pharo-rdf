"
I am sh:property: a shape for the values that a path leads to from each value. The faults are those of that shape.
"
Class {
	#name : 'LDPropertyConstraint',
	#superclass : 'LDConstraint',
	#instVars : [
		'inner'
	],
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDPropertyConstraint class >> parameter [

	^ #property
]

{ #category : 'checking' }
LDPropertyConstraint >> check: values of: aNode in: anLDValidation do: aBlock [

	values do: [ :each | inner check: each in: anLDValidation do: aBlock ]
]

{ #category : 'accessing' }
LDPropertyConstraint >> inner [

	^ inner
]

{ #category : 'testing' }
LDPropertyConstraint >> leadsTo: aShape [

	^ inner reaches: aShape
]

{ #category : 'initialization' }
LDPropertyConstraint >> setValue: aTerm from: aShapesReader [

	inner := aShapesReader propertyShapeAt: aTerm.
	(inner reaches: shape) ifTrue: [
		LDError signal: 'The shape {1} leads back to itself with sh:property only.' format: { shape node asNTriples } ]
]
