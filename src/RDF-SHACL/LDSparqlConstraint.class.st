"
I am sh:sparql: a SELECT query of SPARQL. Each solution is a fault. The variable $this has the node that is checked.
"
Class {
	#name : 'LDSparqlConstraint',
	#superclass : 'LDQueryConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDSparqlConstraint class >> component [

	^ #SPARQLConstraintComponent
]

{ #category : 'instance creation' }
LDSparqlConstraint class >> for: aShape value: aNode from: aShapesReader [

	^ (aShapesReader isTrue: #deactivated at: aNode) ifFalse: [ super for: aShape value: aNode from: aShapesReader ]
]

{ #category : 'accessing' }
LDSparqlConstraint class >> parameter [

	^ #sparql
]

{ #category : 'initialization' }
LDSparqlConstraint >> setValue: aNode from: aShapesReader [

	| found |
	found := LDValidator at: aNode from: aShapesReader.
	found isAsk ifTrue: [ LDError signal: 'The node {1} after sh:sparql needs sh:select.' format: { aNode asNTriples } ].
	self setValidator: found names: #(  )
]

{ #category : 'accessing' }
LDSparqlConstraint >> sourceConstraint [

	^ validator node
]
