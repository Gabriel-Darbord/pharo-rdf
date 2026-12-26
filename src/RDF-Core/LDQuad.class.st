"
I am a fact in a dataset. I know the name of my graph, which is an IRI or a blank node, or nil for the default graph.
"
Class {
	#name : 'LDQuad',
	#superclass : 'LDTriple',
	#instVars : [
		'graph'
	],
	#category : 'RDF-Core-Graphs',
	#package : 'RDF-Core',
	#tag : 'Graphs'
}

{ #category : 'instance creation' }
LDQuad class >> subject: aTerm predicate: anIri object: otherTerm graph: aNameOrNil [

	^ (self subject: aTerm predicate: anIri object: otherTerm) setGraph: aNameOrNil
]

{ #category : 'accessing' }
LDQuad >> graph [

	^ graph
]

{ #category : 'initialization' }
LDQuad >> setGraph: aTerm [

	graph := aTerm
]
