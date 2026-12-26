"
I am sh:minCount: there are at least so many values.
"
Class {
	#name : 'LDMinCountConstraint',
	#superclass : 'LDCountConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDMinCountConstraint class >> parameter [

	^ #minCount
]

{ #category : 'checking' }
LDMinCountConstraint >> allows: aNumber [

	^ aNumber >= limit
]

{ #category : 'explaining' }
LDMinCountConstraint >> relation [

	^ 'at least'
]
