"
I read ""SPARQL 1.1 Query Results JSON Format"".
"
Class {
	#name : 'LDJsonResultReader',
	#superclass : 'LDResultReader',
	#category : 'RDF-SPARQL-Results',
	#package : 'RDF-SPARQL',
	#tag : 'Results'
}

{ #category : 'private' }
LDJsonResultReader >> is: anObject a: aClass [
	"Answer the object. The text can be JSON and still be no answer."

	^ (anObject isKindOf: aClass)
		  ifTrue: [ anObject ]
		  ifFalse: [ LDError signal: 'This JSON is no answer of a query.' ]
]

{ #category : 'private' }
LDJsonResultReader >> part: aName of: aDictionary a: aClass [

	^ self is: (aDictionary at: aName ifAbsent: [ nil ]) a: aClass
]

{ #category : 'reading' }
LDJsonResultReader >> read: aStringOrStream [

	| answer names rows |
	answer := [ STONJSON fromString: (self contentsOf: aStringOrStream) ]
		          on: Error
		          do: [ :error | LDError signal: 'This is no JSON: ' , error messageText asString ].
	(self is: answer a: Dictionary) at: 'boolean' ifPresent: [ :truth | ^ self is: truth a: Boolean ].
	names := self part: 'vars' of: (self part: 'head' of: answer a: Dictionary) a: Array.
	rows := self part: 'bindings' of: (self part: 'results' of: answer a: Dictionary) a: Array.
	^ LDSolutions
		  variables: (names collect: [ :each | self is: each a: String ])
		  rows: (rows collect: [ :each | self rowFrom: (self is: each a: Dictionary) for: names ])
]

{ #category : 'private' }
LDJsonResultReader >> rowFrom: fields for: names [

	^ names collect: [ :each | fields at: each ifPresent: [ :term | self termFrom: (self is: term a: Dictionary) ] ]
]

{ #category : 'private' }
LDJsonResultReader >> termFrom: fields [

	| type value language datatype |
	type := self part: 'type' of: fields a: String.
	value := self part: 'value' of: fields a: String.
	type = 'uri' ifTrue: [ ^ LDIri from: value ].
	type = 'bnode' ifTrue: [ ^ self nodeLabeled: value ].
	(type endsWith: 'literal') ifFalse: [ LDError signal: 'The type "' , type , '" is not known.' ].
	language := (fields includesKey: 'xml:lang') ifTrue: [ self part: 'xml:lang' of: fields a: String ].
	datatype := (fields includesKey: 'datatype') ifTrue: [ self part: 'datatype' of: fields a: String ].
	^ self literal: value language: language datatype: datatype
]
