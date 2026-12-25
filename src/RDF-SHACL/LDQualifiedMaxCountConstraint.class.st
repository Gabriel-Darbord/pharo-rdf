"
I am sh:qualifiedMaxCount: at most so many values conform to a shape.
"
Class {
	#name : 'LDQualifiedMaxCountConstraint',
	#superclass : 'LDQualifiedCountConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDQualifiedMaxCountConstraint class >> parameter [

	^ #qualifiedMaxCount
]

{ #category : 'checking' }
LDQualifiedMaxCountConstraint >> allows: aNumber [

	^ aNumber <= limit
]

{ #category : 'explaining' }
LDQualifiedMaxCountConstraint >> relation [

	^ 'at most'
]
