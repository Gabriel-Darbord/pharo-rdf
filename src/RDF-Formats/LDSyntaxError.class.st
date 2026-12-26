"
I say that a text does not follow its format, and where: at which line and column, both counted from 1.

	[ LDGraph fromTurtle: '<http://example.org/a> 12' ]
		on: LDSyntaxError
		do: [ :error | error line -> error column ]
"
Class {
	#name : 'LDSyntaxError',
	#superclass : 'LDError',
	#instVars : [
		'line',
		'column',
		'problem'
	],
	#category : 'RDF-Formats-Reading',
	#package : 'RDF-Formats',
	#tag : 'Reading'
}

{ #category : 'signaling' }
LDSyntaxError class >> signal: aString line: anInteger column: otherInteger [

	^ (self new setProblem: aString line: anInteger column: otherInteger) signal
]

{ #category : 'accessing' }
LDSyntaxError >> column [

	^ column
]

{ #category : 'accessing' }
LDSyntaxError >> line [

	^ line
]

{ #category : 'accessing' }
LDSyntaxError >> problem [
	"What is wrong, without the place."

	^ problem
]

{ #category : 'initialization' }
LDSyntaxError >> setProblem: aString line: anInteger column: otherInteger [

	problem := aString.
	line := anInteger.
	column := otherInteger.
	self messageText: ('Line {1}, column {2}: {3}' format: {
				 line.
				 column.
				 problem })
]
