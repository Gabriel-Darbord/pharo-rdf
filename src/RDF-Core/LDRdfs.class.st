"
I am the vocabulary of RDF Schema.

	LDRdfs label.
	LDRdfs subClassOf
"
Class {
	#name : 'LDRdfs',
	#superclass : 'LDVocabulary',
	#category : 'RDF-Core-Terms',
	#package : 'RDF-Core',
	#tag : 'Terms'
}

{ #category : 'iris' }
LDRdfs class >> classIri [
	"The name of the class of all classes. The message class is taken."

	^ self iri: #Class
]

{ #category : 'iris' }
LDRdfs class >> label [

	^ self iri: #label
]

{ #category : 'accessing' }
LDRdfs class >> prefix [

	^ 'http://www.w3.org/2000/01/rdf-schema#'
]

{ #category : 'iris' }
LDRdfs class >> subClassOf [

	^ self iri: #subClassOf
]
