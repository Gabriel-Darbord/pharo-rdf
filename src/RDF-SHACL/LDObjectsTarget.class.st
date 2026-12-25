"
I am the target of all objects of a predicate: sh:targetObjectsOf.
"
Class {
	#name : 'LDObjectsTarget',
	#superclass : 'LDTarget',
	#category : 'RDF-SHACL-Shapes',
	#package : 'RDF-SHACL',
	#tag : 'Shapes'
}

{ #category : 'accessing' }
LDObjectsTarget class >> parameter [

	^ #targetObjectsOf
]

{ #category : 'checking' }
LDObjectsTarget >> nodesIn: anLDValidation do: aBlock [

	anLDValidation graph
		matchSubject: nil
		predicate: value
		object: nil
		do: [ :subject :predicate :object | aBlock value: object ]
]
