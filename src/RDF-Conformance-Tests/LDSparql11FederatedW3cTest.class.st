"
I run the tests of SPARQL 1.1 for SERVICE. No server answers: my query gets a block that runs each inner query over the facts that the test names for the address.
"
Class {
	#name : 'LDSparql11FederatedW3cTest',
	#superclass : 'LDSparqlW3cTest',
	#category : 'RDF-Conformance-Tests-SPARQL',
	#package : 'RDF-Conformance-Tests',
	#tag : 'SPARQL'
}

{ #category : 'accessing' }
LDSparql11FederatedW3cTest class >> manifestPath [

	^ 'rdf-tests/sparql/sparql11/manifest-sparql11-fed.ttl'
]

{ #category : 'private' }
LDSparql11FederatedW3cTest >> answerOf: anEntry [

	| query |
	query := self queryAt: (self partOf: anEntry named: 'query').
	^ query runOn: (self datasetOf: anEntry) options: (self optionsWithServices: (self servicesOf: anEntry))
]

{ #category : 'private' }
LDSparql11FederatedW3cTest >> optionsWithServices: aDictionary [
	"The inner query can ask another server."

	| options |
	options := self options.
	^ options
		  serveWith: [ :iri :query | query runOn: (aDictionary at: iri) options: options ];
		  yourself
]

{ #category : 'private' }
LDSparql11FederatedW3cTest >> servicesOf: anEntry [

	| graphs graph |
	graphs := Dictionary new.
	graph := anEntry manifest graph.
	(self partsOf: anEntry named: 'serviceData') do: [ :each |
			| data |
			data := (graph objectsOf: each predicate: (self queryTerm: 'data')) anyOne.
			graphs at: (graph objectsOf: each predicate: (self queryTerm: 'endpoint')) anyOne put: (LDManifest readGraph: data value) ].
	^ graphs
]

{ #category : 'generated tests' }
LDSparql11FederatedW3cTest >> testServiceService1 [

	self runTestNamed: 'service/service1'
]

{ #category : 'generated tests' }
LDSparql11FederatedW3cTest >> testServiceService2 [

	self runTestNamed: 'service/service2'
]

{ #category : 'generated tests' }
LDSparql11FederatedW3cTest >> testServiceService3 [

	self runTestNamed: 'service/service3'
]

{ #category : 'generated tests' }
LDSparql11FederatedW3cTest >> testServiceService4a [

	self runTestNamed: 'service/service4a'
]

{ #category : 'generated tests' }
LDSparql11FederatedW3cTest >> testServiceService5 [

	self runTestNamed: 'service/service5'
]

{ #category : 'generated tests' }
LDSparql11FederatedW3cTest >> testServiceService6 [

	self runTestNamed: 'service/service6'
]

{ #category : 'generated tests' }
LDSparql11FederatedW3cTest >> testServiceService7 [

	self runTestNamed: 'service/service7'
]

{ #category : 'generated tests' }
LDSparql11FederatedW3cTest >> testSyntaxFedTest1 [

	self runTestNamed: 'syntax-fed/test_1'
]

{ #category : 'generated tests' }
LDSparql11FederatedW3cTest >> testSyntaxFedTest2 [

	self runTestNamed: 'syntax-fed/test_2'
]

{ #category : 'generated tests' }
LDSparql11FederatedW3cTest >> testSyntaxFedTest3 [

	self runTestNamed: 'syntax-fed/test_3'
]
