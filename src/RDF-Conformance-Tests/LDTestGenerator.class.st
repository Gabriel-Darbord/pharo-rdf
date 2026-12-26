"
I write the test methods of the suites of the W3C from their manifests: one method for each entry.

	LDTestGenerator generateAll

I compile only the methods that are new or changed, and remove those whose entry is gone. Run me after scripts/update-w3c-tests.sh has brought other files.
"
Class {
	#name : 'LDTestGenerator',
	#superclass : 'Object',
	#instVars : [
		'testClass'
	],
	#category : 'RDF-Conformance-Tests-Support',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Support'
}

{ #category : 'instance creation' }
LDTestGenerator class >> for: aTestClass [

	^ self basicNew setTestClass: aTestClass
]

{ #category : 'generating' }
LDTestGenerator class >> generateAll [

	<script>
	LDManifest forgetAll.
	LDW3cTest suites do: [ :each | (self for: each) generate ]
]

{ #category : 'generating' }
LDTestGenerator >> generate [

	| sources |
	sources := self sources.
	(testClass selectorsInProtocol: self protocol) do: [ :each | sources at: each ifAbsent: [ testClass removeSelector: each ] ].
	sources keysAndValuesDo: [ :selector :source |
			(testClass includesSelector: selector) ifFalse: [ testClass compile: source classified: self protocol ].
			(testClass >> selector) sourceCode = source ifFalse: [ testClass compile: source classified: self protocol ] ]
]

{ #category : 'accessing' }
LDTestGenerator >> protocol [

	^ 'generated tests'
]

{ #category : 'private' }
LDTestGenerator >> selectorFor: aName [

	^ (String streamContents: [ :stream |
			   | startsWord |
			   stream nextPutAll: 'test'.
			   startsWord := true.
			   aName do: [ :each |
					   each isAlphaNumeric ifTrue: [
							   stream nextPut: (startsWord
									    ifTrue: [ each asUppercase ]
									    ifFalse: [ each ]) ].
					   startsWord := each isAlphaNumeric not ] ]) asSymbol
]

{ #category : 'initialization' }
LDTestGenerator >> setTestClass: aClass [

	testClass := aClass
]

{ #category : 'private' }
LDTestGenerator >> sourceFor: aName selector: aSelector [

	^ String streamContents: [ :stream |
			  stream
				  nextPutAll: aSelector;
				  cr;
				  cr;
				  tab;
				  nextPutAll: 'self runTestNamed: ';
				  print: aName ]
]

{ #category : 'accessing' }
LDTestGenerator >> sources [
	"The source of each test method, by selector. Two names that give the same selector get a number."

	| sources |
	sources := OrderedDictionary new.
	testClass manifest entries do: [ :each |
			| selector number |
			selector := self selectorFor: each name.
			number := 1.
			[ sources includesKey: selector ] whileTrue: [
					number := number + 1.
					selector := ((self selectorFor: each name) , 'Again' , number printString) asSymbol ].
			sources at: selector put: (self sourceFor: each name selector: selector) ].
	^ sources
]
