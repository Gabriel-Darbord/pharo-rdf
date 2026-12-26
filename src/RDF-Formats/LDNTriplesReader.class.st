"
I read N-Triples: one fact on each line, without prefixes.

	(LDNTriplesReader on: '<http://example.org/a> <http://example.org/b> ""c"" .')
		quadsDo: [ :subject :predicate :object :graph | Transcript show: object; cr ]
"
Class {
	#name : 'LDNTriplesReader',
	#superclass : 'LDTermReader',
	#category : 'RDF-Formats-Reading',
	#package : 'RDF-Formats',
	#tag : 'Reading'
}

{ #category : 'reading' }
LDNTriplesReader >> read [

	[
		self skipBlanks.
		source atEnd ] whileFalse: [
			source isAtLineEnd
				ifTrue: [ source next ]
				ifFalse: [ self readFact ] ]
]

{ #category : 'reading' }
LDNTriplesReader >> readFact [

	| subject predicate object graph |
	subject := self readSubject.
	self skipBlanks.
	predicate := self readIriReference.
	self skipBlanks.
	object := self readObject.
	self skipBlanks.
	graph := self readGraph.
	self skipBlanks.
	(source skipIf: $.) ifFalse: [ source signalExpected: '"."' ].
	self skipBlanks.
	(source atEnd or: [ source isAtLineEnd ]) ifFalse: [ source signalExpected: 'the end of the line' ].
	self
		emit: subject
		predicate: predicate
		object: object
		graph: graph
]

{ #category : 'reading' }
LDNTriplesReader >> readGraph [

	^ nil
]

{ #category : 'reading' }
LDNTriplesReader >> readObject [

	^ source peek = $"
		  ifTrue: [ self readLiteral ]
		  ifFalse: [ self readSubject ]
]

{ #category : 'strings' }
LDNTriplesReader >> readString [
	"Only one quotation mark on each side."

	source beginToken.
	^ self readShortString: source next
]

{ #category : 'reading' }
LDNTriplesReader >> readSubject [

	source peek = $_ ifTrue: [ ^ self readBlankNode ].
	source peek = $< ifTrue: [ ^ self readIriReference ].
	source signalExpected: 'an IRI or a blank node'
]

{ #category : 'reading' }
LDNTriplesReader >> resolve: aString [
	"This format has no relative IRIs, even when its address is known."

	(LDIriReference isAbsolute: aString) ifFalse: [ source signal: 'The IRI <{1}> is not absolute.' format: { aString } ].
	^ LDIri unchecked: aString
]

{ #category : 'terms' }
LDNTriplesReader >> skipBetweenTokens [

	self skipBlanks
]

{ #category : 'reading' }
LDNTriplesReader >> skipBlanks [
	"Go over spaces and a comment, but stay on the line."

	[ source peek = Character space or: [ source peek = Character tab ] ] whileTrue: [ source skip: 1 ].
	source beginToken.
	(source skipIf: $#) ifTrue: [ source skipLine ]
]
