Extension { #name : 'ZnUrl' }

{ #category : '*RDF-Core' }
ZnUrl >> asIri [

	^ LDIri from: self printString
]

{ #category : '*RDF-Core' }
ZnUrl >> asRdfTerm [

	^ self asIri
]
