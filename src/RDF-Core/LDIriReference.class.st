"
I am the five parts of an IRI, or of a relative one. I resolve a relative IRI as RFC 3986 says in its section 5.2.

	(LDIriReference on: 'http://example.org/a/b') resolve: '../c#d'

The URL Standard of the browsers resolves in another way, and changes the text of an IRI. RDF asks for RFC 3986.
"
Class {
	#name : 'LDIriReference',
	#superclass : 'Object',
	#instVars : [
		'scheme',
		'authority',
		'path',
		'query',
		'fragment'
	],
	#category : 'RDF-Core-Terms',
	#package : 'RDF-Core',
	#tag : 'Terms'
}

{ #category : 'testing' }
LDIriReference class >> isAbsolute: aString [
	"Whether the text has a scheme, and only characters that an IRI can have."

	^ (self schemeSizeOf: aString) > 0 and: [ aString noneSatisfy: [ :each | LDCharacters isForbiddenInIri: each ] ]
]

{ #category : 'instance creation' }
LDIriReference class >> on: aString [

	^ self new
		  readFrom: aString;
		  yourself
]

{ #category : 'testing' }
LDIriReference class >> schemeSizeOf: aString [
	"The size of the scheme before the first colon, or 0 when there is none."

	1 to: aString size do: [ :index |
			| character |
			character := aString at: index.
			(LDCharacters isAsciiLetter: character) ifFalse: [
					index = 1 ifTrue: [ ^ 0 ].
					character = $: ifTrue: [ ^ index - 1 ].
					((LDCharacters isAsciiDigit: character) or: [ '+-.' includes: character ]) ifFalse: [ ^ 0 ] ] ].
	^ 0
]

{ #category : 'accessing' }
LDIriReference >> authority [

	^ authority
]

{ #category : 'accessing' }
LDIriReference >> fragment [

	^ fragment
]

{ #category : 'private' }
LDIriReference >> merge: aPath [
	"The path in the directory of mine."

	(authority isNotNil and: [ path isEmpty ]) ifTrue: [ ^ '/' , aPath ].
	^ (path first: (path lastIndexOf: $/)) , aPath
]

{ #category : 'accessing' }
LDIriReference >> path [

	^ path
]

{ #category : 'accessing' }
LDIriReference >> query [

	^ query
]

{ #category : 'initialization' }
LDIriReference >> readFrom: aString [
	"Take the parts as the expression in appendix B of RFC 3986 does. A part that is not there is nil, but the path is always there."

	| rest index |
	rest := aString.
	index := rest indexOf: $#.
	index > 0 ifTrue: [
			fragment := rest allButFirst: index.
			rest := rest first: index - 1 ].
	index := rest indexOf: $?.
	index > 0 ifTrue: [
			query := rest allButFirst: index.
			rest := rest first: index - 1 ].
	index := self class schemeSizeOf: rest.
	index > 0 ifTrue: [
			scheme := rest first: index.
			rest := rest allButFirst: index + 1 ].
	(rest beginsWith: '//') ifTrue: [
			index := rest indexOf: $/ startingAt: 3 ifAbsent: [ rest size + 1 ].
			authority := rest copyFrom: 3 to: index - 1.
			rest := rest allButFirst: index - 1 ].
	path := rest
]

{ #category : 'resolving' }
LDIriReference >> resolve: aString [
	"Answer the absolute IRI that the text names in a document at my address."

	| reference |
	aString ifEmpty: [
			^ self
				  textWithScheme: scheme
				  authority: authority
				  path: path
				  query: query
				  fragment: nil ].
	reference := self class on: aString.
	reference scheme ifNotNil: [ ^ self textOf: reference withScheme: reference scheme authority: reference authority ].
	reference authority ifNotNil: [ ^ self textOf: reference withScheme: scheme authority: reference authority ].
	reference path ifEmpty: [
			^ self
				  textWithScheme: scheme
				  authority: authority
				  path: path
				  query: (reference query ifNil: [ query ])
				  fragment: reference fragment ].
	^ self
		  textWithScheme: scheme
		  authority: authority
		  path: (self withoutDots: ((reference path beginsWith: '/')
					    ifTrue: [ reference path ]
					    ifFalse: [ self merge: reference path ]))
		  query: reference query
		  fragment: reference fragment
]

{ #category : 'accessing' }
LDIriReference >> scheme [

	^ scheme
]

{ #category : 'private' }
LDIriReference >> textOf: aReference withScheme: aScheme authority: anAuthority [

	^ self
		  textWithScheme: aScheme
		  authority: anAuthority
		  path: (self withoutDots: aReference path)
		  query: aReference query
		  fragment: aReference fragment
]

{ #category : 'private' }
LDIriReference >> textWithScheme: aScheme authority: anAuthority path: aPath query: aQuery fragment: aFragment [

	^ String streamContents: [ :stream |
			  aScheme ifNotNil: [
					  stream
						  nextPutAll: aScheme;
						  nextPut: $: ].
			  anAuthority ifNotNil: [
					  stream
						  nextPutAll: '//';
						  nextPutAll: anAuthority ].
			  stream nextPutAll: aPath.
			  aQuery ifNotNil: [
					  stream
						  nextPut: $?;
						  nextPutAll: aQuery ].
			  aFragment ifNotNil: [
					  stream
						  nextPut: $#;
						  nextPutAll: aFragment ] ]
]

{ #category : 'private' }
LDIriReference >> withoutDots: aPath [

	| parts kept isAbsolute |
	(aPath includes: $.) ifFalse: [ ^ aPath ].
	isAbsolute := aPath beginsWith: '/'.
	parts := $/ split: aPath.
	isAbsolute ifTrue: [ parts := parts allButFirst ].
	kept := OrderedCollection new.
	parts withIndexDo: [ :part :index |
			(part = '.' or: [ part = '..' ])
				ifTrue: [
						(part = '..' and: [ kept isNotEmpty ]) ifTrue: [ kept removeLast ].
						index = parts size ifTrue: [ kept add: '' ] ]
				ifFalse: [ kept add: part ] ].
	^ String streamContents: [ :stream |
			  isAbsolute ifTrue: [ stream nextPut: $/ ].
			  kept do: [ :part | stream nextPutAll: part ] separatedBy: [ stream nextPut: $/ ] ]
]
