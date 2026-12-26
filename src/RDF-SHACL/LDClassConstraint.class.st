"
I am sh:class: each value is an instance of a class or of one of its subclasses.
"
Class {
	#name : 'LDClassConstraint',
	#superclass : 'LDValueConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDClassConstraint class >> parameter [

	^ #class
]

{ #category : 'checking' }
LDClassConstraint >> accepts: aTerm in: anLDValidation [

	^ anLDValidation is: aTerm instanceOf: parameter
]

{ #category : 'explaining' }
LDClassConstraint >> explanation [

	^ 'is not an instance of ' , (self nameOf: parameter)
]

{ #category : 'initialization' }
LDClassConstraint >> setValue: aTerm from: aShapesReader [
	"A class can be a blank node in the graph of shapes, so it is not refused, but no node of other graphs is an instance of it."

	aTerm isLiteralTerm ifTrue: [ aShapesReader refuse: aTerm for: #class because: 'an IRI' ].
	parameter := aTerm
]
