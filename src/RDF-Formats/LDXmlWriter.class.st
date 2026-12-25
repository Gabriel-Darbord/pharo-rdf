"
I write text and attributes of XML for my subclasses, with the references that XML needs.
"
Class {
	#name : 'LDXmlWriter',
	#superclass : 'LDWriter',
	#category : 'RDF-Formats-XML',
	#package : 'RDF-Formats',
	#tag : 'XML'
}

{ #category : 'writing' }
LDXmlWriter >> referenceTo: aCharacter [

	^ '&#x{1};' format: { (aCharacter asInteger printStringBase: 16) }
]

{ #category : 'writing' }
LDXmlWriter >> write: aString escaping: someCharacters [

	aString do: [ :each |
			(LDXmlReader isCharacter: each) ifFalse: [
				LDError signal: 'XML has no way to write the character number ' , each asInteger printString ].
			(each = Character cr or: [ someCharacters includes: each ])
				ifTrue: [ stream nextPutAll: (self referenceTo: each) ]
				ifFalse: [ stream nextPut: each ] ]
]

{ #category : 'writing' }
LDXmlWriter >> writeAttribute: aName value: aString [

	stream
		space;
		nextPutAll: aName;
		nextPutAll: '="'.
	self write: aString escaping: '&<"'.
	stream nextPut: $"
]
