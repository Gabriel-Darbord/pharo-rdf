"
I run the seven tests of RDF/XML that the W3C has turned into comments in its manifest. Their files are still there. They pass, and with them all 173 tests that the manifest describes are run.
"
Class {
	#name : 'LDRdfXmlDisabledW3cTest',
	#superclass : 'TestCase',
	#category : 'RDF-Conformance-Tests-Formats',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Formats'
}

{ #category : 'asserting' }
LDRdfXmlDisabledW3cTest >> assertFacts: aName [

	self assert: ((self read: aName , '.rdf') isIsomorphicTo: (self read: aName , '.nt'))
]

{ #category : 'asserting' }
LDRdfXmlDisabledW3cTest >> read: aName [

	^ LDManifest readGraph: (LDManifest addressOf: 'rdf-tests/rdf/rdf11/rdf-xml/' , aName)
]

{ #category : 'tests' }
LDRdfXmlDisabledW3cTest >> testEmptyPropertyElementsError003 [

	self should: [ self read: 'rdfms-empty-property-elements/error003.rdf' ] raise: LDSyntaxError
]

{ #category : 'tests' }
LDRdfXmlDisabledW3cTest >> testEmptyPropertyElementsTest003 [

	self assertFacts: 'rdfms-empty-property-elements/test003'
]

{ #category : 'tests' }
LDRdfXmlDisabledW3cTest >> testEmptyPropertyElementsTest009 [

	self assertFacts: 'rdfms-empty-property-elements/test009'
]

{ #category : 'tests' }
LDRdfXmlDisabledW3cTest >> testXmlLiteralNamespacesTest001 [

	self assertFacts: 'rdfms-xml-literal-namespaces/test001'
]

{ #category : 'tests' }
LDRdfXmlDisabledW3cTest >> testXmlLiteralNamespacesTest002 [

	self assertFacts: 'rdfms-xml-literal-namespaces/test002'
]

{ #category : 'tests' }
LDRdfXmlDisabledW3cTest >> testXmllangTest001 [

	self assertFacts: 'rdfms-xmllang/test001'
]

{ #category : 'tests' }
LDRdfXmlDisabledW3cTest >> testXmllangTest002 [

	self assertFacts: 'rdfms-xmllang/test002'
]
