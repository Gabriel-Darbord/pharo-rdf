"
I know the values of a datatype: which texts fit it, what value a text has, and how two values compare.

	(LDDatatype at: LDXsd integer) valueOf: (LDLiteral lexical: '007' datatype: LDXsd integer).
	(LDDatatype at: 'http://example.org/length' asIri) isKnown

My class side has the datatypes of XML Schema that RDF 1.1 recommends, and the durations. For any other IRI it answers an LDUnknownDatatype.

Two values compare when their datatypes have the same #valueSpace. So the integer 1 and the double 1.0e0 are equal, and nobody can say whether a date is less than a number.
"
Class {
	#name : 'LDDatatype',
	#superclass : 'Object',
	#instVars : [
		'iri'
	],
	#classInstVars : [
		'known'
	],
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'initialization' }
LDDatatype class >> add: aDatatype named: aName to: aDictionary [

	| iri |
	iri := LDXsd iri: aName.
	aDictionary at: iri put: (aDatatype setIri: iri)
]

{ #category : 'initialization' }
LDDatatype class >> addKnownTo: aDictionary [
	"My subclasses add the datatypes that they know, under their IRIs."

	
]

{ #category : 'accessing' }
LDDatatype class >> at: anIri [

	known ifNil: [ known := self createKnown ].
	^ known at: anIri ifAbsent: [ LDUnknownDatatype new setIri: anIri ]
]

{ #category : 'initialization' }
LDDatatype class >> createKnown [

	| datatypes |
	datatypes := Dictionary new.
	self withAllSubclassesDo: [ :each | each addKnownTo: datatypes ].
	^ datatypes
]

{ #category : 'class initialization' }
LDDatatype class >> initialize [

	<script>
	known := nil
]

{ #category : 'accessing' }
LDDatatype class >> named: aName [
	"The datatype of XML Schema with this name."

	^ self at: (LDXsd iri: aName)
]

{ #category : 'comparing' }
LDDatatype >> compare: aLiteral with: otherLiteral [
	"A total order for sorting: a negative number, zero or a positive number."

	(self is: aLiteral lessThan: otherLiteral) = true ifTrue: [ ^ -1 ].
	(self is: otherLiteral lessThan: aLiteral) = true ifTrue: [ ^ 1 ].
	^ 0
]

{ #category : 'testing' }
LDDatatype >> hasPart: aLetter [
	"Whether my values have this part of a date or a time: one of the letters of LDMomentDatatype."

	^ false
]

{ #category : 'accessing' }
LDDatatype >> iri [

	^ iri
]

{ #category : 'comparing' }
LDDatatype >> is: aLiteral equalTo: otherLiteral [

	^ aLiteral value = otherLiteral value
]

{ #category : 'comparing' }
LDDatatype >> is: aLiteral lessThan: otherLiteral [
	"Answer true or false, or nil when the two have no order. Most values have none."

	^ nil
]

{ #category : 'testing' }
LDDatatype >> isKnown [

	^ true
]

{ #category : 'testing' }
LDDatatype >> isNumeric [

	^ false
]

{ #category : 'values' }
LDDatatype >> lexicalOf: aValue [
	"The text that I write for a value."

	^ self subclassResponsibility
]

{ #category : 'values' }
LDDatatype >> literalFor: aValue [

	^ LDLiteral lexical: (self lexicalOf: aValue) datatype: iri
]

{ #category : 'values' }
LDDatatype >> objectFor: aValue [
	"The object of Pharo that a program expects for the value."

	^ aValue
]

{ #category : 'printing' }
LDDatatype >> printOn: aStream [

	super printOn: aStream.
	aStream space.
	iri printOn: aStream
]

{ #category : 'initialization' }
LDDatatype >> setIri: anIri [

	iri := anIri
]

{ #category : 'accessing' }
LDDatatype >> sortRank [
	"The place of my values when values that have no order are sorted."

	^ #( number text languageText boolean moment duration binary ) indexOf: self valueSpace ifAbsent: [ 100 ]
]

{ #category : 'values' }
LDDatatype >> valueOf: aLiteral [
	"Answer the value of the literal, or nil when its text does not fit."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
LDDatatype >> valueSpace [
	"A name for the values that can be compared with mine."

	^ self subclassResponsibility
]
