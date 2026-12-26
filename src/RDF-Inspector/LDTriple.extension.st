Extension { #name : 'LDTriple' }

{ #category : '*RDF-Inspector' }
LDTriple >> textsWith: anLDPrefixes [

	^ {
		  (anLDPrefixes textOf: subject).
		  (anLDPrefixes textOf: predicate).
		  (anLDPrefixes textOf: object) }
]
