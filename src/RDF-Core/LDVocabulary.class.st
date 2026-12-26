"
I am the superclass of the vocabularies that this project uses itself: LDRdf, LDRdfs, LDXsd and others. Each name of a vocabulary is a message to the class, which answers always the same IRI.

	LDRdf type.
	LDXsd integer

For a vocabulary of your own, use an LDNamespace.
"
Class {
	#name : 'LDVocabulary',
	#superclass : 'Object',
	#classInstVars : [
		'iris'
	],
	#category : 'RDF-Core-Terms',
	#package : 'RDF-Core',
	#tag : 'Terms'
}

{ #category : 'accessing' }
LDVocabulary class >> iri: aName [
	"Always the same IRI for the same name."

	iris ifNil: [ iris := Dictionary new ].
	^ iris at: aName ifAbsentPut: [ LDIri unchecked: self prefix , aName ]
]

{ #category : 'accessing' }
LDVocabulary class >> prefix [
	"The common beginning of my IRIs."

	^ self subclassResponsibility
]
