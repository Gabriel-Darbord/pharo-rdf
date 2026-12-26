"
I am a fact: a subject, a predicate and an object.

	LDTriple
		subject: 'http://example.org/ana' asIri
		predicate: 'http://xmlns.com/foaf/0.1/name' asIri
		object: 'Ana' asRdfTerm

My subject is an IRI or a blank node, my predicate is an IRI, and my object is any term.
"
Class {
	#name : 'LDTriple',
	#superclass : 'Object',
	#instVars : [
		'subject',
		'predicate',
		'object'
	],
	#category : 'RDF-Core-Graphs',
	#package : 'RDF-Core',
	#tag : 'Graphs'
}

{ #category : 'instance creation' }
LDTriple class >> subject: aTerm predicate: anIri object: otherTerm [
	"Signal an error when a term cannot be at its place."

	(aTerm isIri or: [ aTerm isBlankNode ]) ifFalse: [
		LDInvalidTerm signal: 'The subject of a fact is an IRI or a blank node, not ' , aTerm printString ].
	anIri isIri ifFalse: [ LDInvalidTerm signal: 'The predicate of a fact is an IRI, not ' , anIri printString ].
	^ self new setSubject: aTerm predicate: anIri object: otherTerm
]

{ #category : 'comparing' }
LDTriple >> = anObject [

	^ self class = anObject class and: [
			  subject = anObject subject and: [
				  predicate = anObject predicate and: [ object = anObject object and: [ self graph = anObject graph ] ] ] ]
]

{ #category : 'converting' }
LDTriple >> asRdfTriple [

	^ self
]

{ #category : 'accessing' }
LDTriple >> graph [
	"The name of my graph. A fact alone is in the default graph."

	^ nil
]

{ #category : 'comparing' }
LDTriple >> hash [

	^ ((subject hash hashMultiply bitXor: predicate hash) hashMultiply bitXor: object hash) bitXor: self graph hash
]

{ #category : 'accessing' }
LDTriple >> object [

	^ object
]

{ #category : 'accessing' }
LDTriple >> predicate [

	^ predicate
]

{ #category : 'printing' }
LDTriple >> printOn: aStream [

	self writeNTriplesOn: aStream
]

{ #category : 'initialization' }
LDTriple >> setSubject: aTerm predicate: anIri object: otherTerm [

	subject := aTerm.
	predicate := anIri.
	object := otherTerm
]

{ #category : 'accessing' }
LDTriple >> subject [

	^ subject
]

{ #category : 'writing' }
LDTriple >> writeNTriplesOn: aStream [

	subject writeNTriplesOn: aStream.
	aStream space.
	predicate writeNTriplesOn: aStream.
	aStream space.
	object writeNTriplesOn: aStream.
	self graph ifNotNil: [ :name |
			aStream space.
			name writeNTriplesOn: aStream ].
	aStream nextPutAll: ' .'
]
