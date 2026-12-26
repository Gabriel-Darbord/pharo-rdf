"
I am xsd:boolean. The texts true and 1 have the value true, and false and 0 the value false.
"
Class {
	#name : 'LDBooleanDatatype',
	#superclass : 'LDDatatype',
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'initialization' }
LDBooleanDatatype class >> addKnownTo: aDictionary [

	self add: self new named: #boolean to: aDictionary
]

{ #category : 'comparing' }
LDBooleanDatatype >> is: aLiteral lessThan: otherLiteral [
	"SPARQL puts false before true."

	^ aLiteral value not and: [ otherLiteral value ]
]

{ #category : 'values' }
LDBooleanDatatype >> lexicalOf: aBoolean [

	^ aBoolean printString
]

{ #category : 'values' }
LDBooleanDatatype >> valueOf: aLiteral [

	| text |
	text := aLiteral lexical.
	(text = 'true' or: [ text = '1' ]) ifTrue: [ ^ true ].
	^ (text = 'false' or: [ text = '0' ])
		  ifTrue: [ false ]
		  ifFalse: [ nil ]
]

{ #category : 'accessing' }
LDBooleanDatatype >> valueSpace [

	^ #boolean
]
