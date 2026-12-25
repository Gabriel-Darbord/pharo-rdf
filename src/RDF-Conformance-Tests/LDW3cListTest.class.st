"
I check the suites of the W3C as a whole: no test of a manifest is missing, and the lists of skipped tests are true.
"
Class {
	#name : 'LDW3cListTest',
	#superclass : 'TestCase',
	#category : 'RDF-Conformance-Tests-Support',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Support'
}

{ #category : 'accessing' }
LDW3cListTest >> expectedSizes [
	"The number of tests in each manifest, counted without this project."

	^ {
		  (LDTurtleW3cTest -> 313).
		  (LDTriGW3cTest -> 357).
		  (LDNTriplesW3cTest -> 70).
		  (LDNQuadsW3cTest -> 87).
		  (LDRdfXmlW3cTest -> 166).
		  (LDSparql10W3cTest -> 485).
		  (LDSparql11QueryW3cTest -> 353).
		  (LDSparql11ResultsW3cTest -> 11).
		  (LDSparql11FederatedW3cTest -> 10).
		  (LDSparql11UpdateW3cTest -> 157).
		  (LDShaclCoreW3cTest -> 98).
		  (LDShaclSparqlW3cTest -> 23) }
]

{ #category : 'tests' }
LDW3cListTest >> testEachEntryHasItsMethod [

	LDW3cTest suites do: [ :each |
			| generator |
			generator := LDTestGenerator for: each.
			self assertCollection: (each selectorsInProtocol: generator protocol) hasSameElements: generator sources keys.
			generator sources keysAndValuesDo: [ :selector :source | self assert: (each >> selector) sourceCode equals: source ] ]
]

{ #category : 'tests' }
LDW3cListTest >> testEachSuiteHasItsNumberOfTests [

	self assertCollection: (self expectedSizes collect: [ :each | each key ]) hasSameElements: LDW3cTest suites.
	self expectedSizes do: [ :each | self assert: each key manifest entries size equals: each value ]
]

{ #category : 'tests' }
LDW3cListTest >> testSkippedTestsStillFail [
	"A test that passes now must leave the list."

	LDW3cTest suites do: [ :suite |
			suite skippedTests keysDo: [ :name |
					| entry |
					entry := suite manifest entryNamed: name.
					self should: [ suite new runEntry: entry ] raise: Error , TestFailure ] ]
]
