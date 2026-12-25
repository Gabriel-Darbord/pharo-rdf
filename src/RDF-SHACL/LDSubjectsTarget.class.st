"
I am the target of all subjects of a predicate: sh:targetSubjectsOf.
"
Class {
	#name : 'LDSubjectsTarget',
	#superclass : 'LDTarget',
	#category : 'RDF-SHACL-Shapes',
	#package : 'RDF-SHACL',
	#tag : 'Shapes'
}

{ #category : 'accessing' }
LDSubjectsTarget class >> parameter [

	^ #targetSubjectsOf
]

{ #category : 'checking' }
LDSubjectsTarget >> nodesIn: anLDValidation do: aBlock [

	anLDValidation graph
		matchSubject: nil
		predicate: value
		object: nil
		do: [ :subject :predicate :object | aBlock value: subject ]
]
