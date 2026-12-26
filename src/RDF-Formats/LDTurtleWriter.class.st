"
I write Turtle for people to read: with the prefixes of the graph, the facts of a subject together, lists between parentheses, and blank nodes in brackets.

	| graph |
	graph := LDGraph new.
	graph prefixes addCommon.
	graph add: { LDRdf type. LDRdfs label. (LDLiteral string: 'type' language: 'en') }.
	graph asTurtle

A blank node goes in brackets when exactly one fact has it as its object. The others have a label. Brackets are not nested deeper than #maxDepth: then the node gets a label, and its facts come later.
"
Class {
	#name : 'LDTurtleWriter',
	#superclass : 'LDWriter',
	#instVars : [
		'prefixes',
		'names',
		'graph',
		'written',
		'brokenLists',
		'shared',
		'depth'
	],
	#category : 'RDF-Formats-Writing',
	#package : 'RDF-Formats',
	#tag : 'Writing'
}

{ #category : 'instance creation' }
LDTurtleWriter class >> textOf: aTerm with: anLDPrefixes [
	"One term, with short names where the prefixes have them."

	^ String streamContents: [ :stream |
			  (self on: stream)
				  setPrefixes: anLDPrefixes;
				  writeLabelOrTerm: aTerm ]
]

{ #category : 'writing' }
LDTurtleWriter >> begin: aGraphOrDataset [

	prefixes := aGraphOrDataset prefixes.
	names := Dictionary new.
	shared := IdentitySet new.
	depth := 0.
	prefixes keysAndValuesDo: [ :prefix :namespace |
			stream
				nextPutAll: '@prefix ';
				nextPutAll: prefix;
				nextPutAll: ': <';
				nextPutAll: namespace;
				nextPutAll: '> .';
				lf ]
]

{ #category : 'testing' }
LDTurtleWriter >> canBeInBrackets: aTerm [

	^ aTerm isBlankNode and: [ (graph countSubject: nil predicate: nil object: aTerm) = 1 and: [ (shared includes: aTerm) not ] ]
]

{ #category : 'lists' }
LDTurtleWriter >> cellsOfList: aNode [
	"The nodes of a list that can stand between parentheses, or nil. All its nodes have one first, one rest and nothing else, and only the node before them leads to them."

	| cells cell |
	(brokenLists includes: aNode) ifTrue: [ ^ nil ].
	cells := OrderedCollection new.
	cell := aNode.
	[ cell = LDRdf nil ] whileFalse: [
			(self isCell: cell) ifFalse: [
					brokenLists addAll: cells.
					^ nil ].
			cells add: cell.
			cell := (graph objectsOf: cell predicate: LDRdf rest) first ].
	^ cells
]

{ #category : 'lists' }
LDTurtleWriter >> isCell: aTerm [
	"A circle of cells has no fact that leads to it from outside, so this is never asked for one."

	^ (self canBeInBrackets: aTerm) and: [
			  (written includes: aTerm) not and: [
					  (graph countSubject: aTerm predicate: nil object: nil) = 2 and: [
							  (graph countSubject: aTerm predicate: LDRdf first object: nil) = 1 and: [
								  (graph countSubject: aTerm predicate: LDRdf rest object: nil) = 1 ] ] ] ]
]

{ #category : 'terms' }
LDTurtleWriter >> isShort: aLiteral [

	| type text digits |
	type := aLiteral datatype.
	text := aLiteral lexical.
	type = LDXsd boolean ifTrue: [ ^ text = 'true' or: [ text = 'false' ] ].
	(type = LDXsd integer or: [ type = LDXsd decimal or: [ type = LDXsd double ] ]) ifFalse: [ ^ false ].
	aLiteral isIllTyped ifTrue: [ ^ false ].
	digits := LDCharacters isAsciiDigit: text last.
	type = LDXsd integer ifTrue: [ ^ digits ].
	^ digits and: [ (type = LDXsd decimal and: [ text includes: $. ]) or: [ text asLowercase includes: $e ] ]
]

{ #category : 'accessing' }
LDTurtleWriter >> maxDepth [

	^ 50
]

{ #category : 'private' }
LDTurtleWriter >> nest: aBlock [

	depth := depth + 1.
	aBlock value.
	depth := depth - 1
]

{ #category : 'private' }
LDTurtleWriter >> newLine [

	stream lf.
	depth timesRepeat: [ stream tab ]
]

{ #category : 'initialization' }
LDTurtleWriter >> setPrefixes: anLDPrefixes [

	prefixes := anLDPrefixes.
	names := Dictionary new
]

{ #category : 'writing' }
LDTurtleWriter >> write: aGraphOrDataset [

	self begin: aGraphOrDataset.
	self writeGraph: (self needOneGraph: aGraphOrDataset)
]

{ #category : 'writing' }
LDTurtleWriter >> writeBrackets: aNode [

	written add: aNode.
	(graph countSubject: aNode predicate: nil object: nil) = 0 ifTrue: [ ^ stream nextPutAll: '[]' ].
	stream nextPut: $[.
	self nest: [
			self newLine.
			self writeFactsAbout: aNode ].
	self newLine.
	stream nextPut: $]
]

{ #category : 'writing' }
LDTurtleWriter >> writeFactsAbout: aTerm [

	(self predicatesOf: aTerm in: graph)
		do: [ :predicate |
				predicate = LDRdf type
					ifTrue: [ stream nextPut: $a ]
					ifFalse: [ self writeIri: predicate ].
				stream space.
				(self objectsOf: aTerm predicate: predicate in: graph)
					do: [ :object | self writeObject: object ]
					separatedBy: [ stream nextPutAll: ' , ' ] ]
		separatedBy: [
				stream nextPutAll: ' ;'.
				self newLine ]
]

{ #category : 'writing' }
LDTurtleWriter >> writeGraph: aGraph [
	"First the subjects that no fact alone leads to. What is left after them is in circles, or was too deep."

	| subjects |
	graph := aGraph.
	written := IdentitySet new.
	brokenLists := IdentitySet new.
	subjects := self subjectsOf: graph.
	subjects do: [ :each | (self canBeInBrackets: each) ifFalse: [ self writeSubject: each ] ].
	subjects do: [ :each | (each isBlankNode and: [ (written includes: each) not ]) ifTrue: [ self writeSubject: each ] ]
]

{ #category : 'terms' }
LDTurtleWriter >> writeIri: anIri [

	stream nextPutAll: (names at: anIri ifAbsentPut: [ (prefixes shortNameOf: anIri) ifNil: [ anIri asNTriples ] ])
]

{ #category : 'terms' }
LDTurtleWriter >> writeLabelOrTerm: aTerm [

	aTerm isBlankNode ifTrue: [
			^ stream
				  nextPutAll: '_:';
				  nextPutAll: (self labelOf: aTerm) ].
	aTerm isIri ifTrue: [ ^ self writeIri: aTerm ].
	self writeLiteral: aTerm
]

{ #category : 'lists' }
LDTurtleWriter >> writeList: cells [

	written addAll: cells.
	stream nextPutAll: '( '.
	self nest: [
			cells do: [ :cell |
					self writeObject: (graph objectsOf: cell predicate: LDRdf first) first.
					stream space ] ].
	stream nextPut: $)
]

{ #category : 'terms' }
LDTurtleWriter >> writeLiteral: aLiteral [
	"Numbers and booleans stand alone when Turtle reads them back as they are."

	(self isShort: aLiteral) ifTrue: [ ^ stream nextPutAll: aLiteral lexical ].
	stream nextPut: $".
	LDCharacters escape: aLiteral lexical on: stream.
	stream nextPut: $".
	aLiteral writeSuffixOn: stream writingIriWith: [ :iri | self writeIri: iri ]
]

{ #category : 'writing' }
LDTurtleWriter >> writeObject: aTerm [

	aTerm = LDRdf nil ifTrue: [ ^ stream nextPutAll: '()' ].
	((self canBeInBrackets: aTerm) and: [ (written includes: aTerm) not ]) ifFalse: [ ^ self writeLabelOrTerm: aTerm ].
	depth > self maxDepth ifTrue: [ ^ self writeLabelOrTerm: aTerm ].
	(self cellsOfList: aTerm) ifNil: [ self writeBrackets: aTerm ] ifNotNil: [ :cells | self writeList: cells ]
]

{ #category : 'writing' }
LDTurtleWriter >> writeSubject: aTerm [

	self newLine.
	aTerm isBlankNode ifTrue: [ written add: aTerm ].
	(aTerm isBlankNode and: [ (graph countSubject: nil predicate: nil object: aTerm) = 0 and: [ (shared includes: aTerm) not ] ])
		ifTrue: [ stream nextPutAll: '[]' ]
		ifFalse: [ self writeLabelOrTerm: aTerm ].
	stream space.
	self nest: [ self writeFactsAbout: aTerm ].
	stream
		nextPutAll: ' .';
		lf
]
