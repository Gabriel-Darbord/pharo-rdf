"
I know short names for the beginnings of IRIs, as in foaf:name.

	| prefixes |
	prefixes := LDPrefixes new.
	prefixes at: 'foaf' put: 'http://xmlns.com/foaf/0.1/'.
	prefixes shortNameOf: 'http://xmlns.com/foaf/0.1/name' asIri
"
Class {
	#name : 'LDPrefixes',
	#superclass : 'Object',
	#instVars : [
		'namespaces'
	],
	#category : 'RDF-Core-Terms',
	#package : 'RDF-Core',
	#tag : 'Terms'
}

{ #category : 'accessing' }
LDPrefixes >> addAll: otherPrefixes [

	otherPrefixes keysAndValuesDo: [ :prefix :namespace | self at: prefix put: namespace ]
]

{ #category : 'accessing' }
LDPrefixes >> addCommon [
	"The prefixes that most files use."

	self
		at: 'rdf' put: LDRdf prefix;
		at: 'rdfs' put: LDRdfs prefix;
		at: 'xsd' put: LDXsd prefix
]

{ #category : 'accessing' }
LDPrefixes >> at: aPrefix ifAbsent: aBlock [

	^ namespaces at: aPrefix ifAbsent: aBlock
]

{ #category : 'accessing' }
LDPrefixes >> at: aPrefix put: aNamespace [
	"The namespace is the text of an IRI, or an LDNamespace."

	(self isPrefix: aPrefix) ifFalse: [ LDInvalidTerm signal: 'This cannot be a prefix: ' , aPrefix printString ].
	^ namespaces at: aPrefix asString put: (LDIri from: aNamespace asNamespaceText) value
]

{ #category : 'accessing' }
LDPrefixes >> expand: aName [
	"The IRI of a short name such as foaf:name."

	| index |
	index := aName indexOf: $:.
	index = 0 ifTrue: [ LDInvalidTerm signal: 'This is not a short name: ' , aName ].
	^ LDIri from: (namespaces at: (aName first: index - 1) ifAbsent: [ LDInvalidTerm signal: 'This prefix is not known: ' , aName ])
		  , (aName allButFirst: index)
]

{ #category : 'initialization' }
LDPrefixes >> initialize [

	super initialize.
	namespaces := OrderedDictionary new
]

{ #category : 'testing' }
LDPrefixes >> isEmpty [

	^ namespaces isEmpty
]

{ #category : 'testing' }
LDPrefixes >> isPrefix: aString [
	"The empty text is a prefix. A point can only be inside."

	aString ifEmpty: [ ^ true ].
	^ (LDCharacters isNameStart: aString first) and: [
		  aString last ~= $. and: [ aString allSatisfy: [ :each | each = $. or: [ LDCharacters isNamePart: each ] ] ] ]
]

{ #category : 'private' }
LDPrefixes >> isSimpleName: aString after: anIndex [
	"Whether the rest of the text can stand after a prefix as it is."

	| first |
	anIndex = aString size ifTrue: [ ^ true ].
	first := aString at: anIndex + 1.
	(first = $_ or: [ (LDCharacters isNameStart: first) or: [ LDCharacters isAsciiDigit: first ] ]) ifFalse: [ ^ false ].
	aString last = $. ifTrue: [ ^ false ].
	anIndex + 2 to: aString size do: [ :index |
			| each |
			each := aString at: index.
			(each = $. or: [ LDCharacters isNamePart: each ]) ifFalse: [ ^ false ] ].
	^ true
]

{ #category : 'enumerating' }
LDPrefixes >> keysAndValuesDo: aBlock [

	namespaces keysAndValuesDo: aBlock
]

{ #category : 'copying' }
LDPrefixes >> postCopy [

	super postCopy.
	namespaces := namespaces copy
]

{ #category : 'printing' }
LDPrefixes >> printOn: aStream [

	super printOn: aStream.
	aStream nextPutAll: ' ('.
	namespaces keys
		do: [ :each |
				aStream
					nextPutAll: each;
					nextPut: $: ]
		separatedBy: [ aStream space ].
	aStream nextPut: $)
]

{ #category : 'accessing' }
LDPrefixes >> shortNameOf: anIri [
	"Answer nil when no prefix gives a name that needs no escape. The longest namespace wins."

	| found namespace text |
	text := anIri value.
	namespaces keysAndValuesDo: [ :prefix :each |
			((namespace isNil or: [ each size > namespace size ]) and: [
				 (text beginsWith: each) and: [ self isSimpleName: text after: each size ] ]) ifTrue: [
					found := prefix.
					namespace := each ] ].
	^ found ifNotNil: [ found , ':' , (text allButFirst: namespace size) ]
]

{ #category : 'accessing' }
LDPrefixes >> size [

	^ namespaces size
]
