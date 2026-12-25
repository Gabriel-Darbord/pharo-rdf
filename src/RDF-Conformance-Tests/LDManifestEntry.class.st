"
I am one test of a manifest: its name, its type, and the files it reads.

	((LDManifest at: 'rdf-tests/sparql/sparql11/manifest.ttl') entryNamed: 'bind/bind01') type

My name is the last part of my address, after the directory of my manifest.
"
Class {
	#name : 'LDManifestEntry',
	#superclass : 'Object',
	#instVars : [
		'manifest',
		'node',
		'name'
	],
	#category : 'RDF-Conformance-Tests-Support',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Support'
}

{ #category : 'instance creation' }
LDManifestEntry class >> on: aTerm in: aManifest [

	^ self basicNew setNode: (aManifest graph node: aTerm) manifest: aManifest
]

{ #category : 'accessing' }
LDManifestEntry >> action [

	^ self at: 'action'
]

{ #category : 'accessing' }
LDManifestEntry >> at: aName [

	^ node at: (LDIri from: 'http://www.w3.org/2001/sw/DataAccess/tests/test-manifest#' , aName)
]

{ #category : 'testing' }
LDManifestEntry >> has: aName [

	^ (node allAt: (LDIri from: 'http://www.w3.org/2001/sw/DataAccess/tests/test-manifest#' , aName)) isNotEmpty
]

{ #category : 'accessing' }
LDManifestEntry >> manifest [

	^ manifest
]

{ #category : 'accessing' }
LDManifestEntry >> name [

	^ name ifNil: [ name := manifest directory , node term localName ]
]

{ #category : 'accessing' }
LDManifestEntry >> node [

	^ node
]

{ #category : 'printing' }
LDManifestEntry >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		nextPutAll: self name;
		nextPut: $)
]

{ #category : 'accessing' }
LDManifestEntry >> result [

	^ self at: 'result'
]

{ #category : 'initialization' }
LDManifestEntry >> setNode: aNode manifest: aManifest [

	node := aNode.
	manifest := aManifest
]

{ #category : 'accessing' }
LDManifestEntry >> type [
	"The name of my type, without its namespace."

	^ (node at: LDRdf type) localName
]
