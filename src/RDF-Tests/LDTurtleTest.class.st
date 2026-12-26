Class {
	#name : 'LDTurtleTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-Formats',
	#package : 'RDF-Tests',
	#tag : 'Formats'
}

{ #category : 'asserting' }
LDTurtleTest >> assert: aText failsAtLine: aLine column: aColumn with: aPart [

	self should: [ LDDataset new read: aText as: LDFormat triG ] raise: LDSyntaxError withExceptionDo: [ :error |
			self
				assert: {
						error line.
						error column }
				equals: {
						aLine.
						aColumn }.
			self assert: (error messageText includesSubstring: aPart) description: [ error messageText ] ]
]

{ #category : 'tests' }
LDTurtleTest >> testBlankNodeIsSharedByGraphs [

	| dataset |
	dataset := LDDataset fromTriG: '_:x <a:p> 1 . <a:g> { _:x <a:p> 2 }'.
	self assert: (dataset quads collect: [ :each | each subject ] as: Set) size equals: 1
]

{ #category : 'tests' }
LDTurtleTest >> testBlankNodesOfTwoFilesAreDifferent [

	| graph |
	graph := LDGraph new.
	2 timesRepeat: [ graph read: '_:x <a:p> 1 .' as: LDFormat turtle ].
	self assert: graph size equals: 2
]

{ #category : 'tests' }
LDTurtleTest >> testDeepBrackets [

	| open |
	open := String new: 5000 withAll: $(.
	self
		assert: (LDGraph fromTurtle: ('<a:b> <a:b> {1}{2} .' format: {
						  open.
						  (open copyReplaceAll: '(' with: ')') })) size
		equals: 9999.
	self
		should: [ LDGraph fromTurtle: '<a:b> <a:b> ' , (String new: 100000 withAll: $() ]
		raise: LDSyntaxError
		withExceptionDo: [ :error | self assert: (error messageText includesSubstring: 'Too many brackets') ]
]

{ #category : 'tests' }
LDTurtleTest >> testErrorNamesThePlace [

	| lines |
	lines := [ :parts | String lf join: parts ].
	self
		assert: (lines value: #( '@prefix ex: <http://example.org/> .' 'ex:a ex:b ex:c' 'ex:d ex:e ex:f .' ))
		failsAtLine: 3
		column: 1
		with: '"."'.
	self
		assert: (lines value: #( '' '  foo:a <a:b> 1 .' ))
		failsAtLine: 2
		column: 3
		with: 'foo:'.
	self
		assert: '<a:b> <a:b> "abc'
		failsAtLine: 1
		column: 17
		with: 'ends'.
	self
		assert: '<a:b> <a b> 1 .'
		failsAtLine: 1
		column: 9
		with: 'space'.
	self
		assert: '<a:b> "p" 1 .'
		failsAtLine: 1
		column: 7
		with: ''.
	self
		assert: '<a:b> <a:b> [ <a:b> 1 .'
		failsAtLine: 1
		column: 23
		with: ''.
	self
		assert: '<a:b> <a:b> ( 1 2'
		failsAtLine: 1
		column: 18
		with: ''.
	self
		assert: '<a:g> { <a:b> <a:b> 1'
		failsAtLine: 1
		column: 22
		with: ''.
	self
		assert: '<a:b> <a:b> """x'
		failsAtLine: 1
		column: 13
		with: 'no end'
]

{ #category : 'tests' }
LDTurtleTest >> testPrefixesAreKept [

	| graph |
	graph := LDGraph fromTurtle: '@prefix ex: <http://example.org/> . ex:a a ex:B .'.
	self assert: (graph prefixes shortNameOf: 'http://example.org/a') equals: 'ex:a'.
	self assert: (graph asTurtle includesSubstring: 'ex:a a ex:B .')
]

{ #category : 'tests' }
LDTurtleTest >> testRelativeAddress [

	| graph |
	graph := LDGraph new.
	LDFormat turtle read: '<#a> <../b> <?c> .' into: graph base: 'http://example.org/x/y?z'.
	self
		assert: graph asNTriples
		equals: '<http://example.org/x/y?z#a> <http://example.org/b> <http://example.org/x/y?c> .' , String lf.
	self should: [ LDGraph fromTurtle: '<a> <a:b> <a:b> .' ] raise: LDSyntaxError
]

{ #category : 'tests' }
LDTurtleTest >> testSpacesInALiteral [
	"The language, ^^ and the IRI are parts of their own."

	| tagged typed |
	tagged := { '"x" @en'. '"x"	@en' }.
	typed := { '"x"^^ <http://c>'. '"x" ^^<http://c>'. '"x"	^^  <http://c>' }.
	{
		[ :text | LDGraph fromTurtle: text ].
		[ :text | LDGraph fromNTriples: text ] } do: [ :read |
			tagged do: [ :each |
					self
						assert: (read value: '<http://a> <http://b> ' , each , ' .') triples first object
						equals: (LDLiteral string: 'x' language: 'en') ].
			typed do: [ :each |
					self
						assert: (read value: '<http://a> <http://b> ' , each , ' .') triples first object
						equals: (LDLiteral lexical: 'x' datatype: 'http://c' asIri) ] ].
	self
		assert:
			(LDGraph fromTurtle: 'PREFIX : <http://> <http://a> <http://b> "x" # a comment' , String lf , '^^' , String lf , ':c .')
				triples first object
		equals: (LDLiteral lexical: 'x' datatype: 'http://c' asIri).
	{ '"x" @ en'. '"x" ^ ^<http://c>'. '"x" ^^' } do: [ :each |
		self should: [ LDGraph fromTurtle: '<http://a> <http://b> ' , each , ' .' ] raise: LDSyntaxError ].
	self should: [ LDGraph fromNTriples: '<http://a> <http://b> "x"' , String lf , '@en .' ] raise: LDSyntaxError
]

{ #category : 'tests' }
LDTurtleTest >> testTwoNodesWithOneLabelAreWrittenApart [

	| graph |
	graph := LDGraph new.
	2 timesRepeat: [ graph addSubject: (LDBlankNode labeled: 'x') predicate: LDRdf type object: (LDBlankNode labeled: 'x') ].
	self assert: ((LDGraph fromNTriples: graph asNTriples) isIsomorphicTo: graph)
]

{ #category : 'tests' }
LDTurtleTest >> testWritesACircleOfBlankNodes [

	| graph |
	graph := LDGraph fromTurtle: '_:a <a:p> _:b . _:b <a:p> _:a . _:c <a:p> _:c .'.
	self assert: ((LDGraph fromTurtle: graph asTurtle) isIsomorphicTo: graph)
]

{ #category : 'tests' }
LDTurtleTest >> testWritesListsAndBrackets [

	| text |
	text := '@prefix ex: <http://example.org/> .

ex:a ex:list ( 1 2.5 true "x"@en ) ;
	ex:p [
		ex:q "a\nb"
	] .
' withLineEndings: String lf.
	self assert: (LDGraph fromTurtle: text) asTurtle equals: text
]
