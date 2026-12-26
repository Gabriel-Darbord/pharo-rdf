"
I take the values of an aggregate in one group, and I answer the result, or nil for an error.

A row in which the expression of the aggregate has an error gives me nil. I skip it, as COUNT does. SUM, AVG and MIN have no result then.
"
Class {
	#name : 'LDCollector',
	#superclass : 'Object',
	#instVars : [
		'seen'
	],
	#category : 'RDF-SPARQL-Aggregates',
	#package : 'RDF-SPARQL',
	#tag : 'Aggregates'
}

{ #category : 'accessing' }
LDCollector class >> classFor: aName [

	^ self allSubclasses detect: [ :each | each names includes: aName ]
]

{ #category : 'instance creation' }
LDCollector class >> for: anAggregate [

	^ self new
		  setAggregate: anAggregate;
		  yourself
]

{ #category : 'accessing' }
LDCollector class >> names [
	"The aggregates that I compute."

	^ #(  )
]

{ #category : 'collecting' }
LDCollector >> add: aValueOrNil [
	"Nil stands for an error."

	aValueOrNil ifNil: [ ^ self addError ].
	seen ifNotNil: [
			(seen includes: aValueOrNil) ifTrue: [ ^ self ].
			seen add: aValueOrNil ].
	self collect: aValueOrNil
]

{ #category : 'collecting' }
LDCollector >> addError [

	
]

{ #category : 'collecting' }
LDCollector >> collect: aTerm [

	self subclassResponsibility
]

{ #category : 'accessing' }
LDCollector >> result [
	"A term, or nil when there is no value."

	^ self subclassResponsibility
]

{ #category : 'initialization' }
LDCollector >> setAggregate: anAggregate [

	anAggregate isDistinct ifTrue: [ seen := Set new ]
]
