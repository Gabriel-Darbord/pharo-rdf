"
I am the datatypes of XML Schema. #iri: answers those that have no message here.

	LDXsd integer.
	LDXsd iri: #gYear
"
Class {
	#name : 'LDXsd',
	#superclass : 'LDVocabulary',
	#category : 'RDF-Core-Terms',
	#package : 'RDF-Core',
	#tag : 'Terms'
}

{ #category : 'iris' }
LDXsd class >> boolean [

	^ self iri: #boolean
]

{ #category : 'iris' }
LDXsd class >> date [

	^ self iri: #date
]

{ #category : 'iris' }
LDXsd class >> dateTime [

	^ self iri: #dateTime
]

{ #category : 'iris' }
LDXsd class >> dayTimeDuration [

	^ self iri: #dayTimeDuration
]

{ #category : 'iris' }
LDXsd class >> decimal [

	^ self iri: #decimal
]

{ #category : 'iris' }
LDXsd class >> double [

	^ self iri: #double
]

{ #category : 'iris' }
LDXsd class >> float [

	^ self iri: #float
]

{ #category : 'iris' }
LDXsd class >> integer [

	^ self iri: #integer
]

{ #category : 'accessing' }
LDXsd class >> prefix [

	^ 'http://www.w3.org/2001/XMLSchema#'
]

{ #category : 'iris' }
LDXsd class >> string [

	^ self iri: #string
]

{ #category : 'iris' }
LDXsd class >> time [

	^ self iri: #time
]
