Extension { #name : 'String' }

{ #category : '*RDF-Core' }
String >> asIri [
	"The IRI with my text, which must be absolute."

	^ LDIri from: self
]

{ #category : '*RDF-Core' }
String >> asNamespaceText [

	^ self asString
]

{ #category : '*RDF-Core' }
String >> asRdfTerm [

	^ LDLiteral string: self
]
