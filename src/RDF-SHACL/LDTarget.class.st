"
I say which nodes of a graph a shape is for. I am one of the four targets of the standard: sh:targetNode, sh:targetClass, sh:targetSubjectsOf and sh:targetObjectsOf.
"
Class {
	#name : 'LDTarget',
	#superclass : 'Object',
	#instVars : [
		'value'
	],
	#category : 'RDF-SHACL-Shapes',
	#package : 'RDF-SHACL',
	#tag : 'Shapes'
}

{ #category : 'instance creation' }
LDTarget class >> on: aTerm [

	^ self new setValue: aTerm
]

{ #category : 'accessing' }
LDTarget class >> parameter [
	"My name in the vocabulary of SHACL."

	^ self subclassResponsibility
]

{ #category : 'checking' }
LDTarget >> nodesIn: anLDValidation do: aBlock [
	"Give each node. One can come more than once."

	self subclassResponsibility
]

{ #category : 'initialization' }
LDTarget >> setValue: aTerm [

	value := aTerm
]

{ #category : 'accessing' }
LDTarget >> value [

	^ value
]
