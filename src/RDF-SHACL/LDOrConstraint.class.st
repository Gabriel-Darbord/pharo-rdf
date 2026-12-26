"
I am sh:or: each value conforms to one of my shapes at least.
"
Class {
	#name : 'LDOrConstraint',
	#superclass : 'LDValueConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDOrConstraint class >> parameter [

	^ #or
]

{ #category : 'checking' }
LDOrConstraint >> accepts: aTerm in: anLDValidation [

	^ parameter anySatisfy: [ :each | anLDValidation does: aTerm conformTo: each ]
]

{ #category : 'explaining' }
LDOrConstraint >> detailsOf: aFault in: anLDValidation [

	^ self faultsOf: aFault value with: parameter in: anLDValidation
]

{ #category : 'explaining' }
LDOrConstraint >> explanation [

	^ 'conforms to none of the shapes ' , (self namesOf: (parameter collect: [ :each | each node ]))
]

{ #category : 'initialization' }
LDOrConstraint >> setValue: aTerm from: aShapesReader [

	parameter := aShapesReader shapesInList: aTerm
]
