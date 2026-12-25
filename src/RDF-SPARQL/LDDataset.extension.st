Extension { #name : 'LDDataset' }

{ #category : '*RDF-SPARQL' }
LDDataset >> query: aString [
	"Run a SPARQL query over my graphs."

	^ (LDQuery fromString: aString) runOn: self
]

{ #category : '*RDF-SPARQL' }
LDDataset >> update: aString [
	"Run a SPARQL update over my graphs. When an operation fails, I am as I was before."

	(LDUpdate fromString: aString) runOn: self
]
