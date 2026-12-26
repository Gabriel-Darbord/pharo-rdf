"
I am sh:maxLength: the text of each value has at most so many characters.
"
Class {
	#name : 'LDMaxLengthConstraint',
	#superclass : 'LDTextConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDMaxLengthConstraint class >> parameter [

	^ #maxLength
]

{ #category : 'checking' }
LDMaxLengthConstraint >> acceptsText: aString [

	^ aString size <= parameter
]

{ #category : 'explaining' }
LDMaxLengthConstraint >> explanation [

	^ 'has more characters than ' , parameter printString
]

{ #category : 'initialization' }
LDMaxLengthConstraint >> setValue: aTerm from: aShapesReader [

	parameter := aShapesReader numberFrom: aTerm for: #maxLength
]
