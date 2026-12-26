"
I am sh:languageIn: each value is a text in one of my languages. The language de is also for de-CH.
"
Class {
	#name : 'LDLanguageConstraint',
	#superclass : 'LDValueConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDLanguageConstraint class >> parameter [

	^ #languageIn
]

{ #category : 'checking' }
LDLanguageConstraint >> accepts: aTerm in: anLDValidation [
	"The language en stands also for en-GB, and * for every language."

	| language |
	(aTerm isLiteralTerm and: [ aTerm language isNotNil ]) ifFalse: [ ^ false ].
	language := aTerm language asLowercase.
	^ parameter anySatisfy: [ :each | each = '*' or: [ language = each or: [ language beginsWith: each , '-' ] ] ]
]

{ #category : 'explaining' }
LDLanguageConstraint >> explanation [

	^ 'has none of the languages ' , (', ' join: parameter)
]

{ #category : 'initialization' }
LDLanguageConstraint >> setValue: aTerm from: aShapesReader [

	parameter := (aShapesReader graph list: aTerm) collect: [ :each | (aShapesReader textFrom: each for: #languageIn) asLowercase ]
]
