"
I am the superclass of all errors that this project signals.
"
Class {
	#name : 'LDError',
	#superclass : 'Error',
	#category : 'RDF-Core-Errors',
	#package : 'RDF-Core',
	#tag : 'Errors'
}

{ #category : 'signalling' }
LDError class >> signal: aString format: anArray [
	"The text has {1} for the first object of the array, and so on."

	^ self signal: (aString format: anArray)
]
