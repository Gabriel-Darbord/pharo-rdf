"
I am xsd:string, or a datatype made from it that allows less texts, such as xsd:token. My rule is the selector of the message that tells whether a text fits.
"
Class {
	#name : 'LDStringDatatype',
	#superclass : 'LDDatatype',
	#instVars : [
		'rule'
	],
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'initialization' }
LDStringDatatype class >> addKnownTo: aDictionary [

	#( string isAnyText: normalizedString isNormalized: token isToken: language isLanguage: NMTOKEN isNmToken: Name isName: NCName
	   isNcName: anyURI isAnyText: ) pairsDo: [ :type :rule | self add: (self new setRule: rule) named: type to: aDictionary ]
]

{ #category : 'comparing' }
LDStringDatatype >> is: aLiteral lessThan: otherLiteral [

	^ (LDCharacters compare: aLiteral value with: otherLiteral value) < 0
]

{ #category : 'rules' }
LDStringDatatype >> isAnyText: aString [

	^ true
]

{ #category : 'rules' }
LDStringDatatype >> isLanguage: aString [

	^ (LDLiteral isLanguageTag: aString) and: [ ($- split: aString) allSatisfy: [ :part | part size <= 8 ] ]
]

{ #category : 'rules' }
LDStringDatatype >> isName: aString [

	^ (self isNmToken: aString) and: [ aString first = $: or: [ aString first = $_ or: [ LDCharacters isNameStart: aString first ] ] ]
]

{ #category : 'rules' }
LDStringDatatype >> isNcName: aString [

	^ (self isName: aString) and: [ (aString includes: $:) not ]
]

{ #category : 'rules' }
LDStringDatatype >> isNmToken: aString [

	^ aString isNotEmpty and: [ aString allSatisfy: [ :each | each = $: or: [ each = $. or: [ LDCharacters isNamePart: each ] ] ] ]
]

{ #category : 'rules' }
LDStringDatatype >> isNormalized: aString [

	^ aString noneSatisfy: [ :each | #( 9 10 13 ) includes: each asInteger ]
]

{ #category : 'rules' }
LDStringDatatype >> isToken: aString [

	aString ifEmpty: [ ^ true ].
	^ (self isNormalized: aString) and: [
		  aString first ~= Character space and: [ aString last ~= Character space and: [ (aString includesSubstring: '  ') not ] ] ]
]

{ #category : 'values' }
LDStringDatatype >> lexicalOf: aString [

	^ aString
]

{ #category : 'initialization' }
LDStringDatatype >> setRule: aSelector [

	rule := aSelector
]

{ #category : 'values' }
LDStringDatatype >> valueOf: aLiteral [

	^ (self perform: rule with: aLiteral lexical)
		  ifTrue: [ aLiteral lexical ]
		  ifFalse: [ nil ]
]

{ #category : 'accessing' }
LDStringDatatype >> valueSpace [

	^ #text
]
