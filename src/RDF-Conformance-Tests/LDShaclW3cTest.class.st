"
I run the tests of the W3C for SHACL. Each one checks a graph and compares the whole report with the one of the manifest, not only whether the graph conforms.

The standard lets each program choose its messages, so I compare a message only when the manifest has one.
"
Class {
	#name : 'LDShaclW3cTest',
	#superclass : 'LDW3cTest',
	#category : 'RDF-Conformance-Tests-SHACL',
	#package : 'RDF-Conformance-Tests',
	#tag : 'SHACL'
}

{ #category : 'testing' }
LDShaclW3cTest class >> isAbstract [

	^ self name = #LDShaclW3cTest
]

{ #category : 'running' }
LDShaclW3cTest >> actions [

	^ Dictionary with: #Validate -> #validate:
]

{ #category : 'private' }
LDShaclW3cTest >> belongsToReport: aPredicate [
	"Whether the facts about the object are in the report."

	(aPredicate = LDRdf first or: [ aPredicate = LDRdf rest ]) ifTrue: [ ^ true ].
	^ #( result resultPath inversePath alternativePath zeroOrMorePath oneOrMorePath zeroOrOnePath ) anySatisfy: [ :each |
		  aPredicate = (LDShacl iri: each) ]
]

{ #category : 'asserting' }
LDShaclW3cTest >> compare: anLDReport with: anEntry [
	"Both reports are put in what else the manifest says. So a blank node of the data must be in the same place in both."

	| expected found rest |
	expected := self reportAt: anEntry result in: anEntry manifest graph.
	found := anLDReport asGraph.
	self removeOwnMessagesOf: found notIn: expected.
	rest := (anEntry manifest graph triplesWithSubject: nil predicate: nil object: nil) reject: [ :each |
		        each object = anEntry result or: [ expected includes: each ] ].
	self
		assert: anLDReport conforms
		equals: (expected includesSubject: anEntry result predicate: (LDShacl iri: #conforms) object: true asRdfTerm).
	self assert: found size equals: expected size.
	expected addAll: rest.
	found addAll: rest.
	self assert: found isSameAs: expected
]

{ #category : 'asserting' }
LDShaclW3cTest >> explain: anLDFault [
	"The manifests do not have what this project adds to the standard, but each fault must be able to tell it."

	self denyEmpty: anLDFault explanation.
	self denyEmpty: anLDFault printString.
	(anLDFault value isNotNil and: [ anLDFault path isNotNil and: [ (anLDFault constraint isKindOf: LDQueryConstraint) not ] ])
		ifTrue: [ self denyEmpty: anLDFault facts ].
	anLDFault details do: [ :each | self explain: each ]
]

{ #category : 'private' }
LDShaclW3cTest >> graphAt: aName of: anEntry [
	"The file is often the manifest itself. Then its graph is taken as it is, so that a blank node of the report is the same as in the data."

	| address |
	address := ((anEntry manifest graph node: anEntry action) at: (self term: aName)) value.
	^ address = anEntry manifest address
		  ifTrue: [ anEntry manifest graph ]
		  ifFalse: [ LDManifest readGraph: address ]
]

{ #category : 'private' }
LDShaclW3cTest >> removeOwnMessagesOf: aGraph notIn: expected [

	| message |
	message := LDShacl iri: #resultMessage.
	(aGraph triplesWithSubject: nil predicate: message object: nil) do: [ :each |
			(expected triplesWithSubject: nil predicate: message object: each object) ifEmpty: [
				aGraph removeSubject: each subject predicate: message object: each object ] ]
]

{ #category : 'private' }
LDShaclW3cTest >> reportAt: aNode in: aGraph [
	"The facts of the report: those of its results and of their paths, but not those of the data."

	| found waiting |
	found := LDGraph new.
	waiting := OrderedCollection with: aNode.
	[ waiting isEmpty ] whileFalse: [
			(aGraph triplesWithSubject: waiting removeFirst predicate: nil object: nil) do: [ :each |
					(found includes: each) ifFalse: [
							found add: each.
							(each object isBlankNode and: [ self belongsToReport: each predicate ]) ifTrue: [ waiting add: each object ] ] ] ].
	^ found
]

{ #category : 'private' }
LDShaclW3cTest >> term: aName [

	^ LDIri from: 'http://www.w3.org/ns/shacl-test#' , aName
]

{ #category : 'running' }
LDShaclW3cTest >> validate: anEntry [
	"The result is a report, or sht:Failure when the graph of shapes must be refused."

	| data shapes report |
	data := self graphAt: 'dataGraph' of: anEntry.
	shapes := self graphAt: 'shapesGraph' of: anEntry.
	anEntry result = (self term: 'Failure') ifTrue: [ ^ self should: [ (LDShapes fromGraph: shapes) validate: data ] raise: LDError ].
	report := (LDShapes fromGraph: shapes) validate: data.
	self compare: report with: anEntry.
	report faults do: [ :each | self explain: each ]
]
