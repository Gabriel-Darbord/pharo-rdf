"
I read TriG: as Turtle, and facts between braces are in the graph whose name comes before.

	(LDTriGReader on: '@prefix ex: <http://example.org/> . ex:g { ex:ana ex:age 31 }')
		quadsDo: [ :subject :predicate :object :graph | Transcript show: graph; cr ]
"
Class {
	#name : 'LDTriGReader',
	#superclass : 'LDTurtleReader',
	#category : 'RDF-Formats-Reading',
	#package : 'RDF-Formats',
	#tag : 'Reading'
}

{ #category : 'reading' }
LDTriGReader >> readBlock [
	"Braces, a graph with its name, or facts of the default graph. Only the character after the first term tells the last two apart."

	| subject isAlone |
	source peek = ${ ifTrue: [ ^ self readGraphNamed: nil ].
	isAlone := false.
	source peek = $( ifTrue: [ ^ super readBlock ].
	source peek = $[
		ifTrue: [
				subject := LDBlankNode new.
				isAlone := self readBracketsAbout: subject ]
		ifFalse: [ subject := self readSubject ].
	source skipSpaces.
	(source peek = ${ and: [ isAlone not ]) ifTrue: [ ^ self readGraphNamed: subject ].
	(isAlone and: [ self isAtVerb not ]) ifFalse: [ self readFactsAbout: subject ].
	self need: $.
]

{ #category : 'reading' }
LDTriGReader >> readGraphName [
	"An IRI, a blank node with a label, or empty brackets."

	source peek = $[ ifFalse: [
			source peek = $( ifTrue: [ source signalExpected: 'the name of a graph' ].
			^ self readSubject ].
	source next.
	self need: $].
	^ LDBlankNode new
]

{ #category : 'reading' }
LDTriGReader >> readGraphNamed: aName [

	self need: ${.
	graph := aName.
	[
		source skipSpaces.
		source skipIf: $} ] whileFalse: [
			self readFacts.
			source skipSpaces.
			(source skipIf: $.) ifFalse: [ source peek = $} ifFalse: [ source signalExpected: '"." or "}"' ] ] ].
	graph := nil
]

{ #category : 'reading' }
LDTriGReader >> readStatementAt: aWord [

	(aWord sameAs: 'GRAPH') ifFalse: [ ^ super readStatementAt: aWord ].
	source skipSpaces.
	self readGraphNamed: self readGraphName
]
