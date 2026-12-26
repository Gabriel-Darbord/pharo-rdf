"
I am sh:nodeKind: each value is an IRI, a blank node or a literal, as my parameter says.
"
Class {
	#name : 'LDNodeKindConstraint',
	#superclass : 'LDValueConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDNodeKindConstraint class >> kinds [
	"Each value of the standard, with the kinds that it allows."

	^ Dictionary newFromPairs:
		  #( BlankNode #( BlankNode ) IRI #( IRI ) Literal #( Literal ) BlankNodeOrIRI #( BlankNode IRI ) BlankNodeOrLiteral
		     #( BlankNode Literal ) IRIOrLiteral #( IRI Literal ) )
]

{ #category : 'accessing' }
LDNodeKindConstraint class >> parameter [

	^ #nodeKind
]

{ #category : 'checking' }
LDNodeKindConstraint >> accepts: aTerm in: anLDValidation [

	^ parameter value includes: (self kindOf: aTerm)
]

{ #category : 'explaining' }
LDNodeKindConstraint >> explanation [

	^ 'is not of the kind ' , parameter key
]

{ #category : 'private' }
LDNodeKindConstraint >> kindOf: aTerm [

	aTerm isIri ifTrue: [ ^ #IRI ].
	^ aTerm isLiteralTerm
		  ifTrue: [ #Literal ]
		  ifFalse: [ #BlankNode ]
]

{ #category : 'initialization' }
LDNodeKindConstraint >> setValue: aTerm from: aShapesReader [

	parameter := self class kinds associations
		             detect: [ :each | aTerm = (LDShacl iri: each key) ]
		             ifNone: [ aShapesReader refuse: aTerm for: #nodeKind because: 'one of the six kinds of nodes' ]
]
