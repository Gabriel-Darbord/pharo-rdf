"
I compare two objects by their class and their parts. The parts of a query are such objects, so two texts can be compared by what they say.
"
Trait {
	#name : 'TLDEqualParts',
	#category : 'RDF-SPARQL-Queries',
	#package : 'RDF-SPARQL',
	#tag : 'Queries'
}

{ #category : 'comparing' }
TLDEqualParts >> = anObject [

	^ self == anObject or: [ self class == anObject class and: [ self parts = anObject parts ] ]
]

{ #category : 'comparing' }
TLDEqualParts >> hash [

	^ self class hash bitXor: self parts hash
]

{ #category : 'comparing' }
TLDEqualParts >> parts [
	"An array of all that makes me different from another object of my class."

	^ self explicitRequirement
]
