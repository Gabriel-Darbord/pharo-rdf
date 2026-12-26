"
I read the text of a regular expression, and make the steps of an LDRegex.

Each method that reads a part answers a block. When the block is run, it adds the steps of the part. So a{3} runs the block of the a three times.
"
Class {
	#name : 'LDRegexReader',
	#superclass : 'Object',
	#instVars : [
		'stream',
		'steps',
		'splitCount',
		'groupCount',
		'closedGroups',
		'hasReferences',
		'ignoresCase',
		'dotIsAll',
		'isMultiline',
		'depth',
		'work'
	],
	#category : 'RDF-SPARQL-Functions',
	#package : 'RDF-SPARQL',
	#tag : 'Functions'
}

{ #category : 'instance creation' }
LDRegexReader class >> on: aString flags: flags [

	^ self new setText: aString flags: flags
]

{ #category : 'steps' }
LDRegexReader >> addAlternatives: branches [

	| jumps |
	jumps := OrderedCollection new.
	branches allButLast do: [ :each |
			| choice |
			choice := self reserveStep.
			each value.
			jumps add: self reserveStep.
			self at: choice putChoiceOf: choice + 1 or: steps size + 1 ].
	branches last value.
	jumps do: [ :each | self at: each putJumpTo: steps size + 1 ]
]

{ #category : 'steps' }
LDRegexReader >> addChoiceAt: anIndex toLeaveFor: aStep isShort: aBoolean [

	aBoolean
		ifTrue: [ self at: anIndex putChoiceOf: aStep or: anIndex + 1 ]
		ifFalse: [ self at: anIndex putChoiceOf: anIndex + 1 or: aStep ]
]

{ #category : 'steps' }
LDRegexReader >> addLoop: anAtom isShort: aBoolean [

	| choice |
	choice := self reserveStep.
	anAtom value.
	self at: self reserveStep putJumpTo: choice.
	self addChoiceAt: choice toLeaveFor: steps size + 1 isShort: aBoolean
]

{ #category : 'steps' }
LDRegexReader >> addOnce: anAtom [
	"An atom without steps could be repeated without end."

	work := work + 1.
	work > self maxSize ifTrue: [ self refuse: 'it is too long' ].
	anAtom value
]

{ #category : 'steps' }
LDRegexReader >> addRepeat: anAtom from: minimum to: maximum isShort: aBoolean [

	| choices |
	minimum timesRepeat: [ self addOnce: anAtom ].
	maximum ifNil: [ ^ self addLoop: anAtom isShort: aBoolean ].
	choices := OrderedCollection new.
	maximum - minimum timesRepeat: [
			choices add: self reserveStep.
			self addOnce: anAtom ].
	choices do: [ :each | self addChoiceAt: each toLeaveFor: steps size + 1 isShort: aBoolean ]
]

{ #category : 'steps' }
LDRegexReader >> addStep: aBlock [

	steps size > self maxSize ifTrue: [ self refuse: 'it is too long' ].
	steps add: aBlock
]

{ #category : 'steps' }
LDRegexReader >> at: anIndex putChoiceOf: aStep or: otherStep [

	| number |
	number := splitCount := splitCount + 1.
	steps at: anIndex put: [ :match | match goTo: aStep or: otherStep choice: number ]
]

{ #category : 'steps' }
LDRegexReader >> at: anIndex putJumpTo: aStep [

	steps at: anIndex put: [ :match | match goTo: aStep ]
]

{ #category : 'steps' }
LDRegexReader >> beginningStep [

	^ isMultiline
		  ifTrue: [ [ self addStep: [ :match | match isAtLineBeginning ] ] ]
		  ifFalse: [ [ self addStep: [ :match | match isAtBeginning ] ] ]
]

{ #category : 'classes' }
LDRegexReader >> categoriesIn: aString [
	"Unicode has 30 categories. The first letter of the name is for a family of them."

	^ #( Lu Ll Lt Lm Lo Mn Mc Me Nd Nl No Pc Pd Ps Pe Pi Pf Po Sm Sc Sk So Zs Zl Zp Cc Cf Cs Co Cn ) select: [ :each |
		  each beginsWith: aString ]
]

{ #category : 'steps' }
LDRegexReader >> endStep [

	^ isMultiline
		  ifTrue: [ [ self addStep: [ :match | match isAtLineEnd ] ] ]
		  ifFalse: [ [ self addStep: [ :match | match isAtEnd ] ] ]
]

{ #category : 'classes' }
LDRegexReader >> isAtRange [
	"Whether a dash comes that is not the last character of the class, and does not begin a subtraction."

	| after |
	stream peek = $- ifFalse: [ ^ false ].
	stream next.
	after := stream peek.
	stream skip: -1.
	^ after isNotNil and: [ after ~= $] and: [ after ~= $[ ] ]
]

{ #category : 'classes' }
LDRegexReader >> isCategory: aString [

	^ (aString size between: 1 and: 2) and: [ (self categoriesIn: aString) isNotEmpty ]
]

{ #category : 'classes' }
LDRegexReader >> isSpace: aCharacter [

	^ #( 32 9 10 13 ) includes: aCharacter asInteger
]

{ #category : 'steps' }
LDRegexReader >> maxSize [
	"How many steps I can have. A short text can ask for very many, as ((a{99}){99}){99} does."

	^ 20000
]

{ #category : 'classes' }
LDRegexReader >> pointTest [

	^ dotIsAll
		  ifTrue: [ [ :character | true ] ]
		  ifFalse: [ [ :character | character ~= Character lf and: [ character ~= Character cr ] ] ]
]

{ #category : 'private' }
LDRegexReader >> quote: aString [

	^ String streamContents: [ :output |
			  aString do: [ :each |
					  (self specialCharacters includes: each) ifTrue: [ output nextPut: $\ ].
					  output nextPut: each ] ]
]

{ #category : 'reading' }
LDRegexReader >> read [

	| pattern |
	pattern := self readAlternatives.
	stream atEnd ifFalse: [ self refuse: 'a closing parenthesis has no opening one' ].
	pattern value.
	self addStep: [ :match | match finish ].
	^ LDRegex new
		  setSteps: steps asArray
		  splitCount: splitCount
		  groupCount: groupCount
		  hasReferences: hasReferences
		  ignoresCase: ignoresCase
]

{ #category : 'reading' }
LDRegexReader >> readAlternatives [

	| branches |
	branches := OrderedCollection with: self readBranch.
	[ stream peekFor: $| ] whileTrue: [ branches add: self readBranch ].
	^ branches size = 1
		  ifTrue: [ branches first ]
		  ifFalse: [ [ self addAlternatives: branches ] ]
]

{ #category : 'reading' }
LDRegexReader >> readAtom [

	| next |
	next := stream next.
	next = $( ifTrue: [ ^ self readGroup ].
	next = $[ ifTrue: [ ^ self stepWhere: self readClass ].
	next = $\ ifTrue: [ ^ self readEscape ].
	next = $. ifTrue: [ ^ self stepWhere: self pointTest ].
	next = $^ ifTrue: [ ^ self beginningStep ].
	next = $$ ifTrue: [ ^ self endStep ].
	('*+?{}]' includes: next) ifTrue: [ self refuse: 'the character ' , next asString , ' needs a backslash here' ].
	^ self stepFor: next
]

{ #category : 'reading' }
LDRegexReader >> readBranch [

	| pieces |
	pieces := OrderedCollection new.
	[ stream atEnd or: [ '|)' includes: stream peek ] ] whileFalse: [ pieces add: self readPiece ].
	^ [ pieces do: [ :each | each value ] ]
]

{ #category : 'classes' }
LDRegexReader >> readCategory [
	"The name of a category of Unicode between braces, as {Lu} or {L}."

	| name |
	(stream peekFor: ${) ifFalse: [ self refuse: 'a brace must come after \p' ].
	name := stream upTo: $}.
	(self isCategory: name) ifFalse: [ self refuse: 'the kind of characters {' , name , '} is not known' ].
	^ self testForCategories: { name }
]

{ #category : 'classes' }
LDRegexReader >> readClass [
	"A test for what stands between square brackets. The stream is after the first one."

	| isNegated characters ranges tests |
	depth := depth + 1.
	depth > 200 ifTrue: [ self refuse: 'it has too many brackets inside others' ].
	isNegated := stream peekFor: $^.
	characters := Set new.
	ranges := OrderedCollection new.
	tests := OrderedCollection new.
	stream peek = $] ifTrue: [ self refuse: 'there is nothing between the brackets' ].
	[ stream peekFor: $] ] whileFalse: [
			stream atEnd ifTrue: [ self refuse: 'a bracket is not closed' ].
			self skipIfSubtraction ifTrue: [
					^ self
						  testFor: characters
						  ranges: ranges
						  tests: tests
						  isNegated: isNegated
						  without: self readSubtraction ].
			self readClassPartInto: characters ranges: ranges tests: tests ].
	depth := depth - 1.
	^ self
		  testFor: characters
		  ranges: ranges
		  tests: tests
		  isNegated: isNegated
		  without: nil
]

{ #category : 'classes' }
LDRegexReader >> readClassCharacter [
	"Answer nil, after the backslash, when an escape for many characters comes."

	| next |
	next := stream next ifNil: [ self refuse: 'a bracket is not closed' ].
	next = $\ ifTrue: [ ^ self readEscapedCharacter ].
	next = $[ ifTrue: [ self refuse: 'a bracket inside brackets needs a backslash' ].
	^ next
]

{ #category : 'classes' }
LDRegexReader >> readClassPartInto: characters ranges: ranges tests: tests [
	"A character, a range of them, or an escape for many."

	| first last |
	first := self readClassCharacter ifNil: [ ^ tests add: self readEscapedClass ].
	self isAtRange ifFalse: [ ^ characters add: first ].
	stream next.
	last := self readClassCharacter ifNil: [ self refuse: 'a range must end with a character' ].
	first <= last ifFalse: [ self refuse: 'a range goes from a later character to an earlier one' ].
	ranges add: first -> last
]

{ #category : 'reading' }
LDRegexReader >> readCount [

	| digits |
	digits := String streamContents: [ :output |
		          [ stream atEnd not and: [ LDCharacters isAsciiDigit: stream peek ] ] whileTrue: [ output nextPut: stream next ] ].
	(digits size between: 1 and: 9) ifFalse: [ self refuse: 'a number must come after the brace' ].
	^ digits asInteger
]

{ #category : 'reading' }
LDRegexReader >> readCountedRepeat: anAtom [

	| minimum maximum |
	stream next.
	minimum := maximum := self readCount.
	(stream peekFor: $,) ifTrue: [ maximum := stream peek = $} ifFalse: [ self readCount ] ].
	(stream peek = $} and: [ maximum isNil or: [ maximum >= minimum ] ]) ifFalse: [ self refuse: 'the numbers in braces are wrong' ].
	^ self readRepeat: anAtom from: minimum to: maximum
]

{ #category : 'reading' }
LDRegexReader >> readEscape [
	"The stream is after a backslash, outside a class."

	| next |
	next := stream peek ifNil: [ self refuse: 'nothing comes after the backslash' ].
	((LDCharacters isAsciiDigit: next) and: [ next ~= $0 ]) ifTrue: [ ^ self readReference ].
	^ self readEscapedCharacter ifNil: [ self stepWhere: self readEscapedClass ] ifNotNil: [ :character | self stepFor: character ]
]

{ #category : 'reading' }
LDRegexReader >> readEscapedCharacter [
	"The one character that the escape stands for, or nil."

	| next |
	next := stream peek ifNil: [ self refuse: 'nothing comes after the backslash' ].
	(self specialCharacters includes: next) ifTrue: [ ^ stream next ].
	next = $n ifTrue: [
			stream next.
			^ Character lf ].
	next = $r ifTrue: [
			stream next.
			^ Character cr ].
	next = $t ifTrue: [
			stream next.
			^ Character tab ].
	^ nil
]

{ #category : 'classes' }
LDRegexReader >> readEscapedClass [
	"A test for the letter after the backslash. A capital letter is for all other characters."

	| letter test |
	letter := stream next.
	test := self testFor: letter asLowercase.
	^ letter isUppercase
		  ifTrue: [ [ :character | (test value: character) not ] ]
		  ifFalse: [ test ]
]

{ #category : 'reading' }
LDRegexReader >> readGroup [

	| content number |
	depth := depth + 1.
	depth > 200 ifTrue: [ self refuse: 'it has too many parentheses inside others' ].
	(stream peekFor: $?)
		ifTrue: [ (stream peekFor: $:) ifFalse: [ self refuse: 'only a colon can come after (?' ] ]
		ifFalse: [ number := groupCount := groupCount + 1 ].
	content := self readAlternatives.
	(stream peekFor: $)) ifFalse: [ self refuse: 'a parenthesis is not closed' ].
	depth := depth - 1.
	number ifNil: [ ^ content ].
	closedGroups add: number.
	^ [
		  self addStep: [ :match | match mark: number * 2 + 1 ].
		  content value.
		  self addStep: [ :match | match mark: number * 2 + 2 ] ]
]

{ #category : 'reading' }
LDRegexReader >> readPiece [

	| atom next |
	atom := self readAtom.
	next := stream peek.
	next = $* ifTrue: [ ^ self readRepeat: atom from: 0 to: nil ].
	next = $+ ifTrue: [ ^ self readRepeat: atom from: 1 to: nil ].
	next = $? ifTrue: [ ^ self readRepeat: atom from: 0 to: 1 ].
	^ next = ${
		  ifTrue: [ self readCountedRepeat: atom ]
		  ifFalse: [ atom ]
]

{ #category : 'reading' }
LDRegexReader >> readReference [
	"As many digits as give the number of a group that is closed."

	| number |
	number := stream next digitValue.
	[
		stream atEnd not and: [
			(LDCharacters isAsciiDigit: stream peek) and: [ closedGroups includes: number * 10 + stream peek digitValue ] ] ] whileTrue: [
		number := number * 10 + stream next digitValue ].
	(closedGroups includes: number) ifFalse: [ self refuse: 'there is no closed group with the number ' , number printString ].
	hasReferences := true.
	^ [ self addStep: [ :match | match skipGroup: number ] ]
]

{ #category : 'reading' }
LDRegexReader >> readRepeat: anAtom from: minimum to: maximum [
	"The stream is at the last character of the quantifier. A question mark after it makes the match as short as it can be."

	| isShort |
	stream next.
	isShort := stream peekFor: $?.
	(stream atEnd not and: [ '*+?{' includes: stream peek ]) ifTrue: [ self refuse: 'nothing can be repeated here' ].
	^ [
		  self
			  addRepeat: anAtom
			  from: minimum
			  to: maximum
			  isShort: isShort ]
]

{ #category : 'classes' }
LDRegexReader >> readSubtraction [

	| test |
	test := self readClass.
	(stream peekFor: $]) ifFalse: [ self refuse: 'the class that is taken away must come last' ].
	depth := depth - 1.
	^ test
]

{ #category : 'errors' }
LDRegexReader >> refuse: aString [

	LDError signal: 'This is not a regular expression: ' , aString , '.'
]

{ #category : 'steps' }
LDRegexReader >> reserveStep [
	"A place for a step that depends on what comes after it."

	self addStep: nil.
	^ steps size
]

{ #category : 'initialization' }
LDRegexReader >> setText: aString flags: flags [

	| text |
	(flags allSatisfy: [ :each | 'smixq' includes: each ]) ifFalse: [ self refuse: 'the flags can only be s, m, i, x and q' ].
	ignoresCase := flags includes: $i.
	dotIsAll := flags includes: $s.
	isMultiline := flags includes: $m.
	text := (flags includes: $q)
		        ifTrue: [ self quote: aString ]
		        ifFalse: [
				        (flags includes: $x)
					        ifTrue: [ self withoutSpaces: aString ]
					        ifFalse: [ aString ] ].
	stream := text readStream.
	steps := OrderedCollection new.
	closedGroups := Set new.
	splitCount := groupCount := depth := work := 0.
	hasReferences := false
]

{ #category : 'classes' }
LDRegexReader >> skipIfSubtraction [
	"In [a-z-[aeiou]] the class after the second dash is taken away."

	stream peek = $- ifFalse: [ ^ false ].
	stream next.
	(stream peekFor: $[) ifTrue: [ ^ true ].
	stream skip: -1.
	^ false
]

{ #category : 'private' }
LDRegexReader >> specialCharacters [

	^ '\|.?*+(){}[]^$-'
]

{ #category : 'steps' }
LDRegexReader >> stepFor: aCharacter [

	^ (ignoresCase and: [ aCharacter asLowercase ~= aCharacter asUppercase ])
		  ifTrue: [
				  self stepWhere: (self testInAnyCase: [ :character |
						   character = aCharacter or: [ character = aCharacter asLowercase or: [ character = aCharacter asUppercase ] ] ]) ]
		  ifFalse: [ [ self addStep: [ :match | match skipIf: aCharacter ] ] ]
]

{ #category : 'steps' }
LDRegexReader >> stepWhere: aTest [

	^ [ self addStep: [ :match | match skipIfTrue: aTest ] ]
]

{ #category : 'classes' }
LDRegexReader >> testFor: aLetter [

	aLetter = $d ifTrue: [ ^ self testForCategories: #( 'Nd' ) ].
	aLetter = $s ifTrue: [ ^ [ :character | self isSpace: character ] ].
	aLetter = $w ifTrue: [
			| others |
			others := self testForCategories: #( 'P' 'Z' 'C' ).
			^ [ :character | (others value: character) not ] ].
	aLetter = $i ifTrue: [ ^ [ :character | (LDCharacters isNameStart: character) or: [ '_:' includes: character ] ] ].
	aLetter = $c ifTrue: [ ^ [ :character | (LDCharacters isNamePart: character) or: [ '.:' includes: character ] ] ].
	aLetter = $p ifTrue: [ ^ self readCategory ].
	self refuse: 'the letter ' , aLetter asString , ' cannot come after a backslash'
]

{ #category : 'classes' }
LDRegexReader >> testFor: characters ranges: ranges tests: tests isNegated: isNegated without: aTestOrNil [

	| test |
	test := [ :character |
		        (characters includes: character) or: [
				        (ranges anySatisfy: [ :each | character between: each key and: each value ]) or: [
					        tests anySatisfy: [ :each | each value: character ] ] ] ].
	ignoresCase ifTrue: [ test := self testInAnyCase: test ].
	aTestOrNil ifNil: [ ^ [ :character | (test value: character) ~= isNegated ] ].
	^ [ :character | (test value: character) ~= isNegated and: [ (aTestOrNil value: character) not ] ]
]

{ #category : 'classes' }
LDRegexReader >> testForCategories: names [

	| numbers |
	numbers := names flatCollect: [ :name | (self categoriesIn: name) collect: [ :each | Unicode classVarNamed: each ] ].
	^ [ :character | numbers anySatisfy: [ :each | Unicode is: character inCategory: each ] ]
]

{ #category : 'classes' }
LDRegexReader >> testInAnyCase: aBlock [

	^ [ :character |
	  (aBlock value: character) or: [ (aBlock value: character asLowercase) or: [ aBlock value: character asUppercase ] ] ]
]

{ #category : 'private' }
LDRegexReader >> withoutSpaces: aString [
	"The spaces in a class of characters stay."

	| level isEscaped |
	level := 0.
	isEscaped := false.
	^ aString select: [ :each |
			  isEscaped
				  ifTrue: [ isEscaped := false ]
				  ifFalse: [
						  each = $\ ifTrue: [ isEscaped := true ].
						  each = $[ ifTrue: [ level := level + 1 ].
						  each = $] ifTrue: [ level := level - 1 ] ].
			  level > 0 or: [ (self isSpace: each) not ] ]
]
