"
I look for facts. Each of my three parts is a term, or a variable.
"
Class {
	#name : 'LDTriplePattern',
	#superclass : 'LDPattern',
	#instVars : [
		'subject',
		'predicate',
		'object'
	],
	#category : 'RDF-SPARQL-Patterns',
	#package : 'RDF-SPARQL',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
LDTriplePattern class >> subject: aSubject predicate: aPredicate object: anObject [

	^ self basicNew setSubject: aSubject predicate: aPredicate object: anObject
]

{ #category : 'planning' }
LDTriplePattern >> addStepsTo: aChain [

	aChain
		addStepOver: {
				subject.
				predicate.
				object }
		with: [ :places | LDTripleStep source: aChain source pattern: self places: places ]
]

{ #category : 'planning' }
LDTriplePattern >> estimateIn: aChain [
	"The index knows how many facts have my terms. For a variable that has a value, I take the average over its values."

	| graph count |
	graph := aChain graph.
	count := graph countSubject: (self termOf: subject) predicate: (self termOf: predicate) object: (self termOf: object).
	count = 0 ifTrue: [ ^ 0 ].
	(subject isVariable and: [ aChain hasValueFor: subject ]) ifTrue: [ count := count / (graph subjectCount min: count) ].
	(object isVariable and: [ aChain hasValueFor: object ]) ifTrue: [ count := count / ((self objectCountIn: graph) min: count) ].
	(predicate isVariable and: [ aChain hasValueFor: predicate ]) ifTrue: [ count := count / graph predicateCount ].
	^ count asFloat
]

{ #category : 'evaluating' }
LDTriplePattern >> factsInGraph: aNameOrNil [

	^ { {
		  subject.
		  predicate.
		  object.
		  aNameOrNil } }
]

{ #category : 'accessing' }
LDTriplePattern >> object [

	^ object
]

{ #category : 'planning' }
LDTriplePattern >> objectCountIn: aGraph [

	| count |
	count := predicate isVariable
		         ifTrue: [ aGraph objectCount ]
		         ifFalse: [ aGraph objectCountOf: predicate ].
	^ count max: 1
]

{ #category : 'comparing' }
LDTriplePattern >> parts [

	^ {
		  subject.
		  predicate.
		  object }
]

{ #category : 'accessing' }
LDTriplePattern >> predicate [

	^ predicate
]

{ #category : 'initialization' }
LDTriplePattern >> setSubject: aSubject predicate: aPredicate object: anObject [

	subject := aSubject.
	predicate := aPredicate.
	object := anObject
]

{ #category : 'accessing' }
LDTriplePattern >> subject [

	^ subject
]

{ #category : 'planning' }
LDTriplePattern >> termOf: aTermOrVariable [

	^ aTermOrVariable isVariable
		  ifTrue: [ nil ]
		  ifFalse: [ aTermOrVariable ]
]

{ #category : 'enumerating' }
LDTriplePattern >> variablesDo: aBlock [

	subject isVariable ifTrue: [ aBlock value: subject ].
	predicate isVariable ifTrue: [ aBlock value: predicate ].
	object isVariable ifTrue: [ aBlock value: object ]
]

{ #category : 'writing' }
LDTriplePattern >> writeOn: aSparqlWriter [

	aSparqlWriter
		writeNode: subject;
		nextPutAll: ' ';
		writeVerb: predicate;
		nextPutAll: ' ';
		writeNode: object;
		nextPutAll: ' .'
]
