"
I am one manifest.ttl of the W3C: a file that lists tests, in an order, with the files that each one needs. My entries are those of my file, then those of the files that it includes.

	(LDManifest at: 'rdf-tests/rdf/rdf11/rdf-turtle/manifest.ttl') entries size

I read the file with LDTurtleReader. A path starts at tests/w3c. The files of a test have the address that they have on the web, and #fileOf: tells which file on the disk that is.
"
Class {
	#name : 'LDManifest',
	#superclass : 'Object',
	#instVars : [
		'graph',
		'path',
		'suite',
		'entries',
		'others'
	],
	#classInstVars : [
		'all'
	],
	#category : 'RDF-Conformance-Tests-Support',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Support'
}

{ #category : 'accessing' }
LDManifest class >> addressOf: aPath [

	self addresses do: [ :each | (aPath beginsWith: each key) ifTrue: [ ^ each value , (aPath allButFirst: each key size) ] ].
	^ self error: aPath , ' is in no directory of the tests'
]

{ #category : 'accessing' }
LDManifest class >> addresses [
	"The directories of the tests in tests/w3c, and the address that each one has on the web."

	^ {
		  ('rdf-tests/' -> 'https://w3c.github.io/rdf-tests/').
		  ('data-shapes/tests/' -> 'https://w3c.github.io/data-shapes/data-shapes-test-suite/tests/') }
]

{ #category : 'accessing' }
LDManifest class >> at: aPath [

	^ self at: aPath with: #(  )
]

{ #category : 'accessing' }
LDManifest class >> at: aPath with: otherPaths [
	"A manifest is read once. The other paths are files with tests that no manifest names."

	all ifNil: [ all := Dictionary new ].
	^ all at: aPath ifAbsentPut: [
			  self basicNew
				  setPath: aPath suite: nil;
				  setOthers: otherPaths ]
]

{ #category : 'accessing' }
LDManifest class >> contentsAt: anAddress [

	^ (self fileAt: (self pathOf: anAddress)) binaryReadStreamDo: [ :stream | stream upToEnd ]
]

{ #category : 'accessing' }
LDManifest class >> fileAt: aPath [

	^ LDRepository fileAt: 'tests/w3c/' , aPath
]

{ #category : 'instance creation' }
LDManifest class >> forgetAll [

	all := nil
]

{ #category : 'accessing' }
LDManifest class >> pathOf: anAddress [

	| address |
	address := anAddress copyUpTo: $#.
	self addresses do: [ :each |
		(address beginsWith: each value) ifTrue: [ ^ each key , (address allButFirst: each value size) urlDecoded ] ].
	^ self error: anAddress , ' is no address of the tests'
]

{ #category : 'accessing' }
LDManifest class >> readGraph: anAddress [

	^ self readInto: LDGraph new from: anAddress
]

{ #category : 'accessing' }
LDManifest class >> readInto: aGraphOrDataset from: anAddress [
	"Read the file as its name says. Its base is its address on the web."

	| path |
	path := self pathOf: anAddress.
	^ (self fileAt: path) binaryReadStreamDo: [ :stream |
		  (LDFormat forFileName: path) read: stream into: aGraphOrDataset base: anAddress ]
]

{ #category : 'accessing' }
LDManifest class >> term: aName [

	^ LDIri from: 'http://www.w3.org/2001/sw/DataAccess/tests/test-manifest#' , aName
]

{ #category : 'accessing' }
LDManifest >> address [

	^ self class addressOf: path
]

{ #category : 'accessing' }
LDManifest >> directory [
	"The path of my directory from that of the first manifest. It ends with a slash, unless it is empty."

	^ self directoryPath allButFirst: suite directoryPath size
]

{ #category : 'accessing' }
LDManifest >> directoryPath [

	^ path first: (path lastIndexOf: $/)
]

{ #category : 'accessing' }
LDManifest >> entries [

	^ entries ifNil: [ entries := self findEntries ]
]

{ #category : 'accessing' }
LDManifest >> entryNamed: aName [

	^ self entries detect: [ :each | each name = aName ] ifNone: [ self error: path , ' has no test ' , aName ]
]

{ #category : 'private' }
LDManifest >> findEntries [
	"First the tests of the list, and then those that the file describes without a place in the list."

	| found listed |
	found := OrderedCollection new.
	listed := Set new.
	self listsAt: 'entries' do: [ :each |
			listed add: each.
			found add: (LDManifestEntry on: each in: self) ].
	graph
		matchSubject: nil
		predicate: (self class term: 'action')
		object: nil
		do: [ :subject :predicate :object | (listed includes: subject) ifFalse: [ found add: (LDManifestEntry on: subject in: self) ] ].
	self listsAt: 'include' do: [ :each | found addAll: (self included: (self class pathOf: each value)) entries ].
	others do: [ :each | found addAll: (self included: each) entries ].
	^ found
]

{ #category : 'accessing' }
LDManifest >> graph [

	^ graph
]

{ #category : 'private' }
LDManifest >> included: aPath [

	^ self class basicNew setPath: aPath suite: suite
]

{ #category : 'private' }
LDManifest >> listsAt: aName do: aBlock [
	"The manifest can be a blank node in its own file, so I do not look at the subject. SHACL names each included file in a fact of its own, the others give one list."

	graph
		matchSubject: nil
		predicate: (self class term: aName)
		object: nil
		do: [ :subject :predicate :object |
				object = LDRdf nil ifFalse: [
						(graph countSubject: object predicate: LDRdf first object: nil) = 0
							ifTrue: [ aBlock value: object ]
							ifFalse: [ (graph list: object) do: aBlock ] ] ]
]

{ #category : 'accessing' }
LDManifest >> path [

	^ path
]

{ #category : 'printing' }
LDManifest >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		nextPutAll: path;
		nextPut: $)
]

{ #category : 'initialization' }
LDManifest >> setOthers: aCollection [

	others := aCollection
]

{ #category : 'initialization' }
LDManifest >> setPath: aPath suite: aManifestOrNil [

	path := aPath.
	suite := aManifestOrNil ifNil: [ self ].
	others := #(  ).
	graph := self class readGraph: self address
]
