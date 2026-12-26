"
I am a CONSTRUCT query. My answer is an LDGraph with the facts of my template, once for each solution. A blank node of the template is a new node for each solution. A fact without a value, or that is not allowed in a graph, is left out.
"
Class {
	#name : 'LDConstruct',
	#superclass : 'LDQuery',
	#instVars : [
		'template'
	],
	#category : 'RDF-SPARQL-Queries',
	#package : 'RDF-SPARQL',
	#tag : 'Queries'
}

{ #category : 'comparing' }
LDConstruct >> parts [

	^ super parts copyWith: template
]

{ #category : 'running' }
LDConstruct >> runIn: anExecution [

	| variables graph maker |
	graph := LDGraph new.
	graph prefixes addAll: prefixes.
	maker := LDFactMaker on: template.
	variables := maker variables.
	(self planFor: variables in: anExecution) solutionsDo: [ :row |
		maker
			valuesOf: row
			factsDo: [ :subject :predicate :object :name | graph addSubject: subject predicate: predicate object: object ] ].
	^ graph
]

{ #category : 'accessing' }
LDConstruct >> template [
	"The patterns of the facts to make. Each is an LDTriplePattern."

	^ template
]

{ #category : 'accessing' }
LDConstruct >> template: aCollection [

	template := aCollection asArray
]

{ #category : 'writing' }
LDConstruct >> writeHeadOn: aSparqlWriter [

	aSparqlWriter
		nextPutAll: 'CONSTRUCT ';
		writeGroup: (LDJoin of: template)
]
