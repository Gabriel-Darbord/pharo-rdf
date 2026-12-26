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
LDJsonResultReader >> namesFrom: anArray [
	"The values come by name, so a name that is there twice is one variable."

	| names |
	names := OrderedCollection new.
	anArray do: [ :each | (names includes: (self is: each a: String)) ifFalse: [ names add: each ] ].
	^ names asArray
]

{ #category : 'private' }
LDJsonResultReader >> part: aName of: aDictionary a: aClass [

	^ self is: (aDictionary at: aName ifAbsent: [ nil ]) a: aClass
]

{ #category : 'reading' }
LDJsonResultReader >> read: aStringOrStream [

	| answer names rows |
	answer := self is: (LDJsonReader on: aStringOrStream) read a: Dictionary.
	answer at: 'boolean' ifPresent: [ :truth |
			(answer includesKey: 'results') ifTrue: [ LDError signal: 'This answer has solutions, and also true or false.' ].
			^ self is: truth a: Boolean ].
	names := self namesFrom: (self part: 'vars' of: (self part: 'head' of: answer a: Dictionary) a: Array).
	rows := self part: 'bindings' of: (self part: 'results' of: answer a: Dictionary) a: Array.
	^ LDSolutions variables: names rows: (rows collect: [ :each | self rowFrom: (self is: each a: Dictionary) for: names ])
]

{ #category : 'private' }
LDJsonResultReader >> rowFrom: fields for: names [

	fields keysDo: [ :each | (names includes: each) ifFalse: [ LDError signal: 'No variable has the name ' , each ] ].
	^ names collect: [ :each | fields at: each ifPresent: [ :term | self termFrom: (self is: term a: Dictionary) ] ]
]

{ #category : 'private' }
LDJsonResultReader >> termFrom: fields [
	"What is not known is an error, because the term would lose a part."

	| type value language datatype |
	fields keysDo: [ :each |
		(#( 'type' 'value' 'xml:lang' 'datatype' ) includes: each) ifFalse: [ LDError signal: 'A term has no part "' , each , '".' ] ].
	type := self part: 'type' of: fields a: String.
	value := self part: 'value' of: fields a: String.
	type = 'uri' ifTrue: [ ^ LDIri from: value ].
	type = 'bnode' ifTrue: [ ^ self nodeLabeled: value ].
	(#( 'literal' 'typed-literal' ) includes: type) ifFalse: [ LDError signal: 'The type "' , type , '" is not known.' ].
	language := (fields includesKey: 'xml:lang') ifTrue: [ self part: 'xml:lang' of: fields a: String ].
	datatype := (fields includesKey: 'datatype') ifTrue: [ self part: 'datatype' of: fields a: String ].
	^ self literal: value language: language datatype: datatype
]
