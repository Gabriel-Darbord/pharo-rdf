"
I am sh:closed with sh:ignoredProperties: the values have no other predicates than those of the property shapes and those that are ignored.
"
Class {
	#name : 'LDClosedConstraint',
	#superclass : 'LDConstraint',
	#instVars : [
		'allowed'
	],
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'instance creation' }
LDClosedConstraint class >> for: aShape value: aTerm from: aShapesReader [
	"Only the literal true makes a rule."

	^ aTerm = true asRdfTerm ifTrue: [ super for: aShape value: aTerm from: aShapesReader ]
]

{ #category : 'accessing' }
LDClosedConstraint class >> parameter [

	^ #closed
]

{ #category : 'checking' }
LDClosedConstraint >> check: values of: aNode in: anLDValidation do: aBlock [

	values do: [ :each |
			anLDValidation graph
				matchSubject: each
				predicate: nil
				object: nil
				do: [ :subject :predicate :object |
						(allowed includes: predicate) ifFalse: [
								aBlock value: ((self faultAt: aNode value: object in: anLDValidation)
										 setPath: predicate asPath;
										 yourself) ] ] ]
]

{ #category : 'explaining' }
LDClosedConstraint >> explain: aFault [

	^ 'The predicate {1} is not allowed here.' format: { (self nameOf: aFault path link) }
]

{ #category : 'initialization' }
LDClosedConstraint >> setValue: aTerm from: aShapesReader [

	allowed := Set new.
	(aShapesReader valueOf: #ignoredProperties at: shape node) ifNotNil: [ :list | allowed addAll: (aShapesReader graph list: list) ].
	(aShapesReader valuesOf: #property at: shape node) do: [ :each | allowed addAll: (aShapesReader valuesOf: #path at: each) ]
]
