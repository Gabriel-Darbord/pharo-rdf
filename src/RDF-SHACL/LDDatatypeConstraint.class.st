"
I am sh:datatype: each value is a literal with this datatype, and its text fits the datatype.
"
Class {
	#name : 'LDDatatypeConstraint',
	#superclass : 'LDValueConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDDatatypeConstraint class >> parameter [

	^ #datatype
]

{ #category : 'checking' }
LDDatatypeConstraint >> accepts: aTerm in: anLDValidation [

	^ aTerm isLiteralTerm and: [ aTerm datatype = parameter and: [ aTerm isIllTyped not ] ]
]

{ #category : 'explaining' }
LDDatatypeConstraint >> explanation [

	^ 'is not a right literal of the datatype ' , (self nameOf: parameter)
]

{ #category : 'initialization' }
LDDatatypeConstraint >> setValue: aTerm from: aShapesReader [

	parameter := aShapesReader iriFrom: aTerm for: #datatype
]
