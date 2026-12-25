"
I make facts from the template of a CONSTRUCT, an INSERT or a DELETE, once for each solution.

A blank node of the template is a new node in each solution. I leave out a fact with a variable that has no value, and a fact that RDF does not allow, such as one with a literal as its subject.
"
Class {
	#name : 'LDFactMaker',
	#superclass : 'Object',
	#instVars : [
		'facts',
		'variables',
		'hidden'
	],
	#category : 'RDF-SPARQL-Evaluation',
	#package : 'RDF-SPARQL',
	#tag : 'Evaluation'
}

{ #category : 'instance creation' }
LDFactMaker class >> on: aCollection [
	"The collection has an LDTriplePattern for each fact, or an LDGraphPattern with such patterns inside."

	^ self basicNew setPatterns: aCollection
]

{ #category : 'testing' }
LDFactMaker >> isFact: terms like: fact [

	(terms first: 3) do: [ :each | each ifNil: [ ^ false ] ].
	(terms first isIri or: [ terms first isBlankNode ]) ifFalse: [ ^ false ].
	terms second isIri ifFalse: [ ^ false ].
	^ fact fourth isNil or: [ terms fourth isNotNil and: [ terms fourth isIri ] ]
]

{ #category : 'testing' }
LDFactMaker >> makesNodes [
	"Whether my facts have blank nodes that are new for each solution."

	^ hidden isNotEmpty
]

{ #category : 'initialization' }
LDFactMaker >> setPatterns: aCollection [

	facts := aCollection flatCollect: [ :each | each factsInGraph: nil ].
	hidden := Set new.
	variables := OrderedCollection new.
	facts do: [ :fact |
			fact do: [ :each |
					(each isNotNil and: [ each isVariable ]) ifTrue: [
							each isHidden
								ifTrue: [ hidden add: each ]
								ifFalse: [ (variables includes: each) ifFalse: [ variables add: each ] ] ] ] ]
]

{ #category : 'accessing' }
LDFactMaker >> valuesOf: anArray factsDo: aBlock [
	"Give the subject, the predicate, the object and the name of the graph, or nil, of each fact for the values of my variables."

	| values |
	values := Dictionary new.
	variables doWithIndex: [ :each :index | values at: each put: (anArray at: index) ].
	hidden do: [ :each | values at: each put: LDBlankNode new ].
	facts do: [ :fact |
			| terms |
			terms := fact collect: [ :each |
					         (each isNotNil and: [ each isVariable ])
						         ifTrue: [ values at: each ]
						         ifFalse: [ each ] ].
			(self isFact: terms like: fact) ifTrue: [
					aBlock
						value: terms first
						value: terms second
						value: terms third
						value: terms fourth ] ]
]

{ #category : 'accessing' }
LDFactMaker >> variables [
	"Those that a solution must give, in the order of its values."

	^ variables asArray
]
