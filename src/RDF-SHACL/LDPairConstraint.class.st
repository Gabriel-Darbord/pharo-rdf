"
I compare the values with those of another predicate of the same node.
"
Class {
	#name : 'LDPairConstraint',
	#superclass : 'LDConstraint',
	#instVars : [
		'predicate'
	],
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'checking' }
LDPairConstraint >> check: values of: aNode in: anLDValidation do: aBlock [

	self
		compare: values
		with: (anLDValidation graph objectsOf: aNode predicate: predicate) asSet
		do: [ :each | aBlock value: (self faultAt: aNode value: each in: anLDValidation) ]
]

{ #category : 'checking' }
LDPairConstraint >> compare: values with: others do: aBlock [
	"Give each value that is wrong."

	self subclassResponsibility
]

{ #category : 'explaining' }
LDPairConstraint >> otherFactsOf: aFault in: aGraph [
	"The fact that gives the value to the other predicate, if there is one."

	^ aGraph triplesWithSubject: aFault focusNode predicate: predicate object: aFault value
]

{ #category : 'accessing' }
LDPairConstraint >> predicate [

	^ predicate
]

{ #category : 'initialization' }
LDPairConstraint >> setValue: aTerm from: aShapesReader [

	predicate := aShapesReader iriFrom: aTerm for: self class parameter
]
