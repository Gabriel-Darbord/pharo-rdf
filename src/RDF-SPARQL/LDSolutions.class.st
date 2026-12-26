"
I am the answer of a SELECT: the names of its variables, and its solutions in their order. I am a collection of LDSolution.

	| people |
	people := LDGraph fromTurtle: '<http://a.org/ada> <http://xmlns.com/foaf/0.1/name> ""Ada"" .'.
	(people query: 'SELECT ?name { ?who <http://xmlns.com/foaf/0.1/name> ?name }') collect: [ :each | each at: #name ]
"
Class {
	#name : 'LDSolutions',
	#superclass : 'SequenceableCollection',
	#instVars : [
		'variables',
		'rows'
	],
	#category : 'RDF-SPARQL-Results',
	#package : 'RDF-SPARQL',
	#tag : 'Results'
}

{ #category : 'instance creation' }
LDSolutions class >> variables: aCollection rows: aCollectionOfArrays [
	"The variables are names. Each array has a term, or nil, for each variable."

	^ self basicNew setVariables: (aCollection collect: [ :each | each asString ] as: Array) rows: aCollectionOfArrays asArray
]

{ #category : 'accessing' }
LDSolutions >> at: anInteger [

	^ LDSolution variables: variables values: (rows at: anInteger)
]

{ #category : 'accessing' }
LDSolutions >> at: anInteger put: anObject [

	self shouldNotImplement
]

{ #category : 'private' }
LDSolutions >> indexOfVariable: aName [

	^ variables indexOf: aName asString ifAbsent: [ LDError signal: 'No variable has the name ' , aName asString ]
]

{ #category : 'printing' }
LDSolutions >> printOn: aStream [

	aStream << self class name << '('.
	aStream print: rows size.
	aStream << ' of ?' << (variables joinUsing: ' ?') << ')'
]

{ #category : 'accessing' }
LDSolutions >> rows [
	"An array of terms for each solution, in the order of my variables. Nil stands for no value."

	^ rows
]

{ #category : 'accessing' }
LDSolutions >> rowsWith: names [
	"My rows with these columns. A name that I do not have gives nil."

	| indexes |
	indexes := names collect: [ :each | variables indexOf: each asString ].
	^ rows collect: [ :row |
			  indexes collect: [ :each |
					  each = 0
						  ifTrue: [ nil ]
						  ifFalse: [ row at: each ] ] ]
]

{ #category : 'initialization' }
LDSolutions >> setVariables: anArray rows: anArrayOfArrays [

	variables := anArray.
	rows := anArrayOfArrays
]

{ #category : 'accessing' }
LDSolutions >> size [

	^ rows size
]

{ #category : 'accessing' }
LDSolutions >> species [

	^ Array
]

{ #category : 'accessing' }
LDSolutions >> valuesOf: aName [
	"The values of one variable, in the order of the solutions."

	| index |
	index := self indexOfVariable: aName.
	^ rows collect: [ :each | each at: index ]
]

{ #category : 'accessing' }
LDSolutions >> variables [
	"The names of the variables, in the order of SELECT."

	^ variables
]

{ #category : 'writing' }
LDSolutions >> writeAsAnswerOn: aResultWriter [

	aResultWriter writeSolutions: self
]
