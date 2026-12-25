"
I read Turtle.

	(LDTurtleReader on: '@prefix ex: <http://example.org/> . ex:ana a ex:Person ; ex:age 31 .')
		quadsDo: [ :subject :predicate :object :graph | Transcript show: object; cr ]
"
Class {
	#name : 'LDTurtleReader',
	#superclass : 'LDTermReader',
	#instVars : [
		'graph'
	],
	#category : 'RDF-Formats-Reading',
	#package : 'RDF-Formats',
	#tag : 'Reading'
}

{ #category : 'facts' }
LDTurtleReader >> isAtVerb [

	| next |
	next := source peek ifNil: [ ^ false ].
	^ next = $< or: [ next = $: or: [ LDCharacters isNameStart: next ] ]
]

{ #category : 'reading' }
LDTurtleReader >> read [

	[
		source skipSpaces.
		source atEnd ] whileFalse: [ self readStatement ]
]

{ #category : 'directives' }
LDTurtleReader >> readBase [

	source skipSpaces.
	self base: self readIriReference
]

{ #category : 'reading' }
LDTurtleReader >> readBlock [
	"In Turtle, a statement that is no directive is always some facts."

	self readFacts.
	self need: $.
]

{ #category : 'facts' }
LDTurtleReader >> readBrackets [

	| node |
	node := LDBlankNode new.
	self readBracketsAbout: node.
	^ node
]

{ #category : 'facts' }
LDTurtleReader >> readBracketsAbout: aNode [
	"The facts in brackets are about this node. Answer whether there are any."

	source next.
	source skipSpaces.
	(source skipIf: $]) ifTrue: [ ^ false ].
	self nest: [ self readFactsAbout: aNode ].
	(source skipIf: $]) ifFalse: [ source signalExpected: '"]"' ].
	^ true
]

{ #category : 'terms' }
LDTurtleReader >> readDatatype [

	| word |
	source peek = $< ifTrue: [ ^ self readIriReference ].
	word := self readWord.
	source peek = $: ifTrue: [ ^ self readNameAfter: word ].
	source returnToToken.
	source signalExpected: 'the IRI of a datatype'
]

{ #category : 'directives' }
LDTurtleReader >> readDirective [

	| word |
	source beginToken.
	source next.
	word := self readWhile: [ :each | LDCharacters isAsciiLetter: each ].
	word = 'prefix' ifTrue: [
			self readPrefix.
			^ self need: $. ].
	word = 'base' ifTrue: [
			self readBase.
			^ self need: $. ].
	source signal: 'This must be @prefix or @base.'
]

{ #category : 'facts' }
LDTurtleReader >> readFacts [
	"A subject with its predicates and objects. Brackets with facts inside can stand alone."

	| subject |
	source peek = $[ ifFalse: [
			subject := self readSubject.
			source skipSpaces.
			^ self readFactsAbout: subject ].
	subject := LDBlankNode new.
	(self readBracketsAbout: subject) ifTrue: [
			source skipSpaces.
			self isAtVerb ifFalse: [ ^ self ] ].
	source skipSpaces.
	self readFactsAbout: subject
]

{ #category : 'facts' }
LDTurtleReader >> readFactsAbout: aSubject [
	"Predicates, each after a semicolon, with their objects."

	[
		self readObjectsOf: aSubject predicate: self readVerb.
		source peek = $; ] whileTrue: [
			[ source skipIf: $; ] whileTrue: [ source skipSpaces ].
			self isAtVerb ifFalse: [ ^ self ] ]
]

{ #category : 'facts' }
LDTurtleReader >> readList [
	"Answer the first node of the list."

	| first last |
	source next.
	[
		source skipSpaces.
		source skipIf: $) ] whileFalse: [
			| node |
			node := LDBlankNode new.
			first ifNil: [ first := node ] ifNotNil: [
					self
						emit: last
						predicate: LDRdf rest
						object: node
						graph: graph ].
			self
				emit: node
				predicate: LDRdf first
				object: self readObject
				graph: graph.
			last := node ].
	first ifNil: [ ^ LDRdf nil ].
	self
		emit: last
		predicate: LDRdf rest
		object: LDRdf nil
		graph: graph.
	^ first
]

{ #category : 'facts' }
LDTurtleReader >> readNameOrBoolean [

	| word |
	word := self readWord.
	source peek = $: ifTrue: [ ^ self readNameAfter: word ].
	(word = 'true' or: [ word = 'false' ]) ifTrue: [ ^ LDLiteral lexical: word datatype: LDXsd boolean ].
	source returnToToken.
	source signalExpected: 'an object'
]

{ #category : 'facts' }
LDTurtleReader >> readObject [

	| next |
	next := source peek ifNil: [ source signalExpected: 'an object' ].
	next = $< ifTrue: [ ^ self readIriReference ].
	(next = $" or: [ next = $' ]) ifTrue: [ ^ self readLiteral ].
	next = $_ ifTrue: [ ^ self readBlankNode ].
	next = $[ ifTrue: [ ^ self readBrackets ].
	next = $( ifTrue: [ ^ self nest: [ self readList ] ].
	((LDCharacters isAsciiDigit: next) or: [ '+-.' includes: next ]) ifTrue: [ ^ self readNumber ].
	^ self readNameOrBoolean
]

{ #category : 'facts' }
LDTurtleReader >> readObjectsOf: aSubject predicate: aPredicate [

	[
		source skipSpaces.
		self
			emit: aSubject
			predicate: aPredicate
			object: self readObject
			graph: graph.
		source skipSpaces.
		source skipIf: $, ] whileTrue
]

{ #category : 'directives' }
LDTurtleReader >> readPrefix [

	| prefix |
	source skipSpaces.
	prefix := self readWord.
	(source skipIf: $:) ifFalse: [ source signalExpected: '":" after the prefix' ].
	source skipSpaces.
	names removeKey: prefix ifAbsent: [ ].
	prefixes at: prefix put: self readIriReference value
]

{ #category : 'reading' }
LDTurtleReader >> readStatement [

	| word |
	source peek = $@ ifTrue: [ ^ self readDirective ].
	word := self readWord.
	(word isEmpty or: [ source peek = $: ]) ifFalse: [ ^ self readStatementAt: word ].
	source returnToToken.
	self readBlock
]

{ #category : 'reading' }
LDTurtleReader >> readStatementAt: aWord [
	"PREFIX and BASE are written without a point at the end, in any case."

	(aWord sameAs: 'PREFIX') ifTrue: [ ^ self readPrefix ].
	(aWord sameAs: 'BASE') ifTrue: [ ^ self readBase ].
	source signal: 'The word "{1}" cannot begin a statement.' format: { aWord }
]

{ #category : 'facts' }
LDTurtleReader >> readSubject [

	| next word |
	next := source peek.
	next = $< ifTrue: [ ^ self readIriReference ].
	next = $_ ifTrue: [ ^ self readBlankNode ].
	next = $( ifTrue: [ ^ self nest: [ self readList ] ].
	word := self readWord.
	source peek = $: ifTrue: [ ^ self readNameAfter: word ].
	source returnToToken.
	source signalExpected: 'a subject'
]

{ #category : 'facts' }
LDTurtleReader >> readVerb [
	"The letter a alone stands for rdf:type."

	| word |
	source peek = $< ifTrue: [ ^ self readIriReference ].
	word := self readWord.
	source peek = $: ifTrue: [ ^ self readNameAfter: word ].
	word = 'a' ifTrue: [ ^ LDRdf type ].
	source returnToToken.
	source signalExpected: 'a predicate'
]
