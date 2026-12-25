Extension { #name : 'LDIri' }

{ #category : '*RDF-SPARQL' }
LDIri >> asPath [
	"The path of one fact with me as its predicate."

	^ LDLinkPath on: self
]
