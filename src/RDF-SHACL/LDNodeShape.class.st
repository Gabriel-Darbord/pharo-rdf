"
I am a shape for a node itself. My rules look at one value, the node.
"
Class {
	#name : 'LDNodeShape',
	#superclass : 'LDShape',
	#category : 'RDF-SHACL-Shapes',
	#package : 'RDF-SHACL',
	#tag : 'Shapes'
}

{ #category : 'x' }
LDNodeShape >> valuesOf: aNode in: aGraph [

	^ { aNode }
]
