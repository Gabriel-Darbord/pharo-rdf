"
I am the vocabulary of RDF itself.

	LDRdf type.
	LDRdf first
"
Class {
	#name : 'LDRdf',
	#superclass : 'LDVocabulary',
	#category : 'RDF-Core-Terms',
	#package : 'RDF-Core',
	#tag : 'Terms'
}

{ #category : 'iris' }
LDRdf class >> first [

	^ self iri: #first
]

{ #category : 'iris' }
LDRdf class >> langString [

	^ self iri: #langString
]

{ #category : 'iris' }
LDRdf class >> nil [

	^ self iri: #nil
]

{ #category : 'accessing' }
LDRdf class >> prefix [

	^ 'http://www.w3.org/1999/02/22-rdf-syntax-ns#'
]

{ #category : 'iris' }
LDRdf class >> rest [

	^ self iri: #rest
]

{ #category : 'iris' }
LDRdf class >> type [

	^ self iri: #type
]
