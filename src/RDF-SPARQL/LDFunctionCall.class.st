"
I call a function that SPARQL knows by a word, such as STRLEN. LDFunctions has the functions. An argument with an error gives an error.
"
Class {
	#name : 'LDFunctionCall',
	#superclass : 'LDOperation',
	#instVars : [
		'name'
	],
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'instance creation' }
LDFunctionCall class >> classFor: aWord [

	aWord = 'BOUND' ifTrue: [ ^ LDBoundTest ].
	aWord = 'IF' ifTrue: [ ^ LDConditional ].
	aWord = 'COALESCE' ifTrue: [ ^ LDCoalesce ].
	^ LDFunctionCall
]

{ #category : 'instance creation' }
LDFunctionCall class >> named: aName with: aCollection [
	"The name is a word of SPARQL, in any case, or an LDIri."

	| word |
	aName isIri ifTrue: [ ^ LDIriCall on: aName with: aCollection ].
	word := aName asString asUppercase.
	(LDFunctions allows: aCollection size argumentsFor: word) ifFalse: [
			LDError signal: ('SPARQL has no function {1} with {2} arguments.' format: {
						 word.
						 aCollection size }) ].
	^ (self classFor: word) basicNew
		  setName: word;
		  setArguments: aCollection;
		  yourself
]

{ #category : 'accessing' }
LDFunctionCall >> name [

	^ name
]

{ #category : 'initialization' }
LDFunctionCall >> setName: aString [

	name := aString
]

{ #category : 'accessing' }
LDFunctionCall >> text [

	^ name
]

{ #category : 'evaluating' }
LDFunctionCall >> valueBlockIn: aScope [
	"A function answers nil for terms that it does not take, and I do not call it when an argument has no value."

	| functions selector blocks first second |
	functions := aScope functions.
	selector := LDFunctions selectorFor: name with: arguments size.
	blocks := arguments collect: [ :each | each valueBlockIn: aScope ].
	(LDFunctions takesAnyNumber: name) ifTrue: [
		^ [ :row | (aScope valuesOf: blocks for: row) ifNotNil: [ :terms | functions perform: selector with: terms ] ] ].
	first := blocks at: 1 ifAbsent: [ ^ [ :row | functions perform: selector ] ].
	blocks size = 1 ifTrue: [ ^ [ :row | (first value: row) ifNotNil: [ :term | functions perform: selector with: term ] ] ].
	blocks size > 2 ifTrue: [
		^ [ :row | (aScope valuesOf: blocks for: row) ifNotNil: [ :terms | functions perform: selector withArguments: terms ] ] ].
	second := blocks second.
	^ [ :row |
		  (first value: row) ifNotNil: [ :one |
			  (second value: row) ifNotNil: [ :other | functions perform: selector with: one with: other ] ] ]
]

{ #category : 'writing' }
LDFunctionCall >> writeOn: aSparqlWriter [

	aSparqlWriter
		nextPutAll: name;
		writeArguments: arguments
]
