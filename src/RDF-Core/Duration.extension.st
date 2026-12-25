Extension { #name : 'Duration' }

{ #category : '*RDF-Core' }
Duration >> asRdfTerm [

	^ (LDDatatype at: LDXsd dayTimeDuration) literalFor: (LDDuration months: 0 seconds: self asNanoSeconds / 1000000000)
]
