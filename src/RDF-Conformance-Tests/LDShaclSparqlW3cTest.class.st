"
I am the suite of the W3C for the rules of SHACL that are written in SPARQL. LDTestGenerator wrote my test methods from the manifest.

One test, nodeValidator-001, is in the directory and in no manifest. I run it, too.
"
Class {
	#name : 'LDShaclSparqlW3cTest',
	#superclass : 'LDShaclW3cTest',
	#category : 'RDF-Conformance-Tests-SHACL',
	#package : 'RDF-Conformance-Tests',
	#tag : 'SHACL'
}

{ #category : 'accessing' }
LDShaclSparqlW3cTest class >> manifest [

	^ LDManifest at: self manifestPath with: #( 'data-shapes/tests/sparql/component/nodeValidator-001.ttl' )
]

{ #category : 'accessing' }
LDShaclSparqlW3cTest class >> manifestPath [

	^ 'data-shapes/tests/sparql/manifest.ttl'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testComponentNodeValidator001 [

	self runTestNamed: 'component/nodeValidator-001'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testComponentOptional001 [

	self runTestNamed: 'component/optional-001'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testComponentPropertyValidatorSelect001 [

	self runTestNamed: 'component/propertyValidator-select-001'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testComponentValidator001 [

	self runTestNamed: 'component/validator-001'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testNodePrefixes001 [

	self runTestNamed: 'node/prefixes-001'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testNodeSparql001 [

	self runTestNamed: 'node/sparql-001'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testNodeSparql002 [

	self runTestNamed: 'node/sparql-002'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testNodeSparql003 [

	self runTestNamed: 'node/sparql-003'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPreBindingPreBinding001 [

	self runTestNamed: 'pre-binding/pre-binding-001'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPreBindingPreBinding002 [

	self runTestNamed: 'pre-binding/pre-binding-002'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPreBindingPreBinding003 [

	self runTestNamed: 'pre-binding/pre-binding-003'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPreBindingPreBinding004 [

	self runTestNamed: 'pre-binding/pre-binding-004'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPreBindingPreBinding005 [

	self runTestNamed: 'pre-binding/pre-binding-005'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPreBindingPreBinding006 [

	self runTestNamed: 'pre-binding/pre-binding-006'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPreBindingPreBinding007 [

	self runTestNamed: 'pre-binding/pre-binding-007'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPreBindingShapesGraph001 [

	self runTestNamed: 'pre-binding/shapesGraph-001'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPreBindingUnsupportedSparql001 [

	self runTestNamed: 'pre-binding/unsupported-sparql-001'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPreBindingUnsupportedSparql002 [

	self runTestNamed: 'pre-binding/unsupported-sparql-002'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPreBindingUnsupportedSparql003 [

	self runTestNamed: 'pre-binding/unsupported-sparql-003'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPreBindingUnsupportedSparql004 [

	self runTestNamed: 'pre-binding/unsupported-sparql-004'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPreBindingUnsupportedSparql005 [

	self runTestNamed: 'pre-binding/unsupported-sparql-005'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPreBindingUnsupportedSparql006 [

	self runTestNamed: 'pre-binding/unsupported-sparql-006'
]

{ #category : 'generated tests' }
LDShaclSparqlW3cTest >> testPropertySparql001 [

	self runTestNamed: 'property/sparql-001'
]
