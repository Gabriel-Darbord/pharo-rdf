Extension { #name : 'Boolean' }

{ #category : '*RDF-SPARQL' }
Boolean >> writeAsAnswerOn: aResultWriter [
	"I am the answer of ASK."

	aResultWriter writeBoolean: self
]
