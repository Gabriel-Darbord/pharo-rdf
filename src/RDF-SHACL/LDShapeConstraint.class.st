"
I am sh:node: each value conforms to another shape.
"
Class {
	#name : 'LDShapeConstraint',
	#superclass : 'LDValueConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDShapeConstraint class >> parameter [

	^ #node
]

{ #category : 'checking' }
LDShapeConstraint >> accepts: aTerm in: anLDValidation [

	^ anLDValidation does: aTerm conformTo: parameter
]

{ #category : 'explaining' }
LDShapeConstraint >> detailsOf: aFault in: anLDValidation [

	^ self faultsOf: aFault value with: { parameter } in: anLDValidation
]

{ #category : 'explaining' }
LDShapeConstraint >> explanation [

	^ 'does not conform to the shape ' , (self nameOf: parameter node)
]

{ #category : 'initialization' }
LDShapeConstraint >> setValue: aTerm from: aShapesReader [

	parameter := aShapesReader shapeAt: aTerm
]
