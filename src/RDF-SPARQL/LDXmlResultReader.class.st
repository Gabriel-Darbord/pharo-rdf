"
I read ""SPARQL Query Results XML Format"".
"
Class {
	#name : 'LDXmlResultReader',
	#superclass : 'LDResultReader',
	#instVars : [
		'xml',
		'variables'
	],
	#category : 'RDF-SPARQL-Results',
	#package : 'RDF-SPARQL',
	#tag : 'Results'
}

{ #category : 'private' }
LDXmlResultReader >> attribute: aName [

	^ (xml attributeAt: aName) ifNil: [ xml signal: 'The attribute "' , aName , '" is not there.' ]
]

{ #category : 'private' }
LDXmlResultReader >> checkLiteralAttributes [
	"What is not known is an error, because the term would lose a part."

	xml attributes keysDo: [ :each |
			((each isLocal: 'datatype' in: '') or: [ each namespace = LDXmlReader xmlNamespace ]) ifFalse: [
				xml signal: 'A literal has no attribute "' , each written , '".' ] ]
]

{ #category : 'private' }
LDXmlResultReader >> closeElement [

	xml nextElement.
	xml isAtEnd ifFalse: [ xml signal: 'Another element cannot be here.' ]
]

{ #category : 'private' }
LDXmlResultReader >> isAt: aName [

	^ xml isAtStart and: [ xml name isLocal: aName in: 'http://www.w3.org/2005/sparql-results#' ]
]

{ #category : 'private' }
LDXmlResultReader >> openElement: aName [

	xml nextElement.
	(self isAt: aName) ifFalse: [ xml signal: 'The element "' , aName , '" must be here.' ]
]

{ #category : 'reading' }
LDXmlResultReader >> read: aStringOrStream [
	"Read on after the answer, because a text that is cut or goes on is an error."

	| answer |
	xml := LDXmlReader on: aStringOrStream.
	self openElement: 'sparql'.
	self openElement: 'head'.
	self readVariables.
	answer := self readAnswer.
	self closeElement.
	xml next.
	^ answer
]

{ #category : 'private' }
LDXmlResultReader >> readAnswer [

	xml nextElement.
	(self isAt: 'boolean') ifTrue: [ ^ self readBoolean ].
	(self isAt: 'results') ifFalse: [ xml signal: 'The element "results" or "boolean" must be here.' ].
	^ LDSolutions variables: variables rows: self readRows
]

{ #category : 'private' }
LDXmlResultReader >> readBoolean [

	| text |
	text := self readText trimBoth.
	text = 'true' ifTrue: [ ^ true ].
	text = 'false' ifTrue: [ ^ false ].
	xml signal: 'Only true or false can be here.'
]

{ #category : 'private' }
LDXmlResultReader >> readRow [

	| row |
	row := Array new: variables size.
	[
		xml nextElement.
		xml isAtEnd ] whileFalse: [
			| name place |
			(self isAt: 'binding') ifFalse: [ xml signal: 'The element "binding" must be here.' ].
			name := self attribute: 'name'.
			place := variables indexOf: name ifAbsent: [ xml signal: 'No variable has the name ' , name ].
			(row at: place) ifNotNil: [ xml signal: 'This result has two values for ' , name ].
			row at: place put: self readTerm.
			self closeElement ].
	^ row
]

{ #category : 'private' }
LDXmlResultReader >> readRows [

	| rows |
	rows := OrderedCollection new.
	[
		xml nextElement.
		xml isAtEnd ] whileFalse: [
			(self isAt: 'result') ifFalse: [ xml signal: 'The element "result" must be here.' ].
			rows add: self readRow ].
	^ rows
]

{ #category : 'private' }
LDXmlResultReader >> readTerm [

	| language datatype |
	xml nextElement.
	(self isAt: 'uri') ifTrue: [ ^ LDIri from: self readText ].
	(self isAt: 'bnode') ifTrue: [ ^ self nodeLabeled: self readText ].
	(self isAt: 'literal') ifFalse: [ xml signal: 'A term must be here.' ].
	self checkLiteralAttributes.
	datatype := xml attributeAt: 'datatype'.
	language := xml languageAttribute.
	^ self literal: self readText language: language datatype: datatype
]

{ #category : 'private' }
LDXmlResultReader >> readText [
	"The text up to the end of the element."

	| text |
	text := ''.
	[
		xml next.
		xml isAtEnd ] whileFalse: [
			xml isAtStart ifTrue: [ xml signal: 'Only text can be here.' ].
			text := text , xml text ].
	^ text
]

{ #category : 'private' }
LDXmlResultReader >> readVariables [
	"The values come by name, so a name that is there twice is one variable."

	variables := OrderedCollection new.
	[
		xml nextElement.
		xml isAtEnd ] whileFalse: [
			(self isAt: 'variable') ifTrue: [
					| name |
					name := self attribute: 'name'.
					(variables includes: name) ifFalse: [ variables add: name ] ].
			self closeElement ]
]
