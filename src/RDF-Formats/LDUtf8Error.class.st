"
I say that some bytes are not text in UTF-8. I know the text before them, so that LDSource can tell the line and the column.
"
Class {
	#name : 'LDUtf8Error',
	#superclass : 'LDError',
	#instVars : [
		'readable'
	],
	#category : 'RDF-Formats-Reading',
	#package : 'RDF-Formats',
	#tag : 'Reading'
}

{ #category : 'accessing' }
LDUtf8Error >> readable [

	^ readable
]

{ #category : 'accessing' }
LDUtf8Error >> readable: aString [

	readable := aString
]
