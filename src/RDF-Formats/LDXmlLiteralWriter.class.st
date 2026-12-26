"
I write the content of an element as a text, for a property of RDF/XML with parseType=""Literal"".

The text has the exclusive canonical form of XML, with comments: attributes are in order, an empty element has a start and an end, and each element declares the namespaces that it uses and that no element around it in the text declared.
"
Class {
	#name : 'LDXmlLiteralWriter',
	#superclass : 'Object',
	#instVars : [
		'reader',
		'stream',
		'declared'
	],
	#category : 'RDF-Formats-XML',
	#package : 'RDF-Formats',
	#tag : 'XML'
}

{ #category : 'writing' }
LDXmlLiteralWriter class >> textOf: anXmlReader [
	"The content of the element that has just started. The reader is at its end afterwards."

	^ String streamContents: [ :stream | (self new setReader: anXmlReader stream: stream) writeContent ]
]

{ #category : 'writing' }
LDXmlLiteralWriter >> referenceTo: aCharacter [

	| index |
	index := '&<>"' indexOf: aCharacter.
	^ index > 0
		  ifTrue: [ #( '&amp;' '&lt;' '&gt;' '&quot;' ) at: index ]
		  ifFalse: [ '&#x{1};' format: { (aCharacter asInteger printStringBase: 16) } ]
]

{ #category : 'initialization' }
LDXmlLiteralWriter >> setReader: anXmlReader stream: aStream [

	reader := anXmlReader.
	stream := aStream.
	declared := OrderedCollection with: (Dictionary newFrom: {
				             ('' -> '').
				             ('xml' -> LDXmlReader xmlNamespace) })
]

{ #category : 'writing' }
LDXmlLiteralWriter >> write: aString escaping: someCharacters [

	aString do: [ :each |
			(each = Character cr or: [ someCharacters includes: each ])
				ifTrue: [ stream nextPutAll: (self referenceTo: each) ]
				ifFalse: [ stream nextPut: each ] ]
]

{ #category : 'writing' }
LDXmlLiteralWriter >> writeAttribute: aName value: aString [

	stream
		space;
		nextPutAll: aName;
		nextPutAll: '="'.
	self write: aString escaping: '&<"' , String tab , String lf.
	stream nextPut: $"
]

{ #category : 'writing' }
LDXmlLiteralWriter >> writeContent [
	"Each element that starts adds its namespaces, and takes them away at its end."

	[
		reader nextOrMarkupOn: stream.
		reader isAtEnd and: [ declared size = 1 ] ] whileFalse: [
			reader isAtStart ifTrue: [ self writeStart ].
			reader isAtEnd ifTrue: [ self writeEnd ].
			reader kind = #text ifTrue: [ self write: reader text escaping: '&<>' ] ]
]

{ #category : 'writing' }
LDXmlLiteralWriter >> writeDeclaration: aPrefix namespace: aString [

	self
		writeAttribute: (aPrefix isEmpty
				 ifTrue: [ 'xmlns' ]
				 ifFalse: [ 'xmlns:' , aPrefix ])
		value: aString
]

{ #category : 'writing' }
LDXmlLiteralWriter >> writeEnd [

	declared removeLast.
	stream
		nextPutAll: '</';
		nextPutAll: reader name written;
		nextPut: $>
]

{ #category : 'writing' }
LDXmlLiteralWriter >> writeStart [

	| scope names prefixes |
	stream
		nextPut: $<;
		nextPutAll: reader name written.
	names := OrderedCollection with: reader name.
	reader attributes keysDo: [ :each | each prefix ifNotEmpty: [ names add: each ] ].
	scope := declared last copy.
	prefixes := (names collect: [ :each | each prefix ] as: Set) asArray sort.
	prefixes do: [ :prefix |
			| namespace |
			namespace := (names detect: [ :each | each prefix = prefix ]) namespace.
			(scope at: prefix ifAbsent: [ nil ]) = namespace ifFalse: [
					scope at: prefix put: namespace.
					self writeDeclaration: prefix namespace: namespace ] ].
	declared addLast: scope.
	(reader attributes keys asArray sort: [ :one :other | one <= other ]) do: [ :each |
		self writeAttribute: each written value: (reader attributes at: each) ].
	stream nextPut: $>
]
