"
I am the name of an XML element or attribute: a prefix, which can be empty, a local name, and the namespace that the prefix stands for at this place. The namespace is empty when there is none.
"
Class {
	#name : 'LDXmlName',
	#superclass : 'Object',
	#instVars : [
		'prefix',
		'local',
		'namespace'
	],
	#category : 'RDF-Formats-XML',
	#package : 'RDF-Formats',
	#tag : 'XML'
}

{ #category : 'comparing' }
LDXmlName >> <= aName [
	"The order of the canonical form of XML."

	| difference |
	difference := LDCharacters compare: namespace with: aName namespace.
	difference = 0 ifTrue: [ difference := LDCharacters compare: local with: aName local ].
	^ difference <= 0
]

{ #category : 'comparing' }
LDXmlName >> = anObject [
	"The prefix does not count."

	^ self class = anObject class and: [ local = anObject local and: [ namespace = anObject namespace ] ]
]

{ #category : 'comparing' }
LDXmlName >> hash [

	^ local hash bitXor: namespace hash
]

{ #category : 'accessing' }
LDXmlName >> iri [
	"RDF/XML makes an IRI from a name in this way."

	^ namespace , local
]

{ #category : 'testing' }
LDXmlName >> isLocal: aString in: aNamespace [

	^ local = aString and: [ namespace = aNamespace ]
]

{ #category : 'accessing' }
LDXmlName >> local [

	^ local
]

{ #category : 'accessing' }
LDXmlName >> namespace [

	^ namespace
]

{ #category : 'accessing' }
LDXmlName >> prefix [

	^ prefix
]

{ #category : 'printing' }
LDXmlName >> printOn: aStream [

	aStream nextPutAll: self written
]

{ #category : 'initialization' }
LDXmlName >> setPrefix: aString local: otherString namespace: anIri [

	prefix := aString.
	local := otherString.
	namespace := anIri
]

{ #category : 'accessing' }
LDXmlName >> written [

	^ prefix isEmpty
		  ifTrue: [ local ]
		  ifFalse: [ prefix , ':' , local ]
]
