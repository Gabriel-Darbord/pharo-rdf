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

{ #category : 'reading' }
LDTsvResultReader >> read: aStringOrStream [

	| lines names |
	lines := Character lf split: ((self contentsOf: aStringOrStream) copyWithout: Character cr).
	lines last ifEmpty: [ lines := lines allButLast ].
	lines ifEmpty: [ LDError signal: 'The first line with the names is not there.' ].
	names := self cellsOf: lines first.
	names do: [ :each | (each beginsWith: '?') ifFalse: [ LDError signal: 'The first line must have names such as ?x.' ] ].
	^ LDSolutions
		  variables: (names collect: [ :each | each allButFirst ])
		  rows: (lines allButFirst collect: [ :each | self termsOf: (self cellsOf: each) count: names size ])
]

{ #category : 'private' }
LDTsvResultReader >> termFrom: aString [

	aString ifEmpty: [ ^ nil ].
	(aString beginsWith: '_:') ifTrue: [ ^ self nodeLabeled: (aString allButFirst: 2) ].
	^ (LDSparqlReader on: aString) readOnlyTerm
]

{ #category : 'private' }
LDTsvResultReader >> termsOf: cells count: anInteger [
	"With one variable, an empty line is a solution without a value."

	(cells isEmpty and: [ anInteger < 2 ]) ifTrue: [ ^ Array new: anInteger ].
	cells size = anInteger ifFalse: [ LDError signal: 'A line has another number of values than the first line.' ].
	^ cells collect: [ :each | self termFrom: each ] as: Array
]
