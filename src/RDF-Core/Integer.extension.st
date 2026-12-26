Extension { #name : 'Integer' }

{ #category : '*RDF-Core' }
Integer >> asRdfTerm [

	^ (LDDatatype at: LDXsd integer) literalFor: self
]
