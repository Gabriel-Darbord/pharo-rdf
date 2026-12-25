"
I write a query, or a part of it, as the text of SPARQL.

	LDSparqlWriter textOf: (#age asSparqlExpression > 18)

Reading the text back gives an equal query.
"
Class {
	#name : 'LDSparqlWriter',
	#superclass : 'LDTurtleWriter',
	#category : 'RDF-SPARQL-Writing',
	#package : 'RDF-SPARQL',
	#tag : 'Writing'
}

{ #category : 'instance creation' }
LDSparqlWriter class >> textOf: aPart [
	"The text of a pattern, an expression, a path or a query, with whole IRIs."

	^ String streamContents: [ :stream | aPart writeOn: (self on: stream) ]
]

{ #category : 'instance creation' }
LDSparqlWriter class >> textOf: aPart with: anLDPrefixes [
	"The text with short names, without the lines that say what they stand for."

	^ String streamContents: [ :stream |
			  aPart writeOn: ((self on: stream)
					   setPrefixes: anLDPrefixes;
					   yourself) ]
]

{ #category : 'writing' }
LDSparqlWriter >> nextPutAll: aString [

	stream nextPutAll: aString
]

{ #category : 'initialization' }
LDSparqlWriter >> setPrefixes: anLDPrefixes [

	prefixes := anLDPrefixes
]

{ #category : 'initialization' }
LDSparqlWriter >> setStream: aStream [

	super setStream: aStream.
	prefixes := LDPrefixes new.
	names := Dictionary new.
	depth := 0
]

{ #category : 'writing' }
LDSparqlWriter >> write: aQuery [
	"The whole text, with the prefixes of the query."

	self writePrefixes: aQuery prefixes.
	aQuery writeOn: self
]

{ #category : 'expressions' }
LDSparqlWriter >> writeArguments: anArray [

	stream nextPut: $(.
	anArray do: [ :each | each writeOn: self ] separatedBy: [ stream nextPutAll: ', ' ].
	stream nextPut: $)
]

{ #category : 'patterns' }
LDSparqlWriter >> writeBefore: aPattern [
	"What stands in the same braces before an OPTIONAL, a MINUS, a BIND or a FILTER."

	aPattern patternsToJoin ifEmpty: [ ^ self ].
	aPattern sharesGroup
		ifTrue: [ aPattern writeContentsOn: self ]
		ifFalse: [ aPattern writeOn: self ].
	self newLine
]

{ #category : 'expressions' }
LDSparqlWriter >> writeCondition: anExpression [

	stream nextPut: $(.
	anExpression writeOn: self.
	stream nextPut: $)
]

{ #category : 'patterns' }
LDSparqlWriter >> writeGroup: aPattern [

	stream nextPut: ${.
	self nest: [
			self newLine.
			aPattern writeContentsOn: self ].
	self newLine.
	stream nextPut: $}
]

{ #category : 'expressions' }
LDSparqlWriter >> writeKey: anAssociation [
	"A key of GROUP BY."

	anAssociation key ifNil: [ ^ self writeCondition: anAssociation value ].
	anAssociation key = anAssociation value
		ifTrue: [ anAssociation key writeOn: self ]
		ifFalse: [ self writeNaming: anAssociation value as: anAssociation key ]
]

{ #category : 'expressions' }
LDSparqlWriter >> writeNaming: anExpression as: aVariable [

	stream nextPut: $(.
	anExpression writeOn: self.
	stream nextPutAll: ' AS '.
	aVariable writeOn: self.
	stream nextPut: $)
]

{ #category : 'nodes' }
LDSparqlWriter >> writeNode: aTermOrVariable [
	"A blank node here is one node of a graph. SPARQL has no text for it, so the text is only for people."

	aTermOrVariable isVariable ifTrue: [ ^ aTermOrVariable writeOn: self ].
	aTermOrVariable isBlankNode ifTrue: [
			^ stream
				  nextPutAll: '<_:';
				  nextPutAll: (self labelOf: aTermOrVariable);
				  nextPutAll: '>' ].
	self writeLabelOrTerm: aTermOrVariable
]

{ #category : 'expressions' }
LDSparqlWriter >> writeOperand: anExpression [

	anExpression isOperation
		ifTrue: [ self writeCondition: anExpression ]
		ifFalse: [ anExpression writeOn: self ]
]

{ #category : 'expressions' }
LDSparqlWriter >> writeOperation: aString with: anArray [
	"One argument is always in parentheses, because -5 is a number and -(5) is an operation."

	anArray size = 1 ifTrue: [
			stream nextPutAll: aString.
			^ self writeCondition: anArray first ].
	self writeOperand: anArray first.
	stream
		space;
		nextPutAll: aString;
		space.
	self writeOperand: anArray second
]

{ #category : 'writing' }
LDSparqlWriter >> writePrefixes: anLDPrefixes [

	prefixes := anLDPrefixes.
	names := Dictionary new.
	prefixes keysAndValuesDo: [ :prefix :namespace |
			stream
				nextPutAll: 'PREFIX ';
				nextPutAll: prefix;
				nextPutAll: ': <';
				nextPutAll: namespace;
				nextPutAll: '>';
				lf ]
]

{ #category : 'nodes' }
LDSparqlWriter >> writeStep: aPath [

	aPath isSimple ifTrue: [ ^ aPath writeOn: self ].
	stream nextPut: $(.
	aPath writeOn: self.
	stream nextPut: $)
]

{ #category : 'nodes' }
LDSparqlWriter >> writeVerb: anIriOrVariable [

	anIriOrVariable = LDRdf type
		ifTrue: [ stream nextPut: $a ]
		ifFalse: [ self writeNode: anIriOrVariable ]
]
