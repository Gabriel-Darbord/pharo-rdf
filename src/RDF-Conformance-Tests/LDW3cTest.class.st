"
I run one test of the W3C. My subclasses have a method for each test of a manifest. LDTestGenerator wrote these methods, so do not change them by hand.

Each method names its entry of the manifest. The type of the entry says what to do: my subclass says it in #actions, from the name of the type to the selector.

A test that this project does not pass is in the list #skippedTests of its class, with the reason. It is skipped, so the list is seen when the tests run, and LDW3cListTest tells when a test in it has begun to pass.
"
Class {
	#name : 'LDW3cTest',
	#superclass : 'TestCase',
	#category : 'RDF-Conformance-Tests-Support',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Support'
}

{ #category : 'testing' }
LDW3cTest class >> isAbstract [

	^ self manifestPath isNil
]

{ #category : 'private' }
LDW3cTest class >> isSuite [

	^ self isAbstract not
]

{ #category : 'accessing' }
LDW3cTest class >> manifest [

	^ LDManifest at: self manifestPath
]

{ #category : 'accessing' }
LDW3cTest class >> manifestPath [
	"The path in tests/w3c of the manifest that lists my tests. Nil says that I am abstract."

	^ nil
]

{ #category : 'accessing' }
LDW3cTest class >> skippedTests [
	"The tests this project does not pass, by name, and the reason for each."

	^ Dictionary new
]

{ #category : 'accessing' }
LDW3cTest class >> suites [

	^ (LDW3cTest allSubclasses reject: [ :each | each isAbstract ]) sorted: [ :left :right | left name < right name ]
]

{ #category : 'running' }
LDW3cTest >> actions [
	"The name of a type of tests, and the selector that runs such a test."

	^ self subclassResponsibility
]

{ #category : 'asserting' }
LDW3cTest >> assert: aGraphOrDataset isSameAs: anotherGraphOrDataset [

	self
		assert: (aGraphOrDataset isIsomorphicTo: anotherGraphOrDataset)
		description: [ self differenceOf: aGraphOrDataset and: anotherGraphOrDataset ]
]

{ #category : 'private' }
LDW3cTest >> differenceOf: aGraphOrDataset and: anotherGraphOrDataset [

	^ String streamContents: [ :stream |
			  stream
				  nextPutAll: 'These are not the same facts. Found:';
				  cr.
			  LDFormat nQuads write: aGraphOrDataset on: stream.
			  stream
				  nextPutAll: 'Expected:';
				  cr.
			  LDFormat nQuads write: anotherGraphOrDataset on: stream ]
]

{ #category : 'running' }
LDW3cTest >> runEntry: anEntry [
	"The selector depends on the type that the manifest gives."

	self perform: (self actions at: anEntry type) with: anEntry
]

{ #category : 'running' }
LDW3cTest >> runTestNamed: aName [

	self class skippedTests at: aName ifPresent: [ :reason | ^ self skip: reason ].
	self runEntry: (self class manifest entryNamed: aName)
]
