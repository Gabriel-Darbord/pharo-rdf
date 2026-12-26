"
I am the answer of SHACL about a graph: whether it conforms to the shapes, and the faults.

	report conforms.
	report faults.
	report asGraph asTurtle

As a graph I am the report of the standard. The faults have more than it: the facts in the graph, and the faults inside.
"
Class {
	#name : 'LDReport',
	#superclass : 'Object',
	#instVars : [
		'faults',
		'shapes',
		'graph'
	],
	#category : 'RDF-SHACL-Reports',
	#package : 'RDF-SHACL',
	#tag : 'Reports'
}

{ #category : 'instance creation' }
LDReport class >> on: faults of: anLDValidation [

	^ self new setFaults: faults validation: anLDValidation
]

{ #category : 'converting' }
LDReport >> asGraph [
	"The report as the standard writes it, a sh:ValidationReport."

	| found node |
	found := LDGraph new.
	graph prefixes keysAndValuesDo: [ :prefix :namespace | found prefixes at: prefix put: namespace ].
	shapes graph prefixes keysAndValuesDo: [ :prefix :namespace | found prefixes at: prefix put: namespace ].
	node := LDBlankNode new.
	found
		addSubject: node predicate: LDRdf type object: (LDShacl iri: #ValidationReport);
		addSubject: node predicate: (LDShacl iri: #conforms) object: self conforms asRdfTerm.
	faults do: [ :each | found addSubject: node predicate: (LDShacl iri: #result) object: (each addTo: found) ].
	^ found
]

{ #category : 'testing' }
LDReport >> conforms [
	"Whether there is no fault, also none that is only a warning."

	^ faults isEmpty
]

{ #category : 'accessing' }
LDReport >> faults [

	^ faults
]

{ #category : 'accessing' }
LDReport >> faultsOf: aNode [
	"Those about one node."

	| node |
	node := aNode asRdfTerm.
	^ faults select: [ :each | each focusNode = node ]
]

{ #category : 'accessing' }
LDReport >> graph [
	"The graph that was checked."

	^ graph
]

{ #category : 'printing' }
LDReport >> printOn: aStream [

	aStream << self class name << '('.
	self conforms
		ifTrue: [ aStream << 'conforms' ]
		ifFalse: [
				aStream
					<< faults size asString;
					<< ' fault'.
				faults size > 1 ifTrue: [ aStream << $s ] ].
	aStream << ')'
]

{ #category : 'initialization' }
LDReport >> setFaults: aCollection validation: anLDValidation [

	faults := aCollection asArray.
	shapes := anLDValidation shapes.
	graph := anLDValidation graph
]

{ #category : 'accessing' }
LDReport >> shapes [
	"The LDShapes of the check."

	^ shapes
]
