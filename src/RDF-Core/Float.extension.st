Extension { #name : 'Float' }

{ #category : '*RDF-Core' }
Float >> asRdfTerm [

	^ (LDDatatype at: LDXsd double) literalFor: self
]
