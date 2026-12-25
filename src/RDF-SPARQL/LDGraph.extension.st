Extension { #name : 'LDGraph' }

{ #category : '*RDF-SPARQL' }
LDGraph >> query: aString [
	"Run a SPARQL query over my facts."

	^ (LDQuery fromString: aString) runOn: self
]
