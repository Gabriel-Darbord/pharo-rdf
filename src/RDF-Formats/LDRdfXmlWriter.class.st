"
I write RDF/XML, with one element for each subject.

	| graph |
	graph := LDGraph new.
	graph add: { LDRdf type. LDRdfs label. 'type' }.
	graph asRdfXml

Not every graph can be written in this format. The name of a predicate becomes the name of an element, so its IRI must end with a name of XML: http://example.org/1 does not. A text cannot have the characters that XML 1.0 has not, such as the one with the number 0. I signal an error for these. The other formats can write every graph.
"
Class {
	#name : 'LDRdfXmlWriter',
	#superclass : 'LDWriter',
	#instVars : [
		'namespaces'
	],
	#category : 'RDF-Formats-XML',
	#package : 'RDF-Formats',
	#tag : 'XML'
}

{ #category : 'names' }
LDRdfXmlWriter >> hasOtherMeaning: aName [

	^ #( 'RDF' 'ID' 'about' 'parseType' 'resource' 'nodeID' 'datatype' 'aboutEach' 'aboutEachPrefix' 'bagID' 'li' 'Description' )
		  includes: aName
]

{ #category : 'names' }
LDRdfXmlWriter >> isNamePart: aCharacter [

	^ aCharacter = $. or: [ LDCharacters isNamePart: aCharacter ]
]

{ #category : 'names' }
LDRdfXmlWriter >> isNameStart: aCharacter [

	^ aCharacter = $_ or: [ LDCharacters isNameStart: aCharacter ]
]

{ #category : 'names' }
LDRdfXmlWriter >> localNameOf: anIri [
	"The longest name of XML at the end of the IRI."

	| text start |
	text := anIri value.
	start := text size + 1.
	[ start > 1 and: [ self isNamePart: (text at: start - 1) ] ] whileTrue: [ start := start - 1 ].
	[ start <= text size and: [ (self isNameStart: (text at: start)) not ] ] whileTrue: [ start := start + 1 ].
	^ text allButFirst: start - 1
]

{ #category : 'names' }
LDRdfXmlWriter >> nameNamespace: aString from: aDictionary [

	| number |
	(namespaces includesKey: aString) ifTrue: [ ^ self ].
	aDictionary at: aString ifPresent: [ :prefix | ^ namespaces at: aString put: prefix ].
	number := namespaces size.
	[ aDictionary includes: 'ns' , number printString ] whileTrue: [ number := number + 1000 ].
	namespaces at: aString put: 'ns' , number printString
]

{ #category : 'names' }
LDRdfXmlWriter >> nameNamespacesOf: aGraph [
	"Each namespace of a predicate needs a prefix: the one of the graph when it has one."

	| known |
	namespaces := Dictionary new.
	namespaces at: LDRdf prefix put: 'rdf'.
	known := Dictionary new.
	aGraph prefixes keysAndValuesDo: [ :prefix :namespace |
			((LDXmlReader isName: prefix) and: [ prefix ~= 'rdf' and: [ (prefix asLowercase beginsWith: 'xml') not ] ]) ifTrue: [
				known at: namespace put: prefix ] ].
	aGraph predicatesDo: [ :each | self nameNamespace: (self namespaceOf: each) from: known ]
]

{ #category : 'names' }
LDRdfXmlWriter >> namespaceOf: aPredicate [
	"Signal an error when the predicate cannot be the name of an element, or has another meaning there."

	| local namespace |
	local := self localNameOf: aPredicate.
	namespace := aPredicate value allButLast: local size.
	(local isEmpty or: [
			 (namespace beginsWith: 'http://www.w3.org/XML/1998/namespace') or: [
				 (namespace beginsWith: 'http://www.w3.org/2000/xmlns/') or: [ namespace = LDRdf prefix and: [ self hasOtherMeaning: local ] ] ] ])
		ifTrue: [ LDError signal: 'RDF/XML has no way to write the predicate ' , aPredicate printString ].
	^ namespace
]

{ #category : 'writing' }
LDRdfXmlWriter >> referenceTo: aCharacter [

	^ '&#x{1};' format: { (aCharacter asInteger printStringBase: 16) }
]

{ #category : 'writing' }
LDRdfXmlWriter >> write: aGraphOrDataset [

	| graph |
	graph := self needOneGraph: aGraphOrDataset.
	self nameNamespacesOf: graph.
	stream
		nextPutAll: '<?xml version="1.0" encoding="UTF-8"?>';
		lf;
		nextPutAll: '<rdf:RDF'.
	(namespaces associations sort: [ :one :other | one value <= other value ]) do: [ :each |
		self writeAttribute: 'xmlns:' , each value value: each key ].
	stream nextPut: $>.
	(self subjectsOf: graph) do: [ :each | self writeSubject: each in: graph ].
	stream
		lf;
		nextPutAll: '</rdf:RDF>';
		lf
]

{ #category : 'writing' }
LDRdfXmlWriter >> write: aString escaping: someCharacters [

	aString do: [ :each |
			(LDXmlReader isCharacter: each) ifFalse: [
				LDError signal: 'XML has no way to write the character number ' , each asInteger printString ].
			(each = Character cr or: [ someCharacters includes: each ])
				ifTrue: [ stream nextPutAll: (self referenceTo: each) ]
				ifFalse: [ stream nextPut: each ] ]
]

{ #category : 'writing' }
LDRdfXmlWriter >> writeAttribute: aName value: aString [

	stream
		space;
		nextPutAll: aName;
		nextPutAll: '="'.
	self write: aString escaping: '&<"'.
	stream nextPut: $"
]

{ #category : 'writing' }
LDRdfXmlWriter >> writeProperty: aName object: aTerm [

	stream
		lf;
		tab;
		tab;
		nextPut: $<;
		nextPutAll: aName.
	aTerm isLiteral ifFalse: [
			self writeTerm: aTerm as: 'rdf:resource'.
			^ stream nextPutAll: '/>' ].
	aTerm language ifNotNil: [ :language | self writeAttribute: 'xml:lang' value: language ].
	aTerm isText ifFalse: [ self writeAttribute: 'rdf:datatype' value: aTerm datatype value ].
	stream nextPut: $>.
	self write: aTerm lexical escaping: '&<>'.
	stream
		nextPutAll: '</';
		nextPutAll: aName;
		nextPut: $>
]

{ #category : 'writing' }
LDRdfXmlWriter >> writeSubject: aTerm in: aGraph [

	stream
		lf;
		tab;
		nextPutAll: '<rdf:Description'.
	self writeTerm: aTerm as: 'rdf:about'.
	stream nextPut: $>.
	(self predicatesOf: aTerm in: aGraph) do: [ :predicate |
			| name |
			name := (namespaces at: (self namespaceOf: predicate)) , ':' , (self localNameOf: predicate).
			(self objectsOf: aTerm predicate: predicate in: aGraph) do: [ :object | self writeProperty: name object: object ] ].
	stream
		lf;
		tab;
		nextPutAll: '</rdf:Description>'
]

{ #category : 'writing' }
LDRdfXmlWriter >> writeTerm: aTerm as: anAttributeName [

	aTerm isBlankNode
		ifTrue: [ self writeAttribute: 'rdf:nodeID' value: (self labelOf: aTerm) ]
		ifFalse: [ self writeAttribute: anAttributeName value: aTerm value ]
]
