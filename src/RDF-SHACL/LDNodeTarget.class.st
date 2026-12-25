"
I am the target of one node: sh:targetNode. The node can also be a literal, and the graph need not know it.
"
Class {
	#name : 'LDNodeTarget',
	#superclass : 'LDTarget',
	#category : 'RDF-SHACL-Shapes',
	#package : 'RDF-SHACL',
	#tag : 'Shapes'
}

{ #category : 'accessing' }
LDNodeTarget class >> parameter [

	^ #targetNode
]

{ #category : 'checking' }
LDNodeTarget >> nodesIn: anLDValidation do: aBlock [

	aBlock value: value
]
