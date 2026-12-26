Extension { #name : 'Fraction' }

{ #category : '*RDF-Core' }
Fraction >> asRdfTerm [
	"A decimal. It is exact when the number has a text that ends, as 1/8 has."

	^ (LDDatatype at: LDXsd decimal) literalFor: self
]
