"
I read RDF/XML. The elements are in turn a node and a property of the node around them.

	(LDRdfXmlReader on: '<rdf:RDF xmlns:rdf=""http://www.w3.org/1999/02/22-rdf-syntax-ns#"" xmlns:ex=""http://example.org/"">
		<ex:Person rdf:about=""http://example.org/ana""><ex:age>31</ex:age></ex:Person></rdf:RDF>')
		quadsDo: [ :subject :predicate :object :graph | Transcript show: object; cr ]

I follow the text of the standard at https://www.w3.org/TR/rdf-syntax-grammar/, and refuse what it refuses. Some old files have the names about, ID, resource or parseType without a prefix: I take them as names of RDF, as the standard allows.
"
Class {
	#name : 'LDRdfXmlReader',
	#superclass : 'LDReader',
	#instVars : [
		'language',
		'ids',
		'depth'
	],
	#category : 'RDF-Formats-XML',
	#package : 'RDF-Formats',
	#tag : 'XML'
}

{ #category : 'reading' }
LDRdfXmlReader >> emit: aSubject predicate: aPredicate object: anObject [

	self
		emit: aSubject
		predicate: aPredicate
		object: anObject
		graph: nil
]

{ #category : 'nodes' }
LDRdfXmlReader >> emitAttributesAbout: aSubject [

	self propertyAttributes keysAndValuesDo: [ :iri :value |
			self emit: aSubject predicate: iri object: (iri = LDRdf type
					 ifTrue: [ self resolve: value ]
					 ifFalse: [ self textLiteral: value ]) ]
]

{ #category : 'initialization' }
LDRdfXmlReader >> initialize [

	super initialize.
	ids := Set new.
	depth := 0
]

{ #category : 'nodes' }
LDRdfXmlReader >> iriForId: aString [
	"The same ID twice with one base is an error."

	| iri |
	self needXmlName: aString.
	iri := self resolve: '#' , aString.
	(ids includes: iri) ifTrue: [ source signal: 'The ID "{1}" is there twice.' format: { aString } ].
	^ ids add: iri
]

{ #category : 'names' }
LDRdfXmlReader >> iriOf: anXmlName [

	^ self resolve: anXmlName iri
]

{ #category : 'names' }
LDRdfXmlReader >> isRdf: aName [

	^ source name isLocal: aName in: LDRdf prefix
]

{ #category : 'attributes' }
LDRdfXmlReader >> isSyntaxAttribute: anXmlName [

	anXmlName namespace = LDRdf prefix ifTrue: [
		^ #( 'ID' 'about' 'parseType' 'resource' 'nodeID' 'datatype' ) includes: anXmlName local ].
	^ anXmlName namespace isEmpty and: [ #( 'ID' 'about' 'parseType' 'resource' ) includes: anXmlName local ]
]

{ #category : 'attributes' }
LDRdfXmlReader >> isXmlAttribute: anXmlName [
	"Names that begin with xml belong to XML, and say no facts."

	^ anXmlName namespace = LDXmlReader xmlNamespace or: [
		  anXmlName namespace isEmpty and: [ anXmlName local asLowercase beginsWith: 'xml' ] ]
]

{ #category : 'reading' }
LDRdfXmlReader >> keepPrefixes [
	"Those of the first element, when they can be prefixes in Turtle."

	source prefixes keysAndValuesDo: [ :prefix :namespace |
			(prefix ~= 'xml' and: [ (prefixes isPrefix: prefix) and: [ LDIriReference isAbsolute: namespace ] ]) ifTrue: [
				prefixes at: prefix put: namespace ] ]
]

{ #category : 'accessing' }
LDRdfXmlReader >> maxDepth [
	"How many elements can be open at once."

	^ 10000
]

{ #category : 'names' }
LDRdfXmlReader >> namesNotInAttributes [

	^ #( 'RDF' 'aboutEach' 'aboutEachPrefix' 'bagID' 'li' 'Description' )
]

{ #category : 'names' }
LDRdfXmlReader >> namesOfSyntax [

	^ #( 'RDF' 'ID' 'about' 'parseType' 'resource' 'nodeID' 'datatype' 'aboutEach' 'aboutEachPrefix' 'bagID' )
]

{ #category : 'names' }
LDRdfXmlReader >> needName: anXmlName notIn: someNames [

	anXmlName namespace ifEmpty: [ source signal: 'The name "{1}" has no namespace.' format: { anXmlName written } ].
	(anXmlName namespace = LDRdf prefix and: [ someNames includes: anXmlName local ]) ifTrue: [
		source signal: 'The name "{1}" cannot be here.' format: { anXmlName written } ]
]

{ #category : 'names' }
LDRdfXmlReader >> needXmlName: aString [

	(LDXmlReader isName: aString) ifFalse: [ source signal: '"{1}" is not a name.' format: { aString } ]
]

{ #category : 'nodes' }
LDRdfXmlReader >> nodeForId: aString [

	self needXmlName: aString.
	^ self nodeLabeled: aString
]

{ #category : 'attributes' }
LDRdfXmlReader >> propertyAttributes [
	"From IRI to text."

	| found |
	found := OrderedDictionary new.
	source attributes keysAndValuesDo: [ :name :value |
			((self isSyntaxAttribute: name) or: [ self isXmlAttribute: name ]) ifFalse: [
					(name isLocal: 'type' in: '')
						ifTrue: [ found at: LDRdf type put: value ]
						ifFalse: [
								self needName: name notIn: self namesNotInAttributes.
								found at: (self iriOf: name) put: value ] ] ].
	^ found
]

{ #category : 'reading' }
LDRdfXmlReader >> read [

	source := LDXmlReader on: source.
	source next.
	self keepPrefixes.
	(self isRdf: 'RDF')
		ifTrue: [ self within: [ self readNodes ] ]
		ifFalse: [ self readNode ].
	source next
]

{ #category : 'properties' }
LDRdfXmlReader >> readCollection [

	| first last |
	[
		source nextElement.
		source isAtEnd ] whileFalse: [
			| cell |
			cell := LDBlankNode new.
			first ifNil: [ first := cell ] ifNotNil: [ self emit: last predicate: LDRdf rest object: cell ].
			self emit: cell predicate: LDRdf first object: self readNode.
			last := cell ].
	first ifNil: [ ^ LDRdf nil ].
	self emit: last predicate: LDRdf rest object: LDRdf nil.
	^ first
]

{ #category : 'properties' }
LDRdfXmlReader >> readContent: aDatatypeOrNil [
	"One node, or a text. Spaces can be around the node."

	| text |
	text := String streamContents: [ :stream |
			        [
				        source next.
				        source kind = #text ] whileTrue: [ stream nextPutAll: source text ] ].
	source isAtStart ifFalse: [
		^ aDatatypeOrNil ifNil: [ self textLiteral: text ] ifNotNil: [ LDLiteral lexical: text datatype: aDatatypeOrNil ] ].
	((text allSatisfy: [ :each | each isSeparator ]) and: [ aDatatypeOrNil isNil ]) ifFalse: [
		source signal: 'A property has a text or an element, not both.' ].
	^ self readOnlyNode
]

{ #category : 'properties' }
LDRdfXmlReader >> readEmptyProperty: syntaxAttributes [
	"The attributes say all about the object."

	| object |
	(syntaxAttributes includesKey: 'datatype') ifTrue: [
		source signal: 'The attribute "datatype" is for a property that has only a text.' ].
	((syntaxAttributes includesKey: 'resource') and: [ syntaxAttributes includesKey: 'nodeID' ]) ifTrue: [
		source signal: 'A property can have only one of the attributes resource and nodeID.' ].
	object := syntaxAttributes
		          at: 'resource'
		          ifPresent: [ :value | self resolve: value ]
		          ifAbsent: [ syntaxAttributes at: 'nodeID' ifPresent: [ :value | self nodeForId: value ] ifAbsent: [ LDBlankNode new ] ].
	self emitAttributesAbout: object.
	source nextElement.
	source isAtEnd ifFalse: [ source signal: 'A property with these attributes must be empty.' ].
	^ object
]

{ #category : 'nodes' }
LDRdfXmlReader >> readNode [
	"The element that has just started. Answer its term. The source is at its end afterwards."

	| subject |
	self needName: source name notIn: self namesOfSyntax , #( 'li' ).
	self within: [
			subject := self subjectFrom: self syntaxAttributes.
			(self isRdf: 'Description') ifFalse: [ self emit: subject predicate: LDRdf type object: (self iriOf: source name) ].
			self emitAttributesAbout: subject.
			self readPropertiesOf: subject ].
	^ subject
]

{ #category : 'reading' }
LDRdfXmlReader >> readNodes [
	"Until the end of the element around them."

	[
		source nextElement.
		source isAtEnd ] whileFalse: [ self readNode ]
]

{ #category : 'properties' }
LDRdfXmlReader >> readObjectWith: syntaxAttributes [
	"The property has the attribute parseType. An unknown type is read as a text of XML."

	| type |
	(syntaxAttributes keys allSatisfy: [ :each | #( 'ID' 'parseType' ) includes: each ]) ifFalse: [
		source signal: 'The attributes resource, nodeID and datatype cannot be with parseType.' ].
	self propertyAttributes ifNotEmpty: [ source signal: 'A property with parseType cannot have other properties as attributes.' ].
	type := syntaxAttributes at: 'parseType'.
	type = 'Resource' ifTrue: [ ^ self readResource ].
	type = 'Collection' ifTrue: [ ^ self readCollection ].
	^ LDLiteral lexical: (LDXmlLiteralWriter textOf: source) datatype: (LDRdf iri: #XMLLiteral)
]

{ #category : 'properties' }
LDRdfXmlReader >> readOnlyNode [

	| node |
	node := self readNode.
	source nextElement.
	source isAtEnd ifFalse: [ source signal: 'A property has only one element inside. With parseType="Collection" it can have many.' ].
	^ node
]

{ #category : 'properties' }
LDRdfXmlReader >> readPlainObjectWith: syntaxAttributes [

	| properties |
	(syntaxAttributes includesKey: 'about') ifTrue: [ source signal: 'A property cannot have the attribute "about".' ].
	properties := self propertyAttributes.
	((syntaxAttributes includesKey: 'resource') or: [ (syntaxAttributes includesKey: 'nodeID') or: [ properties isNotEmpty ] ])
		ifTrue: [ ^ self readEmptyProperty: syntaxAttributes ].
	^ self readContent: (syntaxAttributes at: 'datatype' ifPresent: [ :value | self resolve: value ])
]

{ #category : 'properties' }
LDRdfXmlReader >> readPropertiesOf: aSubject [
	"Until the end of the element around them."

	| count |
	count := 0.
	[
		source nextElement.
		source isAtEnd ] whileFalse: [
			| predicate |
			self needName: source name notIn: self namesOfSyntax , #( 'Description' ).
			predicate := (self isRdf: 'li')
				             ifTrue: [
						             count := count + 1.
						             LDRdf iri: '_' , count printString ]
				             ifFalse: [ self iriOf: source name ].
			self within: [ self readProperty: predicate of: aSubject ] ]
]

{ #category : 'properties' }
LDRdfXmlReader >> readProperty: aPredicate of: aSubject [
	"An ID on a property names the fact itself."

	| syntax statement object |
	syntax := self syntaxAttributes.
	statement := syntax at: 'ID' ifPresent: [ :value | self iriForId: value ].
	object := (syntax includesKey: 'parseType')
		          ifTrue: [ self readObjectWith: syntax ]
		          ifFalse: [ self readPlainObjectWith: syntax ].
	self emit: aSubject predicate: aPredicate object: object.
	statement ifNotNil: [
			self emit: statement predicate: LDRdf type object: (LDRdf iri: #Statement).
			self emit: statement predicate: (LDRdf iri: #subject) object: aSubject.
			self emit: statement predicate: (LDRdf iri: #predicate) object: aPredicate.
			self emit: statement predicate: (LDRdf iri: #object) object: object ]
]

{ #category : 'properties' }
LDRdfXmlReader >> readResource [

	| node |
	node := LDBlankNode new.
	self readPropertiesOf: node.
	^ node
]

{ #category : 'reading' }
LDRdfXmlReader >> resolve: aString [

	(aString anySatisfy: [ :each | LDCharacters isForbiddenInIri: each ]) ifTrue: [
		source signal: 'The IRI <{1}> has a character that no IRI can have.' format: { aString } ].
	^ super resolve: aString
]

{ #category : 'reading' }
LDRdfXmlReader >> setAttribute: aName to: aString [

	aName = 'base' ifTrue: [ ^ base := LDIriReference on: (self resolve: aString) value ].
	aName = 'lang' ifFalse: [ ^ self ].
	(aString isEmpty or: [ LDLiteral isLanguageTag: aString ]) ifFalse: [
		source signal: '"{1}" is not a language.' format: { aString } ].
	language := aString ifEmpty: [ nil ]
]

{ #category : 'initialization' }
LDRdfXmlReader >> setSource: aStringOrStream [
	"The first lines are read when the facts are asked for, as all others."

	source := aStringOrStream
]

{ #category : 'nodes' }
LDRdfXmlReader >> subjectFrom: aDictionary [

	| given |
	given := aDictionary keys reject: [ :each | #( 'about' 'ID' 'nodeID' ) includes: each ].
	given ifNotEmpty: [ source signal: 'A node cannot have the attribute "{1}".' format: { given anyOne } ].
	aDictionary size > 1 ifTrue: [ source signal: 'A node can have only one of the attributes about, ID and nodeID.' ].
	aDictionary at: 'about' ifPresent: [ :value | ^ self resolve: value ].
	aDictionary at: 'ID' ifPresent: [ :value | ^ self iriForId: value ].
	aDictionary at: 'nodeID' ifPresent: [ :value | ^ self nodeForId: value ].
	^ LDBlankNode new
]

{ #category : 'attributes' }
LDRdfXmlReader >> syntaxAttributes [
	"The attributes of RDF that say what the element is, by their names. The others are properties."

	| found |
	found := Dictionary new.
	source attributes keysAndValuesDo: [ :name :value | (self isSyntaxAttribute: name) ifTrue: [ found at: name local put: value ] ].
	^ found
]

{ #category : 'nodes' }
LDRdfXmlReader >> textLiteral: aString [

	^ language ifNil: [ LDLiteral string: aString ] ifNotNil: [ LDLiteral string: aString language: language ]
]

{ #category : 'reading' }
LDRdfXmlReader >> within: aBlock [
	"The base and the language of the element are those of the elements inside, until its end."

	| oldBase oldLanguage |
	oldBase := base.
	oldLanguage := language.
	depth := depth + 1.
	depth > self maxDepth ifTrue: [ source signal: 'Too many elements are open here.' ].
	source attributes keysAndValuesDo: [ :name :value |
		name namespace = LDXmlReader xmlNamespace ifTrue: [ self setAttribute: name local to: value ] ].
	aBlock value.
	depth := depth - 1.
	base := oldBase.
	language := oldLanguage
]
