"
I am sh:minLength: the text of each value has at least so many characters.
"
Class {
	#name : 'LDMinLengthConstraint',
	#superclass : 'LDTextConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDMinLengthConstraint class >> parameter [

	^ #minLength
]

{ #category : 'checking' }
LDMinLengthConstraint >> acceptsText: aString [

	^ aString size >= parameter
]

{ #category : 'explaining' }
LDMinLengthConstraint >> explanation [

	^ 'has fewer characters than ' , parameter printString
]

{ #category : 'initialization' }
LDMinLengthConstraint >> setValue: aTerm from: aShapesReader [

	parameter := aShapesReader numberFrom: aTerm for: #minLength
]
