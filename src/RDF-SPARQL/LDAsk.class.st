"
I am an ASK query. My answer is true when there is a solution, and false when there is none.
"
Class {
	#name : 'LDAsk',
	#superclass : 'LDQuery',
	#category : 'RDF-SPARQL-Queries',
	#package : 'RDF-SPARQL',
	#tag : 'Queries'
}

{ #category : 'testing' }
LDAsk >> isAsk [

	^ true
]

{ #category : 'running' }
LDAsk >> runIn: anExecution [

	(self planFor: #(  ) in: anExecution) solutionsDo: [ :row | ^ true ].
	^ false
]

{ #category : 'writing' }
LDAsk >> writeHeadOn: aSparqlWriter [

	aSparqlWriter nextPutAll: 'ASK'
]
