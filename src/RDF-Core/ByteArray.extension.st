Extension { #name : 'ByteArray' }

{ #category : '*RDF-Core' }
ByteArray >> asRdfTerm [

	^ (LDDatatype named: #base64Binary) literalFor: self
]
