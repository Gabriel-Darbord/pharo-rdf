"
I read XML one step after the other, for RDF/XML and for the results of queries. Each #next goes to the next step, whose #kind is #start, #end, #text, or #none after the last element.

	| reader |
	reader := LDXmlReader on: '<a><b c=""1"">text</b></a>'.
	reader next; next.
	reader name local -> (reader attributeAt: 'c')

I check that the text is well formed: that elements close in order, that names have a namespace, that no attribute is there twice. I follow the entities that the text itself declares, up to a limit of size, because a few lines can declare a text without end. I never read another file: an entity in one is an error where it is used.
"
Class {
	#name : 'LDXmlReader',
	#superclass : 'Object',
	#instVars : [
		'source',
		'kind',
		'name',
		'attributes',
		'text',
		'open',
		'entities',
		'expanded',
		'endIsNext',
		'isInside'
	],
	#category : 'RDF-Formats-XML',
	#package : 'RDF-Formats',
	#tag : 'XML'
}

{ #category : 'testing' }
LDXmlReader class >> isCharacter: aCharacter [
	"XML 1.0 has no way to write the others."

	| code |
	code := aCharacter asInteger.
	^ code >= 32
		  ifTrue: [ code < 16rFFFE or: [ code > 16rFFFF ] ]
		  ifFalse: [ code = 9 or: [ code = 10 or: [ code = 13 ] ] ]
]

{ #category : 'testing' }
LDXmlReader class >> isName: aString [
	"Whether it is a name without a colon."

	^ aString isNotEmpty and: [
			  (aString first = $_ or: [ LDCharacters isNameStart: aString first ]) and: [
				  aString allSatisfy: [ :each | each = $. or: [ LDCharacters isNamePart: each ] ] ] ]
]

{ #category : 'instance creation' }
LDXmlReader class >> on: aStringOrStream [

	^ self new setSource: (LDXmlSource on: aStringOrStream)
]

{ #category : 'accessing' }
LDXmlReader class >> xmlNamespace [
	"The prefix xml always stands for it."

	^ 'http://www.w3.org/XML/1998/namespace'
]

{ #category : 'accessing' }
LDXmlReader >> attributeAt: aName [
	"The value of an attribute without a prefix, or nil."

	attributes keysAndValuesDo: [ :each :value | (each isLocal: aName in: '') ifTrue: [ ^ value ] ].
	^ nil
]

{ #category : 'accessing' }
LDXmlReader >> attributes [
	"From LDXmlName to text, in the order of the element. The declarations of namespaces are not in it."

	^ attributes
]

{ #category : 'entities' }
LDXmlReader >> characterOf: aReference [
	"The reference is without its first and its last character."

	^ [ (self class basicNew setPartSource: (LDSource on: aReference allButFirst , ';')) readCharacterReference asString ]
		  on: LDSyntaxError
		  do: [ :error | self signal: error problem ]
]

{ #category : 'reading' }
LDXmlReader >> close [

	name := open removeLast third.
	kind := #end
]

{ #category : 'entities' }
LDXmlReader >> expand: aName on: aStream depth: anInteger [

	| value index |
	index := #( 'amp' 'lt' 'gt' 'quot' 'apos' ) indexOf: aName.
	index > 0 ifTrue: [ ^ aStream nextPut: ('&<>"''' at: index) ].
	value := entities at: aName ifAbsent: [ self signal: 'The entity "{1}" is not declared in this text.' format: { aName } ].
	anInteger > 20 ifTrue: [ self signal: 'The entity "{1}" contains itself, or too many others.' format: { aName } ].
	expanded := expanded + value size + 1.
	expanded > self maxExpanded ifTrue: [ self signal: 'The entities of this text are too long.' ].
	(value includes: $<) ifTrue: [ self signal: 'The entity "{1}" has elements. Only text is supported.' format: { aName } ].
	self expandText: value on: aStream depth: anInteger
]

{ #category : 'entities' }
LDXmlReader >> expandText: aString on: aStream depth: anInteger [

	| input |
	input := aString readStream.
	[ input atEnd ] whileFalse: [
			aStream nextPutAll: (input upTo: $&).
			(input atEnd and: [ aString last ~= $& ]) ifFalse: [
					| reference |
					reference := input upTo: $;.
					(reference beginsWith: '#')
						ifTrue: [ aStream nextPutAll: (self characterOf: reference) ]
						ifFalse: [ self expand: reference on: aStream depth: anInteger + 1 ] ] ]
]

{ #category : 'testing' }
LDXmlReader >> isAtBlankText [

	^ kind = #text and: [ text allSatisfy: [ :each | LDCharacters is: each asInteger in: LDCharacters spaces ] ]
]

{ #category : 'testing' }
LDXmlReader >> isAtEnd [

	^ kind = #end
]

{ #category : 'testing' }
LDXmlReader >> isAtMarkup [
	"Whether a comment or an instruction comes next."

	source beginToken.
	^ (self startsWith: '<!--') or: [ self startsWith: '<?' ]
]

{ #category : 'testing' }
LDXmlReader >> isAtStart [

	^ kind = #start
]

{ #category : 'testing' }
LDXmlReader >> isAtTag [

	^ source peek = $< and: [ (self startsWith: '<![CDATA[') not ]
]

{ #category : 'names' }
LDXmlReader >> isDeclaration: aString [

	^ aString = 'xmlns' or: [ aString beginsWith: 'xmlns:' ]
]

{ #category : 'testing' }
LDXmlReader >> isMarkupInText [
	"Comments, instructions and CDATA are inside of a text, and do not end it."

	^ (source peekAt: 1) = $! or: [ (source peekAt: 1) = $? ]
]

{ #category : 'reading' }
LDXmlReader >> isNextAttribute [
	"Go to the next attribute, or to the end of the element. Spaces must separate attributes."

	| hasSpace |
	hasSpace := source peek isNotNil and: [ LDCharacters is: source peek asInteger in: LDCharacters spaces ].
	source skipAll: LDCharacters spaces.
	(source peek = $/ or: [ source peek = $> ]) ifTrue: [ ^ false ].
	hasSpace ifFalse: [ source signalExpected: 'a space, "/" or ">"' ].
	^ true
]

{ #category : 'accessing' }
LDXmlReader >> kind [

	^ kind
]

{ #category : 'accessing' }
LDXmlReader >> languageAttribute [
	"The value of xml:lang, or nil."

	attributes keysAndValuesDo: [ :each :value | (each isLocal: 'lang' in: self class xmlNamespace) ifTrue: [ ^ value ] ].
	^ nil
]

{ #category : 'entities' }
LDXmlReader >> maxExpanded [
	"How many characters all entities together can become."

	^ 10000000
]

{ #category : 'accessing' }
LDXmlReader >> name [
	"The LDXmlName of the element that starts or ends."

	^ name
]

{ #category : 'names' }
LDXmlReader >> nameFrom: aString in: aDictionary default: aNamespace [
	"The name with its namespace. The default is for a name without a prefix."

	| index prefix |
	index := aString indexOf: $:.
	index = 0 ifTrue: [ ^ LDXmlName new setPrefix: '' local: aString namespace: aNamespace ].
	prefix := aString first: index - 1.
	^ LDXmlName new
		  setPrefix: prefix
		  local: (aString allButFirst: index)
		  namespace: (aDictionary at: prefix ifAbsent: [ self signal: 'The prefix "{1}:" is not declared.' format: { prefix } ])
]

{ #category : 'private' }
LDXmlReader >> need: aString [

	(self startsWith: aString) ifFalse: [ source signalExpected: (aString surroundedBy: '"') ].
	source skip: aString size
]

{ #category : 'reading' }
LDXmlReader >> next [
	"Go to the next step, over comments and instructions."

	self nextOrMarkupOn: (WriteStream on: String new)
]

{ #category : 'private' }
LDXmlReader >> nextCharacter [
	"Each end of a line becomes a line feed."

	| character |
	character := source next.
	(self class isCharacter: character) ifFalse: [ source signalHere: 'XML cannot have the character before this place.' ].
	character = Character cr ifFalse: [ ^ character ].
	source skipIf: Character lf.
	^ Character lf
]

{ #category : 'reading' }
LDXmlReader >> nextElement [
	"Go to the next start or end. Only spaces and comments can be before it."

	[
		self next.
		self isAtBlankText ] whileTrue.
	kind = #text ifTrue: [ self signal: 'Text cannot be here.' ]
]

{ #category : 'reading' }
LDXmlReader >> nextOrMarkupOn: aStream [
	"Go to the next step, and write the comments and the instructions before it on the stream. A comment in a text ends the step."

	endIsNext ifTrue: [
			endIsNext := false.
			^ self close ].
	open isEmpty ifTrue: [
			isInside ifTrue: [ ^ self readAfterRoot ].
			isInside := true.
			^ self readStart ].
	[ self isAtMarkup ] whileTrue: [ self readMarkupOn: aStream ].
	self isAtTag
		ifTrue: [ self readTag ]
		ifFalse: [ self readText ]
]

{ #category : 'accessing' }
LDXmlReader >> prefixes [
	"The prefixes that can be used at this place, with their namespaces."

	^ open last at: 2
]

{ #category : 'reading' }
LDXmlReader >> readAfterRoot [

	[
		self skipSpaces.
		source atEnd ] whileFalse: [
			(source peek = $< and: [ self isMarkupInText ]) ifFalse: [ source signalHere: 'Nothing can come after the last element.' ].
			self skipMarkup ].
	kind := #none
]

{ #category : 'reading' }
LDXmlReader >> readAttributeValue [

	| quote |
	quote := source peek.
	(quote = $" or: [ quote = $' ]) ifFalse: [ source signalExpected: 'a quotation mark' ].
	source next.
	^ String streamContents: [ :stream |
			  [ source skipIf: quote ] whileFalse: [
					  | next |
					  next := source peek.
					  (next isNil or: [ next = $< ]) ifTrue: [ source signalExpected: 'the end of the value' ].
					  next = $&
						  ifTrue: [ stream nextPutAll: (self readReference replaceAll: Character lf with: Character space) ]
						  ifFalse: [
								  next := self nextCharacter.
								  stream nextPut: ((LDCharacters is: next asInteger in: LDCharacters spaces)
										   ifTrue: [ Character space ]
										   ifFalse: [ next ]) ] ] ]
]

{ #category : 'reading' }
LDXmlReader >> readAttributes [
	"Pairs of the name as it is written and the value."

	| values written |
	values := OrderedCollection new.
	[ self isNextAttribute ] whileTrue: [
			written := self readName.
			source skipAll: LDCharacters spaces.
			self need: '='.
			source skipAll: LDCharacters spaces.
			values add: written -> self readAttributeValue ].
	^ values
]

{ #category : 'reading' }
LDXmlReader >> readBeforeRoot [

	(self startsWith: '<?xml') ifTrue: [ self skipInstruction ].
	[
		self skipSpaces.
		source peek = $< and: [ self isMarkupInText ] ] whileTrue: [
			(self startsWith: '<!DOCTYPE')
				ifTrue: [ self readDoctype ]
				ifFalse: [ self skipMarkup ] ]
]

{ #category : 'entities' }
LDXmlReader >> readCharacterReference [

	| base digits code |
	base := (source skipIf: $x)
		        ifTrue: [ 16 ]
		        ifFalse: [ 10 ].
	digits := source span: LDCharacters nameParts.
	self need: ';'.
	code := 0.
	digits do: [ :each |
			(each asInteger < 128 and: [ each asUppercase digitValue between: 0 and: base - 1 ]) ifFalse: [
				self signal: 'This is not the number of a character.' ].
			code := code * base + each asUppercase digitValue min: 16r110000 ].
	(digits isEmpty or: [
		 code > 16r10FFFF or: [ (code between: 16rD800 and: 16rDFFF) or: [ (self class isCharacter: (Character value: code)) not ] ] ])
		ifTrue: [ self signal: 'This is not the number of a character.' ].
	^ Character value: code
]

{ #category : 'reading' }
LDXmlReader >> readCommentOn: aStream [

	| comment |
	self need: '<!--'.
	comment := self upTo: '--'.
	(source skipIf: $>) ifFalse: [ source signalExpected: 'the end of the comment, ">",' ].
	aStream
		nextPutAll: '<!--';
		nextPutAll: comment;
		nextPutAll: '-->'
]

{ #category : 'entities' }
LDXmlReader >> readDeclaration [

	(self startsWith: '<!ENTITY') ifTrue: [ ^ self readEntity ].
	((self startsWith: '<!--') or: [ self startsWith: '<?' ]) ifTrue: [ ^ self skipMarkup ].
	(self startsWith: '<!') ifTrue: [ ^ self skipDeclaration ].
	source peek = $% ifFalse: [ source signalExpected: 'a declaration' ].
	self upTo: ';'
]

{ #category : 'entities' }
LDXmlReader >> readDoctype [

	self need: '<!DOCTYPE'.
	[
		self skipSpaces.
		source peek = $> or: [ source peek = $[ ] ] whileFalse: [ self skipDoctypeWord ].
	(source skipIf: $[) ifTrue: [
			[
				self skipSpaces.
				source skipIf: $] ] whileFalse: [ self readDeclaration ].
			self skipSpaces ].
	self need: '>'
]

{ #category : 'reading' }
LDXmlReader >> readEnd [

	| written |
	self need: '</'.
	written := self readName.
	written = open last first ifFalse: [
			self signal: '"</{1}>" must come here, not "</{2}>".' format: {
					open last first.
					written } ].
	source skipAll: LDCharacters spaces.
	self need: '>'.
	self close
]

{ #category : 'entities' }
LDXmlReader >> readEntity [
	"The first declaration of a name counts. An entity in another file stays unknown, and so does one for declarations."

	| entity |
	self need: '<!ENTITY'.
	self skipSpaces.
	source peek = $% ifTrue: [ ^ self skipDeclaration ].
	entity := self readName.
	self skipSpaces.
	(source peek = $" or: [ source peek = $' ]) ifFalse: [ ^ self skipDeclaration ].
	entities at: entity ifAbsentPut: [ self withoutCharacterReferences: self readQuoted ].
	self skipSpaces.
	self need: '>'
]

{ #category : 'reading' }
LDXmlReader >> readInstructionOn: aStream [

	self need: '<?'.
	aStream
		nextPutAll: '<?';
		nextPutAll: (self upTo: '?>');
		nextPutAll: '?>'
]

{ #category : 'reading' }
LDXmlReader >> readMarkupOn: aStream [
	"A comment or an instruction. The text is written as the canonical form of XML has it."

	(self startsWith: '<!--') ifTrue: [ ^ self readCommentOn: aStream ].
	(source peekAt: 1) = $? ifTrue: [ ^ self readInstructionOn: aStream ].
	self signal: 'This cannot be here.'
]

{ #category : 'names' }
LDXmlReader >> readName [
	"A name with its colon, as it is written."

	| part |
	part := self readSimpleName.
	^ (source skipIf: $:)
		  ifTrue: [ part , ':' , self readSimpleName ]
		  ifFalse: [ part ]
]

{ #category : 'entities' }
LDXmlReader >> readQuoted [

	| quote |
	quote := source next.
	^ self upTo: quote asString
]

{ #category : 'entities' }
LDXmlReader >> readReference [
	"The text for a reference to a character, by its number or by its name, or to an entity."

	| entity |
	source beginToken.
	source next.
	(source skipIf: $#) ifTrue: [ ^ self readCharacterReference asString ].
	entity := self readName.
	self need: ';'.
	^ String streamContents: [ :stream | self expand: entity on: stream depth: 0 ]
]

{ #category : 'names' }
LDXmlReader >> readSimpleName [

	| next |
	next := source peek.
	(next isNotNil and: [ next = $_ or: [ LDCharacters isNameStart: next ] ]) ifFalse: [ source signalExpected: 'a name' ].
	^ String streamContents: [ :stream |
			  [
				  stream nextPutAll: (source span: LDCharacters nameParts).
				  source skipIf: $. ] whileTrue: [ stream nextPut: $. ] ]
]

{ #category : 'reading' }
LDXmlReader >> readStart [

	| written values scope |
	source beginToken.
	self need: '<'.
	written := self readName.
	values := self readAttributes.
	scope := self scopeFrom: values.
	name := self nameFrom: written in: scope default: (scope at: '' ifAbsent: [ '' ]).
	self setAttributes: values in: scope.
	open addLast: {
			written.
			scope.
			name }.
	endIsNext := source skipIf: $/.
	(source skipIf: $>) ifFalse: [ source signalExpected: '">"' ].
	kind := #start
]

{ #category : 'reading' }
LDXmlReader >> readTag [

	(source peekAt: 1) = $/
		ifTrue: [ self readEnd ]
		ifFalse: [ self readStart ]
]

{ #category : 'reading' }
LDXmlReader >> readText [
	"Until the next element or comment. CDATA is a part of the text."

	text := String streamContents: [ :stream | [ self isAtTag ] whileFalse: [ self readTextPartOn: stream ] ].
	kind := #text
]

{ #category : 'reading' }
LDXmlReader >> readTextPartOn: aStream [

	| next |
	next := source peek ifNil: [ self signal: 'The text ends, but "</{1}>" must come first.' format: { open last first } ].
	next = $& ifTrue: [ ^ aStream nextPutAll: self readReference ].
	next = $< ifFalse: [
			(next = $] and: [ self startsWith: ']]>' ]) ifTrue: [ source signalHere: 'The text "]]>" cannot be here.' ].
			^ aStream nextPut: self nextCharacter ].
	source skip: 9.
	aStream nextPutAll: (self upTo: ']]>')
]

{ #category : 'names' }
LDXmlReader >> scopeFrom: values [
	"The namespaces of the element: those around it, with the ones that it declares."

	| scope |
	scope := open isEmpty
		         ifTrue: [ Dictionary newFrom: { ('xml' -> self class xmlNamespace) } ]
		         ifFalse: [ self prefixes ].
	(values anySatisfy: [ :each | self isDeclaration: each key ]) ifFalse: [ ^ scope ].
	scope := scope copy.
	values do: [ :each |
			(self isDeclaration: each key) ifTrue: [
					(each value isEmpty and: [ each key ~= 'xmlns' ]) ifTrue: [ self signal: 'The namespace of a prefix cannot be empty.' ].
					scope at: (each key allButFirst: (6 min: each key size)) put: each value ] ].
	^ scope
]

{ #category : 'names' }
LDXmlReader >> setAttributes: values in: aScope [

	attributes := OrderedDictionary new.
	values do: [ :each |
			(self isDeclaration: each key) ifFalse: [
					| attribute |
					attribute := self nameFrom: each key in: aScope default: ''.
					(attributes includesKey: attribute) ifTrue: [ self signal: 'The attribute "{1}" is there twice.' format: { each key } ].
					attributes at: attribute put: each value ] ]
]

{ #category : 'initialization' }
LDXmlReader >> setPartSource: aSource [

	source := aSource
]

{ #category : 'initialization' }
LDXmlReader >> setSource: aSource [

	source := aSource.
	attributes := OrderedDictionary new.
	open := OrderedCollection new.
	entities := Dictionary new.
	expanded := 0.
	endIsNext := false.
	isInside := false.
	self readBeforeRoot
]

{ #category : 'errors' }
LDXmlReader >> signal: aString [

	source signal: aString
]

{ #category : 'errors' }
LDXmlReader >> signal: aString format: anArray [

	source signal: aString format: anArray
]

{ #category : 'entities' }
LDXmlReader >> skipDeclaration [
	"Elements, attributes and notations say nothing about facts."

	[ source peek = $> ] whileFalse: [
			source atEnd ifTrue: [ self signal: 'This has no end.' ].
			(source peek = $" or: [ source peek = $' ])
				ifTrue: [ self readQuoted ]
				ifFalse: [ source next ] ].
	source next
]

{ #category : 'entities' }
LDXmlReader >> skipDoctypeWord [
	"A name, or a text between quotation marks."

	(source peek = $" or: [ source peek = $' ]) ifTrue: [ ^ self readQuoted ].
	self readName
]

{ #category : 'private' }
LDXmlReader >> skipInstruction [

	self readInstructionOn: (WriteStream on: String new)
]

{ #category : 'private' }
LDXmlReader >> skipMarkup [

	self readMarkupOn: (WriteStream on: String new)
]

{ #category : 'private' }
LDXmlReader >> skipSpaces [

	source skipAll: LDCharacters spaces.
	source beginToken
]

{ #category : 'private' }
LDXmlReader >> startsWith: aString [

	aString withIndexDo: [ :each :index | (source peekAt: index - 1) = each ifFalse: [ ^ false ] ].
	^ true
]

{ #category : 'accessing' }
LDXmlReader >> text [

	^ text
]

{ #category : 'private' }
LDXmlReader >> upTo: aString [
	"The text before this string, and go over it."

	^ String streamContents: [ :stream |
			  [ self startsWith: aString ] whileFalse: [
					  source atEnd ifTrue: [ self signal: 'This has no end.' ].
					  stream nextPut: self nextCharacter ].
			  source skip: aString size ]
]

{ #category : 'entities' }
LDXmlReader >> withoutCharacterReferences: aString [
	"They are replaced where the entity is declared, the other references where it is used."

	| input |
	(aString includes: $&) ifFalse: [ ^ aString ].
	input := aString readStream.
	^ String streamContents: [ :stream |
			  [ input atEnd ] whileFalse: [
					  stream nextPutAll: (input upTo: $&).
					  input atEnd ifFalse: [
							  input peek = $#
								  ifTrue: [ stream nextPutAll: (self characterOf: (input upTo: $;)) ]
								  ifFalse: [ stream nextPut: $& ] ] ] ]
]
