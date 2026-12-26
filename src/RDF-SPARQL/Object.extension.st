Extension { #name : 'Object' }

{ #category : '*RDF-SPARQL' }
Object >> asSparqlExpression [
	"Me as a constant of a query. A symbol is a variable."

	^ LDConstant on: self asRdfTerm
]

{ #category : '*RDF-SPARQL' }
Object >> asSparqlNode [
	"Me as a part of a fact in a query. A symbol is a variable."

	^ self asRdfTerm
]

{ #category : '*RDF-SPARQL' }
Object >> isIri [
	"Whether this is an IRI of RDF."

	^ false
]
