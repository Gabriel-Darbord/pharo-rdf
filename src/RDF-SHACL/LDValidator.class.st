"
I am the query of sh:sparql or of a constraint component, as text. The query is parsed for each shape, because the path of the shape takes the place of $PATH.

A query with ASK is asked for each value and answers whether it is right. A query with SELECT is asked once, and its solutions are the faults.
"
Class {
	#name : 'LDValidator',
	#superclass : 'Object',
	#instVars : [
		'node',
		'text',
		'isAsk',
		'prefixes',
		'messages'
	],
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'instance creation' }
LDValidator class >> at: aNode from: aShapesReader [

	^ self new readFrom: aShapesReader at: aNode
]

{ #category : 'testing' }
LDValidator >> isAsk [

	^ isAsk
]

{ #category : 'accessing' }
LDValidator >> messages [
	"Texts for the faults. {$name} and {?name} stand for the value of a variable."

	^ messages
]

{ #category : 'accessing' }
LDValidator >> node [

	^ node
]

{ #category : 'parsing' }
LDValidator >> queryFor: aShape with: names [
	"The names are those of the parameters. Signal an LDError with the place in the query when it is not allowed."

	| query |
	query := [ (self readerFor: aShape with: names) readQuery ]
		         on: LDSyntaxError
		         do: [ :error |
				         LDError signal: 'In a query of the shape {1}: {2}' format: {
						         aShape node asNTriples.
						         error messageText } ].
	query isAsk = isAsk ifFalse: [
			LDError
				signal: 'A query of the shape {1} must be of the kind that the name of its predicate says.'
				format: { aShape node asNTriples } ].
	^ query
]

{ #category : 'initialization' }
LDValidator >> readFrom: aShapesReader at: aNode [

	| select ask |
	node := aNode.
	select := aShapesReader valueOf: #select at: aNode.
	ask := aShapesReader valueOf: #ask at: aNode.
	select isNil = ask isNil ifTrue: [
		LDError signal: 'The node {1} must have one query, in sh:select or in sh:ask.' format: { aNode asNTriples } ].
	isAsk := ask isNotNil.
	text := aShapesReader
		        textFrom: (isAsk
				         ifTrue: [ ask ]
				         ifFalse: [ select ])
		        for: #select.
	messages := aShapesReader valuesOf: #message at: aNode.
	prefixes := aShapesReader prefixesAt: aNode
]

{ #category : 'private' }
LDValidator >> readerFor: aShape with: names [

	| reserved |
	reserved := #( 'this' 'currentShape' 'shapesGraph' ) , names.
	isAsk ifTrue: [ reserved := reserved copyWith: 'value' ].
	^ (LDShapeQueryReader on: text)
		  usePrefixes: prefixes;
		  reserved: reserved path: aShape path;
		  yourself
]
