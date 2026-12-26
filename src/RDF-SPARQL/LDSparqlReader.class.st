"
I read the text of a query or of an update of SPARQL 1.1.

	(LDSparqlReader on: 'ASK { ?s ?p ?o }') readQuery

What I answer is an LDQuery or an LDUpdate. There is no other tree between the text and these objects.

A blank node in a pattern stands for any node, so I make an LDHiddenVariable of it. One label can stand in one block of facts only: my #labels has the block of each.
"
Class {
	#name : 'LDSparqlReader',
	#superclass : 'LDTermReader',
	#instVars : [
		'triples',
		'block',
		'labels',
		'labelNames',
		'takenNames',
		'allowsPaths',
		'allowsVariables',
		'allowsBlankNodes',
		'allowsAggregates',
		'columnStarts'
	],
	#classInstVars : [
		'groupElements'
	],
	#category : 'RDF-SPARQL-Reading',
	#package : 'RDF-SPARQL',
	#tag : 'Reading'
}

{ #category : 'private' }
LDSparqlReader class >> characterOf: aString size: aNumber [
	"Nil when these are not the digits of a character."

	| code |
	(aNumber > 0 and: [ aString size = aNumber and: [ aString allSatisfy: [ :each | LDCharacters isHexDigit: each ] ] ]) ifFalse: [
		^ nil ].
	code := Integer readFrom: aString asUppercase base: 16.
	^ (code > 16r10FFFF or: [ code between: 16rD800 and: 16rDFFF ]) ifFalse: [ Character value: code ]
]

{ #category : 'accessing' }
LDSparqlReader class >> groupElements [
	"What each word does that can begin a part of a group."

	^ groupElements ifNil: [
			  groupElements := Dictionary newFromPairs:
				                   #( 'OPTIONAL' readOptionalIn: 'MINUS' readMinusIn: 'GRAPH' readGraphIn: 'SERVICE' readServiceIn:
				                      'FILTER' readFilterIn: 'BIND' readBindIn: 'VALUES' readValuesIn: ) ]
]

{ #category : 'instance creation' }
LDSparqlReader class >> on: aString [
	"SPARQL replaces \u and \U, with the number of a character after them, before it looks at anything else. Two backslashes in a string are one character, so what follows them is no such number."

	| text |
	text := aString asString.
	^ super on: ((text includesSubstring: '\u' caseSensitive: false)
			   ifTrue: [ self withoutUnicodeEscapes: text ]
			   ifFalse: [ text ])
]

{ #category : 'accessing' }
LDSparqlReader class >> updateWords [
	"What begins an operation, with the selector that reads the rest."

	^ {
		  ('INSERT' -> #readInsert).
		  ('DELETE' -> #readDelete).
		  ('WITH' -> #readWith).
		  ('LOAD' -> #readLoad).
		  ('CLEAR' -> #readClear).
		  ('DROP' -> #readDrop).
		  ('CREATE' -> #readCreate).
		  ('ADD' -> #readAdd).
		  ('MOVE' -> #readMove).
		  ('COPY' -> #readCopy) } asDictionary
]

{ #category : 'private' }
LDSparqlReader class >> withoutUnicodeEscapes: aString [

	| input |
	input := aString readStream.
	^ String streamContents: [ :output |
			  [ input atEnd ] whileFalse: [
					  | next |
					  next := input next.
					  next = $\
						  ifFalse: [ output nextPut: next ]
						  ifTrue: [ self writeEscapeFrom: input on: output ] ] ]
]

{ #category : 'private' }
LDSparqlReader class >> writeEscapeFrom: input on: output [
	"The stream is after a backslash. What is no number of a character stays as it is, for the reader to refuse."

	| kind size digits |
	kind := input next ifNil: [ ^ output nextPut: $\ ].
	size := kind = $u
		        ifTrue: [ 4 ]
		        ifFalse: [
				        kind = $U
					        ifTrue: [ 8 ]
					        ifFalse: [ 0 ] ].
	digits := input next: size.
	(self characterOf: digits size: size) ifNotNil: [ :character | ^ output nextPut: character ].
	output
		nextPut: $\;
		nextPut: kind;
		nextPutAll: digits
]

{ #category : 'private' }
LDSparqlReader >> allowingAggregates: aBoolean do: aBlock [

	| before |
	before := allowsAggregates.
	allowsAggregates := aBoolean.
	^ [ aBlock value ] ensure: [ allowsAggregates := before ]
]

{ #category : 'patterns' }
LDSparqlReader >> beginBlock [
	"From here on, no label of the facts before can be used again."

	block := Object new
]

{ #category : 'private' }
LDSparqlReader >> checkColumn: anAssociation forKeys: aSet at: anIndex [
	"In a query with groups, only the keys have one value for a group. The others can stand in an aggregate only."

	(anAssociation value ifNil: [ anAssociation key ]) variablesOutsideAggregatesDo: [ :each |
			(aSet includes: each) ifFalse: [
				source signal: 'The variable ?' , each name , ' is no key of GROUP BY, so it can stand in an aggregate only.' at: anIndex ] ]
]

{ #category : 'checking' }
LDSparqlReader >> checkColumnsOf: aQuery [
	"Rules about the variables of SELECT that no grammar can say. VALUES after the query is joined before AS gives its values."

	| seen keys |
	aQuery projection ifNil: [
			aQuery groupKeys ifNotEmpty: [ self refuse: 'SELECT * cannot be used with GROUP BY.' ].
			^ self ].
	seen := aQuery pattern variables.
	aQuery groupKeys do: [ :each | each key ifNotNil: [ :variable | seen add: variable ] ].
	keys := aQuery groupKeys collect: [ :each | each key ] as: Set.
	aQuery values ifNotNil: [ :table |
			table variablesDo: [ :each |
					seen add: each.
					keys add: each ] ].
	aQuery projection with: (columnStarts at: aQuery) do: [ :each :start |
			aQuery isGrouped ifTrue: [ self checkColumn: each forKeys: keys at: start ].
			each value ifNotNil: [
					(seen includes: each key) ifTrue: [ self refuseNewVariable: each key at: start ].
					seen add: each key.
					keys add: each key ] ]
]

{ #category : 'facts' }
LDSparqlReader >> collectFacts: aBlock [

	| before |
	before := triples.
	triples := OrderedCollection new.
	aBlock value.
	^ [ triples asArray ] ensure: [ triples := before ]
]

{ #category : 'blocks' }
LDSparqlReader >> inOwnBlock: aBlock [
	"The labels in the block have nothing to do with the same labels elsewhere."

	| before |
	before := labels.
	labels := Dictionary new.
	self beginBlock.
	^ [ aBlock value ] ensure: [
			  labels := before.
			  self beginBlock ]
]

{ #category : 'initialization' }
LDSparqlReader >> initialize [

	super initialize.
	triples := OrderedCollection new.
	labels := Dictionary new.
	labelNames := Dictionary new.
	takenNames := Set new.
	columnStarts := IdentityDictionary new.
	allowsPaths := false.
	allowsVariables := true.
	allowsBlankNodes := true.
	allowsAggregates := false
]

{ #category : 'nodes' }
LDSparqlReader >> isAtBoolean [

	| word |
	word := self peekWord.
	^ word = 'TRUE' or: [ word = 'FALSE' ]
]

{ #category : 'modifiers' }
LDSparqlReader >> isAtConstraint [
	"Whether a parenthesis or a function comes."

	| word |
	self peek = $( ifTrue: [ ^ true ].
	self isAtIri ifTrue: [ ^ true ].
	word := self peekWord.
	^ (LDFunctions includes: word) or: [ (LDAggregate names includes: word) or: [ word = 'EXISTS' or: [ word = 'NOT' ] ] ]
]

{ #category : 'nodes' }
LDSparqlReader >> isAtIri [

	| next |
	next := self peek ifNil: [ ^ false ].
	next = $< ifTrue: [ ^ true ].
	self readWord.
	next := source peek.
	source returnToToken.
	^ next = $:
]

{ #category : 'paths' }
LDSparqlReader >> isAtNameOfVariable [
	"The source is at a question mark. It can end a path, or begin a variable."

	| next |
	next := source peekAt: 1.
	^ next isNotNil and: [ self canBeginLocalName: next ]
]

{ #category : 'facts' }
LDSparqlReader >> isAtNode [
	"Whether a fact begins here."

	| next word |
	next := self peek ifNil: [ ^ false ].
	('<?$_:"''[(' includes: next) ifTrue: [ ^ true ].
	self isAtNumber ifTrue: [ ^ true ].
	(LDCharacters isNameStart: next) ifFalse: [ ^ false ].
	word := self readWord.
	next := source peek.
	source returnToToken.
	^ next = $: or: [ word asLowercase = 'true' or: [ word asLowercase = 'false' ] ]
]

{ #category : 'nodes' }
LDSparqlReader >> isAtNumber [

	| next |
	next := self peek ifNil: [ ^ false ].
	(LDCharacters isAsciiDigit: next) ifTrue: [ ^ true ].
	('+-.' includes: next) ifFalse: [ ^ false ].
	next := source peekAt: 1.
	^ next = $. or: [ next isNotNil and: [ LDCharacters isAsciiDigit: next ] ]
]

{ #category : 'nodes' }
LDSparqlReader >> isAtVariable [

	| next |
	next := self peek.
	^ next = $? or: [ next = $$ ]
]

{ #category : 'facts' }
LDSparqlReader >> isAtVerb [

	| next word |
	next := self peek ifNil: [ ^ false ].
	('<?$:' includes: next) ifTrue: [ ^ true ].
	(allowsPaths and: [ '^!(' includes: next ]) ifTrue: [ ^ true ].
	word := self readWord.
	next := source peek.
	source returnToToken.
	^ next = $: or: [ word = 'a' ]
]

{ #category : 'accessing' }
LDSparqlReader >> maxDepth [
	"The parts of a query are walked through many times, so I allow fewer brackets than a file of facts can have."

	^ 500
]

{ #category : 'words' }
LDSparqlReader >> needEnd [

	self peek ifNotNil: [ source signalExpected: 'the end of the text' ]
]

{ #category : 'words' }
LDSparqlReader >> needWord: aString [

	(self skipWord: aString) ifFalse: [ source signalExpected: 'the word ' , aString ]
]

{ #category : 'nodes' }
LDSparqlReader >> newName [

	| number |
	number := takenNames size + 1.
	[ takenNames includes: 'anon' , number printString ] whileTrue: [ number := number + 1 ].
	^ takenNames add: 'anon' , number printString
]

{ #category : 'nodes' }
LDSparqlReader >> newNode [

	allowsBlankNodes ifFalse: [ source signal: 'There can be no blank node here.' ].
	^ LDHiddenVariable named: self newName
]

{ #category : 'nodes' }
LDSparqlReader >> nodeLabeled: aString [
	"The variable for a label. The label can come again in the same block of facts only."

	allowsBlankNodes ifFalse: [ source signal: 'There can be no blank node here.' ].
	(labels at: aString ifAbsentPut: [ block ]) == block ifFalse: [
		source signal: 'The label "{1}" is already used in another group of facts.' format: { aString } ].
	^ LDHiddenVariable named: (labelNames at: aString ifAbsentPut: [
				   (takenNames includes: aString)
					   ifTrue: [ self newName ]
					   ifFalse: [ takenNames add: aString ] ])
]

{ #category : 'words' }
LDSparqlReader >> peek [
	"The next character that is no space, or nil at the end."

	source skipSpaces.
	^ source peek
]

{ #category : 'words' }
LDSparqlReader >> peekWord [
	"The next word in uppercase, without going over it. It is empty when no word comes, or when it is the prefix of a name."

	| word |
	source skipSpaces.
	word := self readWord.
	source peek = $: ifTrue: [ word := '' ].
	source returnToToken.
	^ word asUppercase
]

{ #category : 'updates' }
LDSparqlReader >> readAdd [

	^ self readTransfer: LDAdd
]

{ #category : 'expressions' }
LDSparqlReader >> readAggregate: aWord [

	| aggregate isDistinct |
	allowsAggregates ifFalse: [ source signal: 'There can be no aggregate here.' ].
	self needWord: aWord.
	self need: $(.
	isDistinct := self skipWord: 'DISTINCT'.
	aggregate := (aWord = 'COUNT' and: [ self skipIfNext: $* ])
		             ifTrue: [ LDAggregate countAll ]
		             ifFalse: [
		             LDAggregate named: aWord on: (self allowingAggregates: false do: [ self nest: [ self readExpression ] ]) ].
	isDistinct ifTrue: [ aggregate distinct ].
	(aWord = 'GROUP_CONCAT' and: [ self skipIfNext: $; ]) ifTrue: [
			self needWord: 'SEPARATOR'.
			self need: $=.
			(self peek = $" or: [ self peek = $' ]) ifFalse: [ source signalExpected: 'a text' ].
			aggregate separator: self readString ].
	self need: $).
	^ aggregate
]

{ #category : 'expressions' }
LDSparqlReader >> readArguments [
	"Expressions in parentheses, with commas between them."

	| found |
	self need: $(.
	(self skipIfNext: $)) ifTrue: [ ^ #(  ) ].
	self peekWord = 'DISTINCT' ifTrue: [ self refuse: 'DISTINCT is for aggregates only.' ].
	found := OrderedCollection new.
	self nest: [
			[
				found add: self readExpression.
				self skipIfNext: $, ] whileTrue ].
	self need: $).
	^ found asArray
]

{ #category : 'patterns' }
LDSparqlReader >> readBetween: aCharacter and: otherCharacter each: aBlock [

	self need: aCharacter.
	^ Array streamContents: [ :found | [ self skipIfNext: otherCharacter ] whileFalse: [ found nextPut: aBlock value ] ]
]

{ #category : 'patterns' }
LDSparqlReader >> readBindIn: aGroup [

	| naming start |
	self peek.
	start := source position.
	naming := self allowingAggregates: false do: [ self readNaming ].
	(aGroup scope includes: naming key) ifTrue: [ self refuseNewVariable: naming key at: start ].
	aGroup bind: naming value as: naming key.
	self beginBlock
]

{ #category : 'nodes' }
LDSparqlReader >> readBoolean [

	^ LDLiteral lexical: self readWord asLowercase datatype: LDXsd boolean
]

{ #category : 'facts' }
LDSparqlReader >> readBracketsAbout: aNode [

	source next.
	(self skipIfNext: $]) ifTrue: [ ^ aNode ].
	self nest: [ self readFactsAbout: aNode ].
	self need: $].
	^ aNode
]

{ #category : 'expressions' }
LDSparqlReader >> readCall [

	| iri |
	self peekWord ifNotEmpty: [ :word | ^ self readCallOf: word ].
	(self isAtNode and: [ ('?$_"''[' includes: self peek) not and: [ self isAtNumber not ] ]) ifFalse: [
		source signalExpected: 'an expression in parentheses or a function' ].
	iri := self readIri.
	self peek = $( ifFalse: [ source signalExpected: '"("' ].
	^ LDIriCall on: iri with: self readArguments
]

{ #category : 'expressions' }
LDSparqlReader >> readCallOf: aWord [

	| arguments |
	(LDAggregate names includes: aWord) ifTrue: [ ^ self readAggregate: aWord ].
	aWord = 'EXISTS' ifTrue: [
			self needWord: 'EXISTS'.
			^ LDExistsTest on: self readInnerGroup ].
	aWord = 'NOT' ifTrue: [
			self needWord: 'NOT'.
			self needWord: 'EXISTS'.
			^ LDExistsTest notOn: self readInnerGroup ].
	(LDFunctions includes: aWord) ifFalse: [ source signal: 'SPARQL has no function {1}.' format: { aWord } ].
	self needWord: aWord.
	arguments := self readArguments.
	(LDFunctions allows: arguments size argumentsFor: aWord) ifFalse: [
		self refuse: aWord , ' does not take ' , arguments size printString , ' arguments.' ].
	(aWord = 'BOUND' and: [ arguments first isVariable not ]) ifTrue: [ self refuse: 'BOUND takes a variable.' ].
	^ LDFunctionCall named: aWord with: arguments
]

{ #category : 'updates' }
LDSparqlReader >> readClear [

	^ self readTargetOf: LDClear
]

{ #category : 'reading' }
LDSparqlReader >> readColumn [

	^ self isAtVariable
		  ifTrue: [ self readVariable -> nil ]
		  ifFalse: [ self allowingAggregates: true do: [ self readNaming ] ]
]

{ #category : 'expressions' }
LDSparqlReader >> readComparison [

	| expression |
	expression := self readSum.
	self readComparisonOperator ifNotNil: [ :operator | ^ LDComparison operator: operator with: expression with: self readSum ].
	self peekWord = 'IN' ifTrue: [
			self needWord: 'IN'.
			^ LDMembership on: expression in: self readArguments ].
	self peekWord = 'NOT' ifTrue: [
			self needWord: 'NOT'.
			self needWord: 'IN'.
			^ (LDMembership on: expression in: self readArguments)
				  negate;
				  yourself ].
	^ expression
]

{ #category : 'expressions' }
LDSparqlReader >> readComparisonOperator [
	"One of = != < > <= >=, or nil."

	(self skipIfNext: $=) ifTrue: [ ^ #= ].
	(source skipIf: $!) ifTrue: [
			(source skipIf: $=) ifFalse: [ source signalExpected: '"="' ].
			^ #'!=' ].
	(source skipIf: $<) ifTrue: [
			self refuseIriAfterLess.
			^ (source skipIf: $=)
				  ifTrue: [ #'<=' ]
				  ifFalse: [ #< ] ].
	(source skipIf: $>) ifTrue: [
			^ (source skipIf: $=)
				  ifTrue: [ #'>=' ]
				  ifFalse: [ #> ] ].
	^ nil
]

{ #category : 'expressions' }
LDSparqlReader >> readConjunction [

	| expression |
	expression := self readComparison.
	[ self skipIfNext: $& ] whileTrue: [
			(source skipIf: $&) ifFalse: [ source signalExpected: 'a second "&"' ].
			expression := LDAnd with: expression with: self readComparison ].
	^ expression
]

{ #category : 'expressions' }
LDSparqlReader >> readConstraint [
	"What can stand after FILTER and HAVING: an expression in parentheses, or a function."

	self peek = $( ifTrue: [ ^ self readInParentheses ].
	^ self readCall
]

{ #category : 'reading' }
LDSparqlReader >> readConstruct [
	"Without a template, the pattern is also the template. Then it has only facts."

	| query |
	query := LDConstruct new.
	self peek = ${ ifTrue: [
			query template: self readTemplateInItsOwnBlock.
			self readDatasetOf: query.
			self readWhereOf: query.
			self readModifiersOf: query.
			^ query ].
	self readDatasetOf: query.
	self needWord: 'WHERE'.
	self beginBlock.
	query template: self readTemplate.
	query setPattern: (LDJoin allOf: query template).
	self readModifiersOf: query.
	^ query
]

{ #category : 'updates' }
LDSparqlReader >> readCopy [

	^ self readTransfer: LDCopy
]

{ #category : 'modifiers' }
LDSparqlReader >> readCountAfter: aWord [

	(self skipWord: aWord) ifFalse: [ ^ nil ].
	(self peek isNotNil and: [ LDCharacters isAsciiDigit: self peek ]) ifFalse: [ source signalExpected: 'a number' ].
	^ (self readWhile: [ :each | LDCharacters isAsciiDigit: each ]) asInteger
]

{ #category : 'updates' }
LDSparqlReader >> readCreate [

	^ self readSilentThen: [
			  self needWord: 'GRAPH'.
			  LDCreate graph: self readIri ]
]

{ #category : 'updates' }
LDSparqlReader >> readDataWithBlankNodes: aBoolean [

	^ self
		  with: [ self readFactsAndGraphs ]
		  allowingPaths: false
		  variables: false
		  blankNodes: aBoolean
]

{ #category : 'reading' }
LDSparqlReader >> readDatasetOf: aQuery [

	[ self skipWord: 'FROM' ] whileTrue: [
			(self skipWord: 'NAMED')
				ifTrue: [ aQuery fromNamed: self readIri ]
				ifFalse: [ aQuery from: self readIri ] ]
]

{ #category : 'nodes' }
LDSparqlReader >> readDatatype [

	^ self readIri
]

{ #category : 'updates' }
LDSparqlReader >> readDelete [

	(self skipWord: 'DATA') ifTrue: [
			^ LDModify new
				  setDeletions: (self readDataWithBlankNodes: false);
				  yourself ].
	(self skipWord: 'WHERE') ifTrue: [
			| facts |
			facts := self readDeletedFacts.
			^ (LDModify on: (LDJoin allOf: facts))
				  setDeletions: facts;
				  yourself ].
	^ self readRestOfModify: self readDeleteAndInsert
]

{ #category : 'updates' }
LDSparqlReader >> readDeleteAndInsert [

	| operation |
	operation := LDModify new.
	operation setDeletions: self readDeletedFacts.
	(self skipWord: 'INSERT') ifTrue: [ operation setInsertions: self readInsertedFacts ].
	^ operation
]

{ #category : 'updates' }
LDSparqlReader >> readDeletedFacts [
	"A blank node would stand for any node here, so it is not allowed."

	^ self
		  with: [ self readFactsAndGraphs ]
		  allowingPaths: false
		  variables: true
		  blankNodes: false
]

{ #category : 'reading' }
LDSparqlReader >> readDescribe [

	| query found |
	query := LDDescribe new.
	(self skipIfNext: $*) ifFalse: [
			found := OrderedCollection new.
			[ self isAtVariable or: [ self isAtIri ] ] whileTrue: [ found add: self readVariableOrIri ].
			found ifEmpty: [ source signalExpected: 'a variable, an IRI or "*"' ].
			query nodes: found asArray ].
	self readDatasetOf: query.
	(self peek = ${ or: [ self peekWord = 'WHERE' ])
		ifTrue: [ self readWhereOf: query ]
		ifFalse: [ query setPattern: LDJoin none ].
	self readModifiersOf: query.
	^ query
]

{ #category : 'updates' }
LDSparqlReader >> readDrop [

	^ self readTargetOf: LDDrop
]

{ #category : 'patterns' }
LDSparqlReader >> readElementIn: aGroup [
	"Answer false when the group ends here."

	| word selector |
	self peek = ${ ifTrue: [
			aGroup add: self readUnion.
			^ true ].
	word := self peekWord.
	selector := self class groupElements at: word ifAbsent: [
			            self peek = $} ifTrue: [ ^ false ].
			            source signalExpected: 'a fact, a part of a pattern, or "}"' ].
	source skip: word size.
	self perform: selector with: aGroup.
	^ true
]

{ #category : 'expressions' }
LDSparqlReader >> readExpression [

	| expression |
	expression := self readConjunction.
	[ self skipIfNext: $| ] whileTrue: [
			(source skipIf: $|) ifFalse: [ source signalExpected: 'a second "|"' ].
			expression := LDOr with: expression with: self readConjunction ].
	^ expression
]

{ #category : 'facts' }
LDSparqlReader >> readFacts [
	"A node with its predicates and objects. Brackets or a list with something inside can stand alone."

	| next count node |
	next := self peek.
	count := triples size.
	node := self readNode.
	((next = $[ or: [ next = $( ]) and: [ triples size > count and: [ self isAtVerb not ] ]) ifTrue: [ ^ self ].
	self readFactsAbout: node
]

{ #category : 'facts' }
LDSparqlReader >> readFactsAbout: aNode [

	[
		| verb |
		verb := self readVerb.
		[
			triples add: (LDPattern subject: aNode verb: verb object: self readNode).
			self skipIfNext: $, ] whileTrue.
		self peek = $; ] whileTrue: [
			[ self skipIfNext: $; ] whileTrue.
			self isAtVerb ifFalse: [ ^ self ] ]
]

{ #category : 'updates' }
LDSparqlReader >> readFactsAndGraphs [
	"Facts between two braces, some of them in GRAPH with braces of its own."

	^ self collectFacts: [
			  self need: ${.
			  self readFactsUntilOther.
			  [ self skipWord: 'GRAPH' ] whileTrue: [
					  triples add: (LDGraphPattern name: self readVariableOrIri pattern: (LDJoin allOf: self readTemplate)).
					  self skipIfNext: $..
					  self readFactsUntilOther ].
			  self need: $} ]
]

{ #category : 'facts' }
LDSparqlReader >> readFactsUntilOther [
	"Facts with points between them, up to something else."

	[
		self isAtNode ifFalse: [ ^ self ].
		self readFacts.
		self skipIfNext: $. ] whileTrue
]

{ #category : 'patterns' }
LDSparqlReader >> readFilterIn: aGroup [
	"The facts before and after a FILTER are one block."

	| before |
	before := block.
	aGroup addCondition: (self allowingAggregates: false do: [ self readConstraint ]).
	block := before
]

{ #category : 'patterns' }
LDSparqlReader >> readGraphIn: aGroup [

	aGroup add: (LDGraphPattern name: self readVariableOrIri pattern: self readGroup)
]

{ #category : 'updates' }
LDSparqlReader >> readGraphOrDefault [

	(self skipWord: 'DEFAULT') ifTrue: [ ^ nil ].
	self skipWord: 'GRAPH'.
	^ self readIri
]

{ #category : 'patterns' }
LDSparqlReader >> readGroup [
	"The pattern between two braces, with a new block of facts inside and after it."

	| pattern |
	self need: ${.
	pattern := self nest: [
			           self beginBlock.
			           self peekWord = 'SELECT'
				           ifTrue: [ LDSubquery on: self readSubselect ]
				           ifFalse: [ self readGroupElements ] ].
	self need: $}.
	self beginBlock.
	^ pattern
]

{ #category : 'patterns' }
LDSparqlReader >> readGroupElements [

	| group |
	group := LDGroupBuilder new.
	[
		(self collectFacts: [ self readFactsUntilOther ]) do: [ :each | group add: each ].
		self readElementIn: group ] whileTrue: [ self skipIfNext: $. ].
	^ group pattern
]

{ #category : 'modifiers' }
LDSparqlReader >> readGroupKeyOf: aQuery [

	| start |
	self isAtVariable ifTrue: [ ^ self readVariable ].
	self peek = $( ifFalse: [ ^ self readHaving ].
	start := source position.
	^ self readInParenthesesWithName: [ :variable |
		  (aQuery pattern variables includes: variable) ifTrue: [ self refuseNewVariable: variable at: start ] ]
]

{ #category : 'modifiers' }
LDSparqlReader >> readHaving [

	^ self isAtConstraint
		  ifTrue: [ self readConstraint ]
		  ifFalse: [ nil ]
]

{ #category : 'expressions' }
LDSparqlReader >> readInParentheses [

	| expression |
	self need: $(.
	expression := self nest: [ self readExpression ].
	self need: $).
	^ expression
]

{ #category : 'modifiers' }
LDSparqlReader >> readInParenthesesWithName: aBlock [
	"An expression in parentheses. When AS gives it a name, the block checks the name."

	| expression variable |
	self need: $(.
	expression := self nest: [ self readExpression ].
	(self skipWord: 'AS') ifTrue: [
			variable := self readVariable.
			aBlock value: variable ].
	self need: $).
	^ variable ifNil: [ expression ] ifNotNil: [ variable -> expression ]
]

{ #category : 'expressions' }
LDSparqlReader >> readInnerGroup [
	"The pattern of EXISTS. The facts around the expression stay one block, and in the pattern no aggregate is allowed."

	| before |
	before := block.
	^ [ self allowingAggregates: false do: [ self readWherePattern ] ] ensure: [ block := before ]
]

{ #category : 'updates' }
LDSparqlReader >> readInsert [

	(self skipWord: 'DATA') ifTrue: [
			self beginBlock.
			^ LDModify new
				  setInsertions: (self readDataWithBlankNodes: true);
				  yourself ].
	^ self readRestOfModify: (LDModify new
			   setInsertions: self readInsertedFacts;
			   yourself)
]

{ #category : 'updates' }
LDSparqlReader >> readInsertedFacts [

	^ self inOwnBlock: [ self readFactsAndGraphs ]
]

{ #category : 'nodes' }
LDSparqlReader >> readIri [

	| word |
	self peek = $< ifTrue: [ ^ self readIriReference ].
	word := self readWord.
	source peek = $: ifTrue: [ ^ self readNameAfter: word ].
	source returnToToken.
	source signalExpected: 'an IRI'
]

{ #category : 'modifiers' }
LDSparqlReader >> readKeys: aBlock [
	"One key at least. The block answers nil when no key comes."

	| found key |
	found := OrderedCollection new.
	[ (key := aBlock value) isNil ] whileFalse: [ found add: key ].
	found ifEmpty: [ source signalExpected: 'a variable or an expression' ].
	^ found
]

{ #category : 'facts' }
LDSparqlReader >> readList [

	| first last |
	source next.
	[ self skipIfNext: $) ] whileFalse: [
			| node |
			node := self newNode.
			first ifNil: [ first := node ] ifNotNil: [ triples add: (LDTriplePattern subject: last predicate: LDRdf rest object: node) ].
			triples add: (LDTriplePattern subject: node predicate: LDRdf first object: self readNode).
			last := node ].
	first ifNil: [ ^ LDRdf nil ].
	triples add: (LDTriplePattern subject: last predicate: LDRdf rest object: LDRdf nil).
	^ first
]

{ #category : 'updates' }
LDSparqlReader >> readLoad [

	^ self readSilentThen: [
			  | iri |
			  iri := self readIri.
			  LDLoad from: iri to: ((self skipWord: 'INTO') ifTrue: [
						   self needWord: 'GRAPH'.
						   self readIri ]) ]
]

{ #category : 'patterns' }
LDSparqlReader >> readMinusIn: aGroup [

	aGroup addMinus: self readGroup
]

{ #category : 'modifiers' }
LDSparqlReader >> readModifiersOf: aQuery [

	(self skipWord: 'GROUP') ifTrue: [
			self needWord: 'BY'.
			aQuery groupBy: (self readKeys: [ self readGroupKeyOf: aQuery ]) ].
	self allowingAggregates: true do: [
			(self skipWord: 'HAVING') ifTrue: [ (self readKeys: [ self readHaving ]) do: [ :each | aQuery having: each ] ].
			(self skipWord: 'ORDER') ifTrue: [
					self needWord: 'BY'.
					aQuery orderBy: (self readKeys: [ self readOrderKey ]) ] ].
	(self readCountAfter: 'LIMIT') ifNotNil: [ :number | aQuery limit: number ].
	(self readCountAfter: 'OFFSET') ifNotNil: [ :number | aQuery offset: number ].
	aQuery limit ifNil: [ (self readCountAfter: 'LIMIT') ifNotNil: [ :number | aQuery limit: number ] ].
	(self skipWord: 'VALUES') ifTrue: [ aQuery values: self readValues ]
]

{ #category : 'updates' }
LDSparqlReader >> readMove [

	^ self readTransfer: LDMove
]

{ #category : 'patterns' }
LDSparqlReader >> readNaming [
	"An expression, AS and a variable, in parentheses. Answer an association from the variable to the expression."

	| expression variable |
	self need: $(.
	expression := self nest: [ self readExpression ].
	self needWord: 'AS'.
	variable := self readVariable.
	self need: $).
	^ variable -> expression
]

{ #category : 'paths' }
LDSparqlReader >> readNegatedPath [
	"With only inverse predicates, no fact is followed forward. With none at all, each fact is."

	| forward backward |
	forward := OrderedCollection new.
	backward := OrderedCollection new.
	(self skipIfNext: $()
		ifFalse: [ self readNegatedStepIn: forward or: backward ]
		ifTrue: [
				(self skipIfNext: $)) ifFalse: [
						[
							self readNegatedStepIn: forward or: backward.
							self skipIfNext: $| ] whileTrue.
						self need: $) ] ].
	^ LDNegatedPath
		  forward: ((forward isNotEmpty or: [ backward isEmpty ]) ifTrue: [ forward ])
		  backward: (backward ifNotEmpty: [ backward ] ifEmpty: [ nil ])
]

{ #category : 'paths' }
LDSparqlReader >> readNegatedStepIn: forward or: backward [

	((self skipIfNext: $^)
		 ifTrue: [ backward ]
		 ifFalse: [ forward ]) add: self readPredicate
]

{ #category : 'nodes' }
LDSparqlReader >> readNode [
	"The subject or the object of a fact."

	| next |
	next := self peek ifNil: [ source signalExpected: 'a term or a variable' ].
	self isAtVariable ifTrue: [ ^ self readVariable ].
	next = $_ ifTrue: [ ^ self readBlankNode ].
	next = $[ ifTrue: [ ^ self readBracketsAbout: self newNode ].
	next = $( ifTrue: [ ^ self nest: [ self readList ] ].
	^ self readTerm
]

{ #category : 'nodes' }
LDSparqlReader >> readOnlyTerm [
	"The text is one term and a point. Without the point, a comment could hide the end of a damaged text."

	| term |
	term := self readTerm.
	(self skipIfNext: $.) ifFalse: [ source signalExpected: 'the end of the term' ].
	self needEnd.
	^ term
]

{ #category : 'updates' }
LDSparqlReader >> readOperation [

	| word selector |
	word := self peekWord.
	selector := self class updateWords at: word ifAbsent: [ source signalExpected: 'an operation such as INSERT, DELETE or LOAD' ].
	source skip: word size.
	^ self perform: selector
]

{ #category : 'patterns' }
LDSparqlReader >> readOptionalIn: aGroup [

	aGroup addOptional: self readGroup
]

{ #category : 'modifiers' }
LDSparqlReader >> readOrderKey [

	self isAtVariable ifTrue: [ ^ self readVariable ].
	(self skipWord: 'ASC') ifTrue: [ ^ self readInParentheses ].
	(self skipWord: 'DESC') ifTrue: [ ^ self readInParentheses -> #descending ].
	^ self readHaving
]

{ #category : 'paths' }
LDSparqlReader >> readPath [
	"Alternatives, with | between them."

	^ self nest: [ self readPathsBetween: $| with: [ self readPathSequence ] as: LDAlternativePath ]
]

{ #category : 'paths' }
LDSparqlReader >> readPathPrimary [

	| path |
	(self skipIfNext: $!) ifTrue: [ ^ self readNegatedPath ].
	(self skipIfNext: $() ifFalse: [ ^ LDLinkPath on: self readPredicate ].
	path := self readPath.
	self need: $).
	^ path
]

{ #category : 'paths' }
LDSparqlReader >> readPathSequence [

	^ self readPathsBetween: $/ with: [ self readPathStep ] as: LDSequencePath
]

{ #category : 'paths' }
LDSparqlReader >> readPathStep [

	(self skipIfNext: $^) ifTrue: [ ^ self readRepeatedPath inverse ].
	^ self readRepeatedPath
]

{ #category : 'paths' }
LDSparqlReader >> readPathsBetween: aCharacter with: aBlock as: aPathClass [

	| first paths |
	first := aBlock value.
	(self skipIfNext: aCharacter) ifFalse: [ ^ first ].
	paths := OrderedCollection with: first.
	[
		paths add: aBlock value.
		self skipIfNext: aCharacter ] whileTrue.
	^ aPathClass of: paths
]

{ #category : 'facts' }
LDSparqlReader >> readPredicate [
	"The letter a alone stands for rdf:type. Only here a small letter is not the same as a capital one."

	self peek = $a ifTrue: [
			| word |
			word := self readWord.
			(word = 'a' and: [ source peek ~= $: ]) ifTrue: [ ^ LDRdf type ].
			source returnToToken ].
	^ self readIri
]

{ #category : 'expressions' }
LDSparqlReader >> readPrimary [

	| next term |
	next := self peek ifNil: [ source signalExpected: 'an expression' ].
	next = $( ifTrue: [ ^ self readInParentheses ].
	self isAtVariable ifTrue: [ ^ self readVariable ].
	(self peekWord isNotEmpty and: [ self isAtBoolean not ]) ifTrue: [ ^ self readCallOf: self peekWord ].
	(self isAtNode and: [ ('_[' includes: next) not ]) ifFalse: [ source signalExpected: 'an expression' ].
	term := self readTerm.
	^ (term isIri and: [ self peek = $( ])
		  ifTrue: [ LDIriCall on: term with: self readArguments ]
		  ifFalse: [ LDConstant on: term ]
]

{ #category : 'expressions' }
LDSparqlReader >> readProduct [

	| expression |
	expression := self readSigned.
	[
		(self skipIfNext: $*)
			ifTrue: [ expression := expression * self readSigned ]
			ifFalse: [
					(self skipIfNext: $/)
						ifTrue: [ expression := expression / self readSigned ]
						ifFalse: [ ^ expression ] ] ] repeat
]

{ #category : 'reading' }
LDSparqlReader >> readPrologue [

	[
		(self skipWord: 'PREFIX')
			ifTrue: [
					self readPrefix.
					true ]
			ifFalse: [
					(self skipWord: 'BASE')
						ifTrue: [
								self readBase.
								true ]
						ifFalse: [ false ] ] ] whileTrue
]

{ #category : 'reading' }
LDSparqlReader >> readQuery [

	| query |
	self readPrologue.
	query := self readQueryAfterPrologue.
	self needEnd.
	^ query
		  prefixes: prefixes;
		  base: base;
		  yourself
]

{ #category : 'reading' }
LDSparqlReader >> readQueryAfterPrologue [

	(self skipWord: 'SELECT') ifTrue: [ ^ self readSelect ].
	(self skipWord: 'CONSTRUCT') ifTrue: [ ^ self readConstruct ].
	(self skipWord: 'DESCRIBE') ifTrue: [ ^ self readDescribe ].
	(self skipWord: 'ASK') ifTrue: [
			| query |
			query := LDAsk new.
			self readDatasetOf: query.
			self readWhereOf: query.
			self readModifiersOf: query.
			^ query ].
	source signalExpected: 'SELECT, CONSTRUCT, DESCRIBE or ASK'
]

{ #category : 'paths' }
LDSparqlReader >> readRepeatedPath [

	| path next |
	path := self readPathPrimary.
	next := self peek.
	next = $* ifTrue: [
			source next.
			^ path zeroOrMore ].
	(next = $+ and: [ self isAtNumber not ]) ifTrue: [
			source next.
			^ path oneOrMore ].
	(next = $? and: [ self isAtNameOfVariable not ]) ifTrue: [
			source next.
			^ path zeroOrOne ].
	^ path
]

{ #category : 'updates' }
LDSparqlReader >> readRestOfModify: anLDModify [

	[ self skipWord: 'USING' ] whileTrue: [
			(self skipWord: 'NAMED')
				ifTrue: [ anLDModify usingNamed: self readIri ]
				ifFalse: [ anLDModify using: self readIri ] ].
	self needWord: 'WHERE'.
	anLDModify setPattern: (self inOwnBlock: [ self readWherePattern ]).
	^ anLDModify
]

{ #category : 'reading' }
LDSparqlReader >> readRestOfSelect: aQuery [

	self readWhereOf: aQuery.
	self readModifiersOf: aQuery.
	self checkColumnsOf: aQuery
]

{ #category : 'patterns' }
LDSparqlReader >> readRowOf: aNumber [

	| row |
	row := self readBetween: $( and: $) each: [ self readTermOrUndefined ].
	row size = aNumber ifFalse: [
			self refuse: ('This row has {1} terms for {2} variables.' format: {
						 row size.
						 aNumber }) ].
	^ row
]

{ #category : 'reading' }
LDSparqlReader >> readSelect [

	| query |
	query := self readSelectHead.
	self readDatasetOf: query.
	self readRestOfSelect: query.
	^ query
]

{ #category : 'reading' }
LDSparqlReader >> readSelectHead [
	"I keep where each column begins, because its rules are checked after the pattern."

	| query columns starts |
	query := LDSelect new.
	(self skipWord: 'DISTINCT')
		ifTrue: [ query distinct ]
		ifFalse: [ (self skipWord: 'REDUCED') ifTrue: [ query reduced ] ].
	(self skipIfNext: $*) ifTrue: [ ^ query ].
	columns := OrderedCollection new.
	starts := OrderedCollection new.
	[ self isAtVariable or: [ self peek = $( ] ] whileTrue: [
			starts add: source position.
			columns add: self readColumn ].
	columns ifEmpty: [ source signalExpected: 'a variable, an expression in parentheses, or "*"' ].
	columnStarts at: query put: starts.
	^ query
		  select: columns;
		  yourself
]

{ #category : 'patterns' }
LDSparqlReader >> readServiceIn: aGroup [

	| isSilent |
	isSilent := self skipWord: 'SILENT'.
	aGroup add: (LDServicePattern name: self readVariableOrIri pattern: self readGroup isSilent: isSilent)
]

{ #category : 'expressions' }
LDSparqlReader >> readSigned [
	"A sign directly before digits belongs to the number."

	(self skipIfNext: $!) ifTrue: [ ^ self readPrimary not ].
	self isAtNumber ifTrue: [ ^ LDConstant on: self readNumber ].
	(self skipIfNext: $-) ifTrue: [ ^ LDArithmetic sign: #- on: self readPrimary ].
	(self skipIfNext: $+) ifTrue: [ ^ LDArithmetic sign: #+ on: self readPrimary ].
	^ self readPrimary
]

{ #category : 'updates' }
LDSparqlReader >> readSilentThen: aBlock [
	"The block answers the operation."

	| isSilent operation |
	isSilent := self skipWord: 'SILENT'.
	operation := aBlock value.
	isSilent ifTrue: [ operation beSilent ].
	^ operation
]

{ #category : 'reading' }
LDSparqlReader >> readSubselect [

	| query |
	self needWord: 'SELECT'.
	query := self readSelectHead.
	self readRestOfSelect: query.
	^ query
]

{ #category : 'expressions' }
LDSparqlReader >> readSum [

	| expression |
	expression := self readProduct.
	[
		(self skipIfNext: $+)
			ifTrue: [ expression := expression + self readProduct ]
			ifFalse: [
					(self skipIfNext: $-)
						ifTrue: [ expression := expression - self readProduct ]
						ifFalse: [ ^ expression ] ] ] repeat
]

{ #category : 'updates' }
LDSparqlReader >> readTargetOf: aClass [

	^ self readSilentThen: [
			  | target |
			  target := aClass targets detect: [ :each | self skipWord: each ] ifNone: [
					            (self skipWord: 'GRAPH') ifFalse: [ source signalExpected: 'GRAPH, DEFAULT, NAMED or ALL' ].
					            self readIri ].
			  aClass new
				  setTarget: target;
				  yourself ]
]

{ #category : 'facts' }
LDSparqlReader >> readTemplate [
	"The facts between two braces. They have no paths. Their blank nodes have nothing to do with those of the patterns."

	^ self collectFacts: [
			  self need: ${.
			  self readFactsUntilOther.
			  self need: $} ]
]

{ #category : 'reading' }
LDSparqlReader >> readTemplateInItsOwnBlock [
	"A label in a template has nothing to do with the same label in the pattern."

	^ self inOwnBlock: [ self readTemplate ]
]

{ #category : 'nodes' }
LDSparqlReader >> readTerm [
	"A term that is no blank node."

	| next |
	next := self peek.
	(next = $" or: [ next = $' ]) ifTrue: [ ^ self readLiteral ].
	self isAtNumber ifTrue: [ ^ self readNumber ].
	self isAtBoolean ifTrue: [ ^ self readBoolean ].
	^ self readIri
]

{ #category : 'patterns' }
LDSparqlReader >> readTermOrUndefined [

	^ (self skipWord: 'UNDEF') ifFalse: [ self readTerm ]
]

{ #category : 'updates' }
LDSparqlReader >> readTransfer: aClass [

	^ self readSilentThen: [
			  | from |
			  from := self readGraphOrDefault.
			  self needWord: 'TO'.
			  aClass from: from to: self readGraphOrDefault ]
]

{ #category : 'patterns' }
LDSparqlReader >> readUnion [

	| first patterns |
	first := self readGroup.
	self peekWord = 'UNION' ifFalse: [ ^ first ].
	patterns := OrderedCollection with: first.
	[ self skipWord: 'UNION' ] whileTrue: [ patterns add: self readGroup ].
	^ LDUnion of: patterns
]

{ #category : 'updates' }
LDSparqlReader >> readUpdate [
	"Prefixes can stand before each operation."

	| operations |
	operations := OrderedCollection new.
	[
		self readPrologue.
		source skipSpaces.
		source peek notNil and: [
				operations add: self readOperation.
				self skipIfNext: $; ] ] whileTrue.
	self needEnd.
	^ (LDUpdate of: operations)
		  prefixes: prefixes;
		  base: base;
		  yourself
]

{ #category : 'patterns' }
LDSparqlReader >> readValues [
	"One variable with its terms, or several in parentheses with rows of terms."

	| columns rows |
	self isAtVariable ifTrue: [
			columns := { self readVariable }.
			rows := self readBetween: ${ and: $} each: [ { self readTermOrUndefined } ].
			^ LDValues of: columns rows: rows ].
	columns := self readBetween: $( and: $) each: [ self readVariable ].
	columns asSet size = columns size ifFalse: [ self refuse: 'A variable can stand only once after VALUES.' ].
	rows := self readBetween: ${ and: $} each: [ self readRowOf: columns size ].
	^ LDValues of: columns rows: rows
]

{ #category : 'patterns' }
LDSparqlReader >> readValuesIn: aGroup [

	aGroup add: self readValues.
	self beginBlock
]

{ #category : 'nodes' }
LDSparqlReader >> readVariable [

	| name |
	self isAtVariable ifFalse: [ source signalExpected: 'a variable' ].
	allowsVariables ifFalse: [ source signal: 'There can be no variable here.' ].
	source next.
	name := self readWhile: [ :each | each ~= $- and: [ LDCharacters isNamePart: each ] ].
	(name isNotEmpty and: [ self canBeginLocalName: name first ]) ifFalse: [ source signalExpected: 'the name of a variable' ].
	^ LDVariable named: name
]

{ #category : 'nodes' }
LDSparqlReader >> readVariableOrIri [

	^ self isAtVariable
		  ifTrue: [ self readVariable ]
		  ifFalse: [ self readIri ]
]

{ #category : 'facts' }
LDSparqlReader >> readVerb [

	self isAtVerb ifFalse: [
			source signalExpected: (allowsPaths
					 ifTrue: [ 'a predicate or a path' ]
					 ifFalse: [ 'a predicate' ]) ].
	self isAtVariable ifTrue: [ ^ self readVariable ].
	^ allowsPaths
		  ifTrue: [ self readPath ]
		  ifFalse: [ self readPredicate ]
]

{ #category : 'reading' }
LDSparqlReader >> readWhereOf: aQuery [
	"The word WHERE can be left out."

	self skipWord: 'WHERE'.
	aQuery setPattern: self readWherePattern
]

{ #category : 'expressions' }
LDSparqlReader >> readWherePattern [

	^ self
		  with: [ self readGroup ]
		  allowingPaths: true
		  variables: true
		  blankNodes: true
]

{ #category : 'updates' }
LDSparqlReader >> readWith [

	| iri operation |
	iri := self readIri.
	operation := (self skipWord: 'INSERT')
		             ifTrue: [
				             LDModify new
					             setInsertions: self readInsertedFacts;
					             yourself ]
		             ifFalse: [
				             self needWord: 'DELETE'.
				             self readDeleteAndInsert ].
	operation with: iri.
	^ self readRestOfModify: operation
]

{ #category : 'words' }
LDSparqlReader >> refuse: aString [
	"The query breaks a rule that is more than the order of its words."

	source beginToken.
	source signal: aString
]

{ #category : 'expressions' }
LDSparqlReader >> refuseIriAfterLess [
	"The longest word counts: <?a&&?b> is an IRI, also where somebody meant to compare."

	source beginToken.
	source span: LDCharacters iriParts.
	source peek = $> ifTrue: [ self refuse: 'From "<" to ">" is an IRI. Put a space after "<" to compare.' ].
	source returnToToken
]

{ #category : 'private' }
LDSparqlReader >> refuseNewVariable: aVariable at: anIndex [

	source signal: 'The variable ?' , aVariable name , ' is already used, so AS cannot give it a value.' at: anIndex
]

{ #category : 'words' }
LDSparqlReader >> skipIfNext: aCharacter [
	"Go over spaces and the character, when it comes next."

	source skipSpaces.
	^ source skipIf: aCharacter
]

{ #category : 'words' }
LDSparqlReader >> skipWord: aString [
	"Go over the word when it comes next, and answer whether it does."

	self peekWord = aString ifFalse: [ ^ false ].
	source skip: aString size.
	^ true
]

{ #category : 'private' }
LDSparqlReader >> with: aBlock allowingPaths: aBoolean variables: variablesAllowed blankNodes: nodesAllowed [
	"Run the block, with other rules about what a fact can have."

	| before |
	before := {
		          allowsPaths.
		          allowsVariables.
		          allowsBlankNodes }.
	allowsPaths := aBoolean.
	allowsVariables := variablesAllowed.
	allowsBlankNodes := nodesAllowed.
	^ [ aBlock value ] ensure: [
			  allowsPaths := before first.
			  allowsVariables := before second.
			  allowsBlankNodes := before third ]
]
