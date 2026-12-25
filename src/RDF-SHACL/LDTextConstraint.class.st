"
I am a rule for the text of each value: that of an IRI or of a literal. A blank node has no text, so it is a fault.
"
Class {
	#name : 'LDTextConstraint',
	#superclass : 'LDValueConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'checking' }
LDTextConstraint >> accepts: aTerm in: anLDValidation [

	aTerm isBlankNode ifTrue: [ ^ false ].
	^ self acceptsText: (aTerm isIri
			   ifTrue: [ aTerm value ]
			   ifFalse: [ aTerm lexical ])
]

{ #category : 'checking' }
LDTextConstraint >> acceptsText: aString [

	^ self subclassResponsibility
]
