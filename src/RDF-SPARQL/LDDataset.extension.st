Extension { #name : 'LDDataset' }

{ #category : '*RDF-SPARQL' }
LDDataset >> query: aString [
	"Run a SPARQL query over my graphs."

	^ (LDQuery fromString: aString) runOn: self
]
