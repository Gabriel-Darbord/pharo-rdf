"
I read tab-separated values, with the terms as in Turtle.
"
Class {
	#name : 'LDTsvResultReader',
	#superclass : 'LDResultReader',
	#category : 'RDF-SPARQL-Results',
	#package : 'RDF-SPARQL',
	#tag : 'Results'
}

{ #category : 'private' }
LDTsvResultReader >> cellsOf: aLine [

	^ aLine ifEmpty: [ #(  ) ] ifNotEmpty: [ Character tab split: aLine ]
]

{ #category : 'private' }
LDTsvResultReader >> labelFrom: aCell [
	"Servers use more characters in a label than the standard allows, but no space."

	| label |
	label := aCell allButFirst: 2.
	(label isEmpty or: [ label anySatisfy: [ :each | each isSeparator ] ]) ifTrue: [
		LDError signal: 'This is no blank node: ' , aCell printString ].
	^ label
]

{ #category : 'private' }
LDTsvResultReader >> linesOf: aString [
	"A line can end with CR and LF. A CR at any other place is a fault, and it stays in the line."

	| lines |
	lines := Character lf split: aString.
	lines last ifEmpty: [ lines := lines allButLast ].
	^ lines collect: [ :each |
			  (each endsWith: String cr)
				  ifTrue: [ each allButLast ]
				  ifFalse: [ each ] ]
]

{ #category : 'private' }
LDTsvResultReader >> nameFrom: aCell [

	| name |
	name := (LDSparqlReader on: aCell) readVariable name.
	aCell = ('?' , name) ifFalse: [ LDError signal: 'The first line must have names such as ?x, but it has ' , aCell printString ].
	^ name
]

{ #category : 'private' }
LDTsvResultReader >> namesFrom: cells [

	| names |
	names := cells collect: [ :each | self nameFrom: each ].
	names asSet size = names size ifFalse: [ LDError signal: 'The first line has one name twice.' ].
	^ names
]

{ #category : 'reading' }
LDTsvResultReader >> read: aStringOrStream [

	| lines names |
	lines := self linesOf: (self contentsOf: aStringOrStream).
	lines ifEmpty: [ LDError signal: 'The first line with the names is not there.' ].
	names := self namesFrom: (self cellsOf: lines first).
	^ LDSolutions
		  variables: names
		  rows: (lines allButFirst collect: [ :each | self termsOf: (self cellsOf: each) count: names size ])
]

{ #category : 'private' }
LDTsvResultReader >> termFrom: aString [

	aString ifEmpty: [ ^ nil ].
	(aString beginsWith: '_:') ifTrue: [ ^ self nodeLabeled: (self labelFrom: aString) ].
	^ (LDSparqlReader on: aString , ' .') readOnlyTerm
]

{ #category : 'private' }
LDTsvResultReader >> termsOf: cells count: anInteger [
	"With one variable, an empty line is a solution without a value."

	(cells isEmpty and: [ anInteger < 2 ]) ifTrue: [ ^ Array new: anInteger ].
	cells size = anInteger ifFalse: [ LDError signal: 'A line has another number of values than the first line.' ].
	^ cells collect: [ :each | self termFrom: each ] as: Array
]
