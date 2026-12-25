"
I am sh:maxCount: there are at most so many values.
"
Class {
	#name : 'LDMaxCountConstraint',
	#superclass : 'LDCountConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDMaxCountConstraint class >> parameter [

	^ #maxCount
]

{ #category : 'checking' }
LDMaxCountConstraint >> allows: aNumber [

	^ aNumber <= limit
]

{ #category : 'explaining' }
LDMaxCountConstraint >> relation [

	^ 'at most'
]
