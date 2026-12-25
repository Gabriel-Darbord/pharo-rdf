"
I am sh:qualifiedMinCount: at least so many values conform to a shape.
"
Class {
	#name : 'LDQualifiedMinCountConstraint',
	#superclass : 'LDQualifiedCountConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDQualifiedMinCountConstraint class >> parameter [

	^ #qualifiedMinCount
]

{ #category : 'checking' }
LDQualifiedMinCountConstraint >> allows: aNumber [

	^ aNumber >= limit
]

{ #category : 'explaining' }
LDQualifiedMinCountConstraint >> relation [

	^ 'at least'
]
