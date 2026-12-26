"
I am sh:xone: each value conforms to exactly one of my shapes.
"
Class {
	#name : 'LDXoneConstraint',
	#superclass : 'LDValueConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDXoneConstraint class >> parameter [

	^ #xone
]

{ #category : 'checking' }
LDXoneConstraint >> accepts: aTerm in: anLDValidation [

	^ (parameter count: [ :each | anLDValidation does: aTerm conformTo: each ]) = 1
]

{ #category : 'explaining' }
LDXoneConstraint >> detailsOf: aFault in: anLDValidation [

	^ self faultsOf: aFault value with: parameter in: anLDValidation
]

{ #category : 'explaining' }
LDXoneConstraint >> explanation [

	^ 'does not conform to exactly one of the shapes ' , (self namesOf: (parameter collect: [ :each | each node ]))
]

{ #category : 'initialization' }
LDXoneConstraint >> setValue: aTerm from: aShapesReader [

	parameter := aShapesReader shapesInList: aTerm
]
