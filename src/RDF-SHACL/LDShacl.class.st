"
I am the vocabulary of SHACL, the W3C standard to check graphs.

	LDShacl iri: #targetClass
"
Class {
	#name : 'LDShacl',
	#superclass : 'LDVocabulary',
	#category : 'RDF-SHACL-Shapes',
	#package : 'RDF-SHACL',
	#tag : 'Shapes'
}

{ #category : 'accessing' }
LDShacl class >> prefix [

	^ 'http://www.w3.org/ns/shacl#'
]
