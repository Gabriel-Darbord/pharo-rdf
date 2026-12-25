"
I am a datatype of which I know only the IRI. My literals have no value. They are equal only when they are the same term.
"
Class {
	#name : 'LDUnknownDatatype',
	#superclass : 'LDDatatype',
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'testing' }
LDUnknownDatatype >> isKnown [

	^ false
]

{ #category : 'values' }
LDUnknownDatatype >> valueOf: aLiteral [

	^ nil
]

{ #category : 'accessing' }
LDUnknownDatatype >> valueSpace [

	^ #unknown
]
