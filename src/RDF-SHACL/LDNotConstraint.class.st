"
I am sh:not: no value conforms to another shape.
"
Class {
	#name : 'LDNotConstraint',
	#superclass : 'LDValueConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDNotConstraint class >> parameter [

	^ #not
]

{ #category : 'checking' }
LDNotConstraint >> accepts: aTerm in: anLDValidation [

	^ (anLDValidation does: aTerm conformTo: parameter) not
]

{ #category : 'explaining' }
LDNotConstraint >> explanation [

	^ 'conforms to the shape ' , (self nameOf: parameter node) , ', and it must not'
]

{ #category : 'initialization' }
LDNotConstraint >> setValue: aTerm from: aShapesReader [

	parameter := aShapesReader shapeAt: aTerm
]
