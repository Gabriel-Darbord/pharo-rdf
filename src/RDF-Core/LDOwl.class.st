"
I am the few names of OWL that this project uses. It does not reason over ontologies.

	LDOwl imports
"
Class {
	#name : 'LDOwl',
	#superclass : 'LDVocabulary',
	#category : 'RDF-Core-Terms',
	#package : 'RDF-Core',
	#tag : 'Terms'
}

{ #category : 'iris' }
LDOwl class >> imports [

	^ self iri: #imports
]

{ #category : 'accessing' }
LDOwl class >> prefix [

	^ 'http://www.w3.org/2002/07/owl#'
]
