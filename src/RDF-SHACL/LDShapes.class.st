"
I am a set of rules for graphs, as SHACL writes them. I am read from a graph of shapes, and I check other graphs.

	| shapes people |
	shapes := LDShapes fromTurtle: '@prefix : <http://example.org/> . @prefix sh: <http://www.w3.org/ns/shacl#> .
		:PersonShape a sh:NodeShape ; sh:targetClass :Person ; sh:property [ sh:path :name ; sh:minCount 1 ] .'.
	people := LDGraph fromTurtle: '@prefix : <http://example.org/> . :ana a :Person .'.
	(shapes validate: people) conforms

The answer is an LDReport. Its faults lead to the node, the value, the facts and the rule.

My shapes are those with a target. The other shapes are read when one of these uses them, so a mistake in a shape that nothing uses is not found. Files after owl:imports are not fetched: put all shapes in one graph first.
"
Class {
	#name : 'LDShapes',
	#superclass : 'Object',
	#instVars : [
		'graph',
		'shapes'
	],
	#category : 'RDF-SHACL-Shapes',
	#package : 'RDF-SHACL',
	#tag : 'Shapes'
}

{ #category : 'instance creation' }
LDShapes class >> fromFile: aFileReference [
	"The end of the name tells the format."

	^ self fromGraph: (LDGraph fromFile: aFileReference)
]

{ #category : 'instance creation' }
LDShapes class >> fromGraph: aGraph [
	"Read the shapes with a target. Signal an LDError when one is not written as the standard wants."

	^ self new readFrom: aGraph
]

{ #category : 'instance creation' }
LDShapes class >> fromTurtle: aStringOrStream [

	^ self fromGraph: (LDGraph fromTurtle: aStringOrStream)
]

{ #category : 'accessing' }
LDShapes >> graph [
	"The graph that I am read from."

	^ graph
]

{ #category : 'accessing' }
LDShapes >> graphName [
	"What the variable $shapesGraph of a query has as its value."

	^ LDIri unchecked: 'urn:x-shapes-graph'
]

{ #category : 'printing' }
LDShapes >> printOn: aStream [

	super printOn: aStream.
	aStream << ' (' << shapes size asString << ' with a target)'
]

{ #category : 'initialization' }
LDShapes >> readFrom: aGraph [

	graph := aGraph.
	shapes := (LDShapesReader on: aGraph) readShapes
]

{ #category : 'accessing' }
LDShapes >> shapeNamed: anIri [
	"Any shape of my graph, also one without a target."

	^ (LDShapesReader on: graph) shapeAt: anIri asRdfTerm
]

{ #category : 'accessing' }
LDShapes >> shapes [
	"Those with a target."

	^ shapes
]

{ #category : 'checking' }
LDShapes >> validate: aGraphOrDataset [
	"Answer an LDReport. Of a dataset, the default graph is checked."

	^ self validate: aGraphOrDataset options: LDQueryOptions new
]

{ #category : 'checking' }
LDShapes >> validate: aNode in: aGraphOrDataset with: anIri [
	"Check one node with the shape of this name. The targets of the shape do not matter."

	| validation faults |
	validation := LDValidation of: aGraphOrDataset asDataset with: self options: LDQueryOptions new.
	faults := OrderedCollection new.
	(self shapeNamed: anIri) check: aNode asRdfTerm in: validation do: [ :fault | faults add: fault ].
	^ LDReport on: faults of: validation
]

{ #category : 'checking' }
LDShapes >> validate: aGraphOrDataset options: anLDQueryOptions [
	"The options are for the queries in the shapes: functions of the program, for example."

	| validation faults |
	validation := LDValidation of: aGraphOrDataset asDataset with: self options: anLDQueryOptions.
	faults := OrderedCollection new.
	shapes do: [ :each |
		(each targetNodesIn: validation) do: [ :node | each check: node in: validation do: [ :fault | faults add: fault ] ] ].
	^ LDReport on: faults of: validation
]
