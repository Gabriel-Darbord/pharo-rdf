"
I am the common beginning of the IRIs of a vocabulary. I make its IRIs.

	| foaf |
	foaf := LDNamespace on: 'http://xmlns.com/foaf/0.1/'.
	foaf / 'name'
"
Class {
	#name : 'LDNamespace',
	#superclass : 'Object',
	#instVars : [
		'value'
	],
	#category : 'RDF-Core-Terms',
	#package : 'RDF-Core',
	#tag : 'Terms'
}

{ #category : 'instance creation' }
LDNamespace class >> on: aString [

	^ self new setValue: aString
]

{ #category : 'accessing' }
LDNamespace >> / aName [
	"The IRI of the name in this vocabulary."

	^ LDIri from: value , aName
]

{ #category : 'converting' }
LDNamespace >> asNamespaceText [

	^ value
]

{ #category : 'printing' }
LDNamespace >> printOn: aStream [

	super printOn: aStream.
	aStream
		space;
		nextPutAll: value
]

{ #category : 'initialization' }
LDNamespace >> setValue: aString [

	value := aString
]

{ #category : 'accessing' }
LDNamespace >> value [

	^ value
]
