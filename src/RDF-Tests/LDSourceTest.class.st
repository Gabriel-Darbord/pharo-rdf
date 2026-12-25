Class {
	#name : 'LDSourceTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-Formats',
	#package : 'RDF-Tests',
	#tag : 'Formats'
}

{ #category : 'tests' }
LDSourceTest >> testByteOrderMark [

	self assert: (LDSource on: #[ 16rEF 16rBB 16rBF 97 ]) next equals: $a.
	self assertEmpty: (LDGraph fromTurtle: #[ 16rEF 16rBB 16rBF ])
]

{ #category : 'tests' }
LDSourceTest >> testBytesThatAreNoText [

	| bytes |
	bytes := ('<a:b> <a:b> "' , String lf , 'ab') asByteArray , #[ 16rFF ].
	self should: [ LDGraph fromTurtle: bytes ] raise: LDSyntaxError withExceptionDo: [ :error |
			self assert: error line equals: 2.
			self assert: error column equals: 3 ]
]

{ #category : 'tests' }
LDSourceTest >> testCharacterCutBetweenTwoPieces [

	0 to: 3 do: [ :shift |
			| text source |
			text := (String new: LDSource pieceSize - shift withAll: $a) , (String with: (Character value: 16r1F600) with: $z).
			source := LDSource on: text utf8Encoded.
			self assert: (source span: LDCharacters plainText) equals: text.
			self assert: source atEnd ]
]

{ #category : 'tests' }
LDSourceTest >> testColumnCountsCharacters [
	"Not bytes."

	self should: [ LDGraph fromNTriples: '<a:b> <a:b> "ééé" ?' utf8Encoded ] raise: LDSyntaxError withExceptionDo: [ :error |
			self assert: error line equals: 1.
			self assert: error column equals: 19 ]
]

{ #category : 'tests' }
LDSourceTest >> testEndInsideCharacter [

	self should: [ LDGraph fromTurtle: '# ' asByteArray , #[ 16rC3 ] ] raise: LDSyntaxError
]

{ #category : 'tests' }
LDSourceTest >> testEndsOfLines [
	"A return and a line feed together end one line."

	self
		should: [
				LDGraph fromTurtle: (' {1}{2}{3}{3} x' format: {
							 String crlf.
							 String cr.
							 String lf }) ]
		raise: LDSyntaxError
		withExceptionDo: [ :error |
				self assert: error line equals: 4.
				self assert: error column equals: 2 ]
]

{ #category : 'tests' }
LDSourceTest >> testStreamGivesFactsBeforeItsEnd [
	"The reader does not wait for the whole file."

	| line stream seen |
	line := '<http://example.org/a> <http://example.org/b> <http://example.org/c> .' , String lf.
	stream := (String streamContents: [ :out | 10000 timesRepeat: [ out nextPutAll: line ] ]) readStream.
	seen := false.
	(LDNTriplesReader on: stream) quadsDo: [ :subject :predicate :object :graph |
			seen ifFalse: [ self deny: stream atEnd ].
			seen := true ].
	self assert: seen
]

{ #category : 'tests' }
LDSourceTest >> testWordLongerThanManyPieces [

	| word |
	word := String new: LDSource pieceSize * 3 + 17 withAll: $w.
	self assert: (LDGraph fromTurtle: '<a:b> <a:b> "' , word , '" .') triples anyOne object value equals: word
]
