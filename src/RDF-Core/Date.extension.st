Extension { #name : 'Date' }

{ #category : '*RDF-Core' }
Date >> asRdfTerm [
	"A date without its time zone, which few expect in a date."

	^ LDLiteral lexical: self yyyymmdd datatype: LDXsd date
]
