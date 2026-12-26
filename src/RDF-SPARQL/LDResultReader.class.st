"
I read the answer of a query, as a server sends it. The same label is the same blank node inside of one answer.
"
Class {
	#name : 'LDResultReader',
	#superclass : 'Object',
	#instVars : [
		'nodes'
	],
	#category : 'RDF-SPARQL-Results',
	#package : 'RDF-SPARQL',
	#tag : 'Results'
}

{ #category : 'private' }
LDResultReader >> contentsOf: aStringOrStream [

	| contents |
	contents := aStringOrStream readStream upToEnd.
	^ contents isString
		  ifTrue: [ contents ]
		  ifFalse: [ contents asByteArray utf8Decoded ]
]

{ #category : 'initialization' }
LDResultReader >> initialize [

	super initialize.
	nodes := Dictionary new
]

{ #category : 'private' }
LDResultReader >> literal: aString language: aLanguageOrNil datatype: anAddressOrNil [

	| datatype |
	datatype := anAddressOrNil ifNotNil: [ LDIri from: anAddressOrNil ].
	aLanguageOrNil ifNotNil: [
			(datatype isNil or: [ datatype = LDRdf langString ]) ifFalse: [
				LDError signal: 'A text with a language cannot have the type ' , anAddressOrNil ].
			^ LDLiteral string: aString language: aLanguageOrNil ].
	^ datatype ifNil: [ LDLiteral string: aString ] ifNotNil: [ LDLiteral lexical: aString datatype: datatype ]
]

{ #category : 'reading' }
LDResultReader >> nodeLabeled: aString [

	^ nodes at: aString ifAbsentPut: [ LDBlankNode labeled: aString ]
]

{ #category : 'reading' }
LDResultReader >> read: aStringOrStream [
	"LDSolutions, or true or false."

	self subclassResponsibility
]
