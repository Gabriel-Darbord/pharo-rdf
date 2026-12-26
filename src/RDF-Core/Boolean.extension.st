Extension { #name : 'Boolean' }

{ #category : '*RDF-Core' }
Boolean >> asRdfTerm [

	^ (LDDatatype at: LDXsd boolean) literalFor: self
]
