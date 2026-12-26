"
I hold the graph that a part of a query reads now. For the pattern of GRAPH ?g, the graph changes while the query runs, and the steps in that pattern share one instance of me.
"
Class {
	#name : 'LDGraphSource',
	#superclass : 'Object',
	#instVars : [
		'graph'
	],
	#category : 'RDF-SPARQL-Evaluation',
	#package : 'RDF-SPARQL',
	#tag : 'Evaluation'
}

{ #category : 'instance creation' }
LDGraphSource class >> on: aGraph [

	^ self new
		  graph: aGraph;
		  yourself
]

{ #category : 'accessing' }
LDGraphSource >> graph [

	^ graph
]

{ #category : 'accessing' }
LDGraphSource >> graph: aGraph [

	graph := aGraph
]
