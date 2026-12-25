Extension { #name : 'Array' }

{ #category : '*RDF-Core' }
Array >> asRdfTriple [
	"The fact made of my three elements. An element that is no term becomes one."

	self size = 3 ifFalse: [ LDInvalidTerm signal: 'A fact has three parts: ' , self printString ].
	^ LDTriple subject: self first asRdfTerm predicate: self second asRdfTerm object: self third asRdfTerm
]
