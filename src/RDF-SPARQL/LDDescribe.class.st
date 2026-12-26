"
I am a DESCRIBE query. The standard leaves the answer open. Mine is an LDGraph with all facts whose subject is a described node, and then the facts about each blank node that these facts lead to. Their name is concise bounded description.

My nodes are terms and variables, or nil for DESCRIBE *.
"
Class {
	#name : 'LDDescribe',
	#superclass : 'LDQuery',
	#instVars : [
		'nodes'
	],
	#category : 'RDF-SPARQL-Queries',
	#package : 'RDF-SPARQL',
	#tag : 'Queries'
}

{ #category : 'running' }
LDDescribe >> describe: aTerm from: aDataset into: aGraph seen: aSet [
	"Add the facts that begin at the term, and those that begin at the blank nodes which these lead to."

	| waiting |
	(aSet includes: aTerm) ifTrue: [ ^ self ].
	aSet add: aTerm.
	waiting := OrderedCollection with: aTerm.
	[ waiting isEmpty ] whileFalse: [
			aDataset defaultGraph
				matchSubject: waiting removeFirst
				predicate: nil
				object: nil
				do: [ :subject :predicate :object |
						aGraph addSubject: subject predicate: predicate object: object.
						(object isBlankNode and: [ (aSet includes: object) not ]) ifTrue: [
								aSet add: object.
								waiting add: object ] ] ]
]

{ #category : 'accessing' }
LDDescribe >> nodes [
	"The terms and variables to describe, or nil for all variables."

	^ nodes
]

{ #category : 'accessing' }
LDDescribe >> nodes: aCollectionOrNil [

	nodes := aCollectionOrNil
]

{ #category : 'comparing' }
LDDescribe >> parts [

	^ super parts copyWith: nodes
]

{ #category : 'running' }
LDDescribe >> runIn: anExecution [

	| graph described variables |
	graph := LDGraph new.
	graph prefixes addAll: prefixes.
	described := Set new.
	variables := nodes ifNil: [ self visibleVariables ] ifNotNil: [ nodes select: [ :each | each isVariable ] ].
	nodes ifNotNil: [
			nodes do: [ :each |
					each isVariable ifFalse: [
							self
								describe: each
								from: anExecution dataset
								into: graph
								seen: described ] ] ].
	variables ifEmpty: [ ^ graph ].
	(self planFor: variables in: anExecution) solutionsDo: [ :row |
			row do: [ :each |
					each ifNotNil: [
							self
								describe: each
								from: anExecution dataset
								into: graph
								seen: described ] ] ].
	^ graph
]

{ #category : 'writing' }
LDDescribe >> writeHeadOn: aSparqlWriter [

	aSparqlWriter nextPutAll: 'DESCRIBE'.
	nodes ifNil: [ ^ aSparqlWriter nextPutAll: ' *' ].
	nodes do: [ :each |
			aSparqlWriter
				nextPutAll: ' ';
				writeNode: each ]
]
