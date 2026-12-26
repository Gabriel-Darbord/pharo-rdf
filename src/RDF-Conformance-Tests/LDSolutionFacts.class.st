"
I write solutions of a query as a graph, with a blank node for each solution. So two answers are the same when their graphs are, whatever the order of the solutions and the names of the blank nodes.

	LDSolutionFacts of: (LDGraph new query: 'SELECT ?a { VALUES ?a { 1 2 } }')
"
Class {
	#name : 'LDSolutionFacts',
	#superclass : 'Object',
	#category : 'RDF-Conformance-Tests-Support',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Support'
}

{ #category : 'private' }
LDSolutionFacts class >> comparableTerm: aTerm [
	"A number in its usual form: a sum can be written as 6 or as 6.0."

	^ (aTerm isNumeric and: [ aTerm value isNotNil ])
		  ifTrue: [ LDLiteral lexical: (aTerm type lexicalOf: aTerm value) datatype: aTerm datatype ]
		  ifFalse: [ aTerm ]
]

{ #category : 'instance creation' }
LDSolutionFacts class >> of: solutions [
	"The solutions are an LDSolutions, or any collection of LDSolution."

	| graph |
	graph := LDGraph new.
	solutions do: [ :each |
			| node |
			node := LDBlankNode new.
			graph addSubject: node predicate: LDRdf type object: (LDIri from: 'urn:solution').
			each keysAndValuesDo: [ :variable :term |
				graph addSubject: node predicate: (LDIri from: 'urn:variable:' , variable) object: (self comparableTerm: term) ] ].
	^ graph
]

{ #category : 'instance creation' }
LDSolutionFacts class >> withUsualNumbers: aGraph [
	"A copy of the graph in which each number has its usual form. A library may write 1.0e0 as 1.0."

	| graph |
	graph := LDGraph new.
	aGraph
		matchSubject: nil
		predicate: nil
		object: nil
		do: [ :subject :predicate :object | graph addSubject: subject predicate: predicate object: (self comparableTerm: object) ].
	^ graph
]
