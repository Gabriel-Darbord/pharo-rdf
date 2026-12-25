"
I write the answer of a query. My subclasses implement #writeSolutions: and #writeBoolean: for one format.
"
Class {
	#name : 'LDResultWriter',
	#superclass : 'LDWriter',
	#category : 'RDF-SPARQL-Results',
	#package : 'RDF-SPARQL',
	#tag : 'Results'
}

{ #category : 'writing' }
LDResultWriter >> write: anAnswer [

	anAnswer writeAsAnswerOn: self
]

{ #category : 'writing' }
LDResultWriter >> writeBoolean: aBoolean [

	LDError signal: 'CSV and TSV have no way to write true and false. JSON and XML have one.'
]

{ #category : 'writing' }
LDResultWriter >> writeSolutions: anLDSolutions [

	self subclassResponsibility
]
