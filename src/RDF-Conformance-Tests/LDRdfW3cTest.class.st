"
I run the tests of the formats of RDF 1.1. A test gives a file that must be read, one that must be refused with an LDSyntaxError, or one that must hold the same facts as another file in N-Triples or N-Quads.
"
Class {
	#name : 'LDRdfW3cTest',
	#superclass : 'LDW3cTest',
	#category : 'RDF-Conformance-Tests-Support',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Support'
}

{ #category : 'running' }
LDRdfW3cTest >> accept: anEntry [

	self readAction: anEntry
]

{ #category : 'running' }
LDRdfW3cTest >> actions [

	^ Dictionary newFrom: ((self class manifest entries collect: [ :each | each type ] as: Set) collect: [ :each |
				   each -> ((each endsWith: 'NegativeSyntax')
					    ifTrue: [ #refuse: ]
					    ifFalse: [
							    (each endsWith: 'PositiveSyntax')
								    ifTrue: [ #accept: ]
								    ifFalse: [ #compare: ] ]) ])
]

{ #category : 'running' }
LDRdfW3cTest >> compare: anEntry [

	self assert: (self readAction: anEntry) isSameAs: (LDManifest readInto: LDDataset new from: anEntry result value)
]

{ #category : 'running' }
LDRdfW3cTest >> readAction: anEntry [

	^ LDManifest readInto: LDDataset new from: anEntry action value
]

{ #category : 'running' }
LDRdfW3cTest >> refuse: anEntry [

	self should: [ self readAction: anEntry ] raise: LDSyntaxError
]
