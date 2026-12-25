"
I am a rule for each value alone. My subclasses say whether a value is right, in #accepts:in:.
"
Class {
	#name : 'LDValueConstraint',
	#superclass : 'LDConstraint',
	#instVars : [
		'parameter'
	],
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'checking' }
LDValueConstraint >> accepts: aTerm in: anLDValidation [

	^ self subclassResponsibility
]

{ #category : 'checking' }
LDValueConstraint >> check: values of: aNode in: anLDValidation do: aBlock [

	values do: [ :each |
		(self accepts: each in: anLDValidation) ifFalse: [ aBlock value: (self faultAt: aNode value: each in: anLDValidation) ] ]
]

{ #category : 'explaining' }
LDValueConstraint >> explain: aFault [

	^ '{1} {2}.' format: {
			  (self nameOf: aFault value).
			  self explanation }
]

{ #category : 'explaining' }
LDValueConstraint >> explanation [
	"The end of a sentence that begins with the wrong value."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
LDValueConstraint >> parameter [

	^ parameter
]

{ #category : 'initialization' }
LDValueConstraint >> setValue: aTerm from: aShapesReader [

	parameter := aTerm
]
