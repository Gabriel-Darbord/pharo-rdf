"
I run the tests of the W3C for SPARQL. My subclasses name the manifests.

A graph after FROM is a file of the tests, so I give the query a block that reads it. I compare solutions through graphs: each solution is a blank node with a fact for each value. So two answers are the same when only their blank nodes have other names.
"
Class {
	#name : 'LDSparqlW3cTest',
	#superclass : 'LDW3cTest',
	#category : 'RDF-Conformance-Tests-SPARQL',
	#package : 'RDF-Conformance-Tests',
	#tag : 'SPARQL'
}

{ #category : 'running' }
LDSparqlW3cTest >> accept: anEntry [
	"The text of the query, written again, is the same query."

	| query |
	query := self queryAt: anEntry action.
	self assert: (self read: query asSparql base: nil) equals: query
]

{ #category : 'running' }
LDSparqlW3cTest >> actions [

	^ Dictionary newFromPairs:
		  #( 'PositiveSyntaxTest' #accept: 'PositiveSyntaxTest11' #accept: 'NegativeSyntaxTest' #refuse: 'NegativeSyntaxTest11'
		     #refuse: 'QueryEvaluationTest' #compareAnswer: 'CSVResultFormatTest' #compareText: )
]

{ #category : 'private' }
LDSparqlW3cTest >> answerOf: anEntry [

	| query |
	query := self queryAt: (self partOf: anEntry named: 'query').
	^ query runOn: (self datasetOf: anEntry) options: self options
]

{ #category : 'asserting' }
LDSparqlW3cTest >> assertAnswer: anAnswer equals: expected for: anEntry [

	(expected isKindOf: LDSolutions) ifFalse: [
			(expected isKindOf: LDGraph) ifFalse: [ ^ self assert: anAnswer equals: expected ].
			^ self assert: anAnswer isSameAs: expected ].
	self assertCollection: anAnswer variables hasSameElements: expected variables.
	((anEntry has: 'resultCardinality') and: [ (anEntry at: 'resultCardinality') localName = 'LaxCardinality' ])
		ifTrue: [ self assert: (self factsOf: anAnswer asSet) isSameAs: (self factsOf: expected asSet) ]
		ifFalse: [ self assert: (self factsOf: anAnswer) isSameAs: (self factsOf: expected) ]
]

{ #category : 'private' }
LDSparqlW3cTest >> comparableTerm: aTerm [
	"A number in its usual form: a sum can be written as 6 or as 6.0."

	^ (aTerm isNumeric and: [ aTerm value isNotNil ])
		  ifTrue: [ LDLiteral lexical: (aTerm type lexicalOf: aTerm value) datatype: aTerm datatype ]
		  ifFalse: [ aTerm ]
]

{ #category : 'running' }
LDSparqlW3cTest >> compareAnswer: anEntry [

	self assertAnswer: (self answerOf: anEntry) equals: (LDAnswerReader readFrom: anEntry result value) for: anEntry
]

{ #category : 'running' }
LDSparqlW3cTest >> compareText: anEntry [
	"CSV does not say what the terms are, so I compare the lines. Their order and the names of blank nodes are free."

	| format expected |
	format := LDResultFormat forFileName: anEntry result value.
	expected := (LDManifest contentsAt: anEntry result value) utf8Decoded.
	self assertCollection: (self linesOf: (format stringOf: (self answerOf: anEntry))) hasSameElements: (self linesOf: expected)
]

{ #category : 'private' }
LDSparqlW3cTest >> datasetOf: anEntry [

	| dataset |
	dataset := LDDataset new.
	(self partsOf: anEntry named: 'data') do: [ :each | LDManifest readInto: dataset from: each value ].
	(self partsOf: anEntry named: 'graphData') do: [ :each | dataset graphNamed: each put: (LDManifest readGraph: each value) ].
	^ dataset
]

{ #category : 'private' }
LDSparqlW3cTest >> factsOf: solutions [
	"A graph with a blank node for each solution."

	| graph |
	graph := LDGraph new.
	solutions do: [ :each |
			| node |
			node := LDBlankNode new.
			graph addSubject: node predicate: LDRdf type object: (LDIri from: 'urn:solution').
			each keysAndValuesDo: [ :name :term |
				graph addSubject: node predicate: (LDIri from: 'urn:variable:' , name) object: (self comparableTerm: term) ] ].
	^ graph
]

{ #category : 'running' }
LDSparqlW3cTest >> linesOf: aString [
	"The name of a blank node is free."

	^ aString lines collect: [ :each | each copyWithRegex: '_\:\w+' matchesReplacedWith: '_:' ]
]

{ #category : 'private' }
LDSparqlW3cTest >> options [

	^ LDQueryOptions new
		  fetchGraphsWith: [ :iri | LDManifest readGraph: iri value ];
		  yourself
]

{ #category : 'private' }
LDSparqlW3cTest >> partOf: anEntry named: aName [

	^ (self partsOf: anEntry named: aName) anyOne
]

{ #category : 'private' }
LDSparqlW3cTest >> partsOf: anEntry named: aName [

	^ anEntry manifest graph objectsOf: anEntry action predicate: (self queryTerm: aName)
]

{ #category : 'private' }
LDSparqlW3cTest >> queryAt: anIri [

	^ self read: (LDManifest contentsAt: anIri value) utf8Decoded base: anIri value
]

{ #category : 'private' }
LDSparqlW3cTest >> queryTerm: aName [

	^ LDIri from: 'http://www.w3.org/2001/sw/DataAccess/tests/test-query#' , aName
]

{ #category : 'private' }
LDSparqlW3cTest >> read: aString base: aStringOrNil [

	^ LDQuery fromString: aString base: aStringOrNil
]

{ #category : 'running' }
LDSparqlW3cTest >> refuse: anEntry [

	self should: [ self queryAt: anEntry action ] raise: LDSyntaxError
]
