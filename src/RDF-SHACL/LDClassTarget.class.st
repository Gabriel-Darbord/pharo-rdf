"
I am the target of all nodes of a class and of its subclasses: sh:targetClass, or a shape that is a class itself.
"
Class {
	#name : 'LDClassTarget',
	#superclass : 'LDTarget',
	#category : 'RDF-SHACL-Shapes',
	#package : 'RDF-SHACL',
	#tag : 'Shapes'
}

{ #category : 'accessing' }
LDClassTarget class >> parameter [

	^ #targetClass
]

{ #category : 'checking' }
LDClassTarget >> nodesIn: anLDValidation do: aBlock [

	(anLDValidation subclassesOf: value) do: [ :each | (anLDValidation graph subjectsOf: LDRdf type object: each) do: aBlock ]
]
