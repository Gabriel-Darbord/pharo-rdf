"
I run the tests of the formats for results of SPARQL 1.1.
"
Class {
	#name : 'LDSparql11ResultsW3cTest',
	#superclass : 'LDSparqlW3cTest',
	#category : 'RDF-Conformance-Tests-SPARQL',
	#package : 'RDF-Conformance-Tests',
	#tag : 'SPARQL'
}

{ #category : 'accessing' }
LDSparql11ResultsW3cTest class >> manifestPath [

	^ 'rdf-tests/sparql/sparql11/manifest-sparql11-results.ttl'
]

{ #category : 'generated tests' }
LDSparql11ResultsW3cTest >> testCsvTsvResCsv01 [

	self runTestNamed: 'csv-tsv-res/csv01'
]

{ #category : 'generated tests' }
LDSparql11ResultsW3cTest >> testCsvTsvResCsv02 [

	self runTestNamed: 'csv-tsv-res/csv02'
]

{ #category : 'generated tests' }
LDSparql11ResultsW3cTest >> testCsvTsvResCsv03 [

	self runTestNamed: 'csv-tsv-res/csv03'
]

{ #category : 'generated tests' }
LDSparql11ResultsW3cTest >> testCsvTsvResCsv04 [

	self runTestNamed: 'csv-tsv-res/csv04'
]

{ #category : 'generated tests' }
LDSparql11ResultsW3cTest >> testCsvTsvResTsv01 [

	self runTestNamed: 'csv-tsv-res/tsv01'
]

{ #category : 'generated tests' }
LDSparql11ResultsW3cTest >> testCsvTsvResTsv02 [

	self runTestNamed: 'csv-tsv-res/tsv02'
]

{ #category : 'generated tests' }
LDSparql11ResultsW3cTest >> testCsvTsvResTsv03 [

	self runTestNamed: 'csv-tsv-res/tsv03'
]

{ #category : 'generated tests' }
LDSparql11ResultsW3cTest >> testJsonResJsonres01 [

	self runTestNamed: 'json-res/jsonres01'
]

{ #category : 'generated tests' }
LDSparql11ResultsW3cTest >> testJsonResJsonres02 [

	self runTestNamed: 'json-res/jsonres02'
]

{ #category : 'generated tests' }
LDSparql11ResultsW3cTest >> testJsonResJsonres03 [

	self runTestNamed: 'json-res/jsonres03'
]

{ #category : 'generated tests' }
LDSparql11ResultsW3cTest >> testJsonResJsonres04 [

	self runTestNamed: 'json-res/jsonres04'
]
