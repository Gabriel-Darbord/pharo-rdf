"
I am rdf:langString, the datatype of the texts that have a language. A value is the text and the language.
"
Class {
	#name : 'LDLanguageTextDatatype',
	#superclass : 'LDDatatype',
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'initialization' }
LDLanguageTextDatatype class >> addKnownTo: aDictionary [

	aDictionary at: LDRdf langString put: (self new setIri: LDRdf langString)
]

{ #category : 'comparing' }
LDLanguageTextDatatype >> compare: aLiteral with: otherLiteral [
	"Two of these texts have no order in SPARQL. For sorting, the text comes before the language."

	^ aLiteral compareTextTo: otherLiteral
]

{ #category : 'values' }
LDLanguageTextDatatype >> objectFor: aValue [

	^ aValue key
]

{ #category : 'values' }
LDLanguageTextDatatype >> valueOf: aLiteral [

	^ aLiteral language ifNotNil: [ :language | aLiteral lexical -> language asLowercase ]
]

{ #category : 'accessing' }
LDLanguageTextDatatype >> valueSpace [

	^ #languageText
]
