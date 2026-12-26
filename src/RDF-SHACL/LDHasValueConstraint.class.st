"
I am sh:hasValue: one of the values is my term.
"
Class {
	#name : 'LDHasValueConstraint',
	#superclass : 'LDConstraint',
	#instVars : [
		'parameter'
	],
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDHasValueConstraint class >> parameter [

	^ #hasValue
]

{ #category : 'checking' }
LDHasValueConstraint >> check: values of: aNode in: anLDValidation do: aBlock [

	(values includes: parameter) ifFalse: [ aBlock value: (self faultAt: aNode value: nil in: anLDValidation) ]
]

{ #category : 'explaining' }
LDHasValueConstraint >> explain: aFault [

	^ 'The value {1} is missing.' format: { (self nameOf: parameter) }
]

{ #category : 'accessing' }
LDHasValueConstraint >> parameter [

	^ parameter
]

{ #category : 'initialization' }
LDHasValueConstraint >> setValue: aTerm from: aShapesReader [

	parameter := aTerm
]
