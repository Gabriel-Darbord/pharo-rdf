Extension { #name : 'ScaledDecimal' }

{ #category : '*RDF-Core' }
ScaledDecimal >> asRdfTerm [

	^ (LDDatatype at: LDXsd decimal) literalFor: self numerator / self denominator
]
