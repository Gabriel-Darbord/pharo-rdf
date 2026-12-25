Extension { #name : 'LDGraph' }

{ #category : '*RDF-SPARQL' }
LDGraph >> query: aString [
	"Run a SPARQL query over my facts."

	^ (LDQuery fromString: aString) runOn: self
]

{ #category : '*RDF-SPARQL' }
LDGraph >> update: aString [
	"Run a SPARQL update over my facts. When an operation fails, I am as I was before. Named graphs that the update makes are lost: use an LDDataset to keep them."

	(LDUpdate fromString: aString) runOn: self
]
