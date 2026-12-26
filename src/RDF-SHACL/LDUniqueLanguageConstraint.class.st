"
I am sh:uniqueLang: no two values are texts in the same language.
"
Class {
	#name : 'LDUniqueLanguageConstraint',
	#superclass : 'LDConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'instance creation' }
LDUniqueLanguageConstraint class >> for: aShape value: aTerm from: aShapesReader [
	"Only the literal true makes a rule."

	^ aTerm = true asRdfTerm ifTrue: [ super for: aShape value: aTerm from: aShapesReader ]
]

{ #category : 'accessing' }
LDUniqueLanguageConstraint class >> parameter [

	^ #uniqueLang
]

{ #category : 'checking' }
LDUniqueLanguageConstraint >> check: values of: aNode in: anLDValidation do: aBlock [
	"One fault for each language that comes more than once."

	(self repeatedLanguagesOf: values) do: [ :each | aBlock value: (self faultAt: aNode value: nil in: anLDValidation) ]
]

{ #category : 'explaining' }
LDUniqueLanguageConstraint >> explain: aFault [

	^ 'More than one value has the language {1}.' format: { (', ' join: (self repeatedLanguagesOf: aFault values)) }
]

{ #category : 'checking' }
LDUniqueLanguageConstraint >> repeatedLanguagesOf: values [

	| found |
	found := Bag new.
	values do: [ :each | (each isLiteralTerm and: [ each language isNotNil ]) ifTrue: [ found add: each language asLowercase ] ].
	^ found asSet select: [ :each | (found occurrencesOf: each) > 1 ]
]

{ #category : 'initialization' }
LDUniqueLanguageConstraint >> setValue: aTerm from: aShapesReader [
	"There is nothing more to read."

	
]
