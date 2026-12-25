"
I am sh:and: each value conforms to all my shapes.
"
Class {
	#name : 'LDAndConstraint',
	#superclass : 'LDValueConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDAndConstraint class >> parameter [

	^ #and
]

{ #category : 'checking' }
LDAndConstraint >> accepts: aTerm in: anLDValidation [

	^ parameter allSatisfy: [ :each | anLDValidation does: aTerm conformTo: each ]
]

{ #category : 'explaining' }
LDAndConstraint >> detailsOf: aFault in: anLDValidation [

	^ self faultsOf: aFault value with: parameter in: anLDValidation
]

{ #category : 'explaining' }
LDAndConstraint >> explanation [

	^ 'does not conform to all of the shapes ' , (self namesOf: (parameter collect: [ :each | each node ]))
]

{ #category : 'initialization' }
LDAndConstraint >> setValue: aTerm from: aShapesReader [

	parameter := aShapesReader shapesInList: aTerm
]
