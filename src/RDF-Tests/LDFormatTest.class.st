Class {
	#name : 'LDFormatTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-Formats',
	#package : 'RDF-Tests',
	#tag : 'Formats'
}

{ #category : 'tests' }
LDFormatTest >> testFiles [

	| graph directory |
	directory := FileSystem memory workingDirectory.
	graph := LDGraph fromTurtle: '<http://example.org/a> <http://example.org/b> "é" , 1 .'.
	#( 'x.ttl' 'x.trig' 'x.nt' 'x.nq' 'x.rdf' ) do: [ :each |
			graph writeToFile: directory / each.
			self assert: (LDGraph fromFile: directory / each) asNTriples equals: graph asNTriples ]
]

{ #category : 'tests' }
LDFormatTest >> testFindsTheFormat [

	self assert: (LDFormat forFileName: 'a/b.c/people.NT') equals: LDFormat nTriples.
	self assert: (LDFormat forMediaType: 'text/turtle; charset=utf-8') equals: LDFormat turtle.
	self should: [ LDFormat forFileName: 'people.txt' ] raise: LDError
]

{ #category : 'tests' }
LDFormatTest >> testNamedGraphsAreNotLost [

	| dataset |
	dataset := LDDataset fromNQuads: '<a:b> <a:b> <a:b> <a:g> .'.
	self should: [ LDFormat turtle stringOf: dataset ] raise: LDError.
	self should: [ LDGraph new read: dataset asTriG as: LDFormat triG ] raise: LDError
]
