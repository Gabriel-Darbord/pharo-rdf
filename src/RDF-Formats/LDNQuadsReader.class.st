"
I read N-Quads: as N-Triples, and a fact can have the name of its graph as a fourth part.
"
Class {
	#name : 'LDNQuadsReader',
	#superclass : 'LDNTriplesReader',
	#category : 'RDF-Formats-Reading',
	#package : 'RDF-Formats',
	#tag : 'Reading'
}

{ #category : 'reading' }
LDNQuadsReader >> readGraph [

	^ source peek = $. ifFalse: [ self readSubject ]
]
