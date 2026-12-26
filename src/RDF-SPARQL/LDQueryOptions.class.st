"
I hold what a program gives to a query besides the facts.

- #bind:to: gives a variable its value before the query runs. No text of the program is put in the query.
- #at:define: adds a function with an IRI.
- #fetchGraphsWith: allows LOAD, and FROM with a graph that is not in the dataset. The block takes the LDIri and answers an LDGraph.
- #serveWith: allows SERVICE. The block takes the LDIri of the server and an LDSelect, and answers LDSolutions.
- #moment: and #random: make a run the same each time.

No query opens a connection. Without these blocks, LOAD and SERVICE signal an LDError.

	| options |
	options := LDQueryOptions new
		           bind: #name to: 'Ada';
		           yourself.
	(LDQuery fromString: 'SELECT ?who { ?who <http://xmlns.com/foaf/0.1/name> ?name }') runOn: LDGraph new options: options
"
Class {
	#name : 'LDQueryOptions',
	#superclass : 'Object',
	#instVars : [
		'functions',
		'bindings',
		'graphBlock',
		'serviceBlock',
		'moment',
		'random'
	],
	#category : 'RDF-SPARQL-Evaluation',
	#package : 'RDF-SPARQL',
	#tag : 'Evaluation'
}

{ #category : 'accessing' }
LDQueryOptions >> at: anIri define: aBlock [
	"Add a function. The block takes one term for each argument. It answers a term, an object that has a term, or nil for an error."

	functions at: anIri asIri put: aBlock
]

{ #category : 'accessing' }
LDQueryOptions >> bind: aName to: anObject [
	"The variable has this value from the beginning, in the whole query. The name is a symbol or a string, and the object becomes a term."

	bindings at: aName asSymbol asSparqlNode put: anObject asRdfTerm
]

{ #category : 'accessing' }
LDQueryOptions >> bindings [

	^ bindings
]

{ #category : 'fetching' }
LDQueryOptions >> fetchGraphsWith: aBlock [
	"The block takes an LDIri and answers an LDGraph."

	graphBlock := aBlock
]

{ #category : 'fetching' }
LDQueryOptions >> fetchesGraphs [

	^ graphBlock isNotNil
]

{ #category : 'accessing' }
LDQueryOptions >> functionNamed: anIri [

	^ functions at: anIri ifAbsent: [ nil ]
]

{ #category : 'fetching' }
LDQueryOptions >> graphAt: anIri [

	graphBlock ifNil: [
			LDError
				signal: 'The graph <{1}> is not in the dataset, and no block can fetch it. See LDQueryOptions>>#fetchGraphsWith:.'
				format: { anIri value } ].
	^ graphBlock value: anIri
]

{ #category : 'initialization' }
LDQueryOptions >> initialize [

	super initialize.
	functions := Dictionary new.
	bindings := Dictionary new
]

{ #category : 'accessing' }
LDQueryOptions >> moment [

	^ moment
]

{ #category : 'accessing' }
LDQueryOptions >> moment: aDateAndTime [
	"What the function NOW answers."

	moment := aDateAndTime
]

{ #category : 'copying' }
LDQueryOptions >> postCopy [

	super postCopy.
	functions := functions copy.
	bindings := bindings copy
]

{ #category : 'accessing' }
LDQueryOptions >> random [

	^ random
]

{ #category : 'accessing' }
LDQueryOptions >> random: aRandom [
	"The generator for the function RAND."

	random := aRandom
]

{ #category : 'fetching' }
LDQueryOptions >> serveWith: aBlock [
	"The block takes the LDIri of a server and an LDSelect, and answers LDSolutions."

	serviceBlock := aBlock
]

{ #category : 'fetching' }
LDQueryOptions >> solutionsOf: aSelect at: anIriOrNil [

	(anIriOrNil isNotNil and: [ anIriOrNil isIri ]) ifFalse: [ LDError signal: 'The name after SERVICE has no IRI as its value.' ].
	serviceBlock ifNil: [
			LDError
				signal: 'The query asks the server <{1}>, and no block can do it. See LDQueryOptions>>#serveWith:.'
				format: { anIriOrNil value } ].
	^ serviceBlock value: anIriOrNil value: aSelect
]
