Extension { #name : 'Symbol' }

{ #category : '*RDF-SPARQL' }
Symbol >> asSparqlExpression [

	^ LDVariable named: self
]

{ #category : '*RDF-SPARQL' }
Symbol >> asSparqlNode [

	^ LDVariable named: self
]
