"
I am a shape for the values that a path leads to from a node. My path is an LDPath.
"
Class {
	#name : 'LDPropertyShape',
	#superclass : 'LDShape',
	#instVars : [
		'path'
	],
	#category : 'RDF-SHACL-Shapes',
	#package : 'RDF-SHACL',
	#tag : 'Shapes'
}

{ #category : 'testing' }
LDPropertyShape >> isPropertyShape [

	^ true
]

{ #category : 'accessing' }
LDPropertyShape >> path [

	^ path
]

{ #category : 'initialization' }
LDPropertyShape >> setPath: anLDPath [

	path := anLDPath
]

{ #category : 'checking' }
LDPropertyShape >> valuesOf: aNode in: aGraph [

	^ (path valuesFrom: aNode in: aGraph) asSet
]
