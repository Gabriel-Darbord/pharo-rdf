"
I read the answer that a test of the W3C expects. Beside the formats of the standard, old tests write it as facts about an rs:ResultSet.
"
Class {
	#name : 'LDAnswerReader',
	#superclass : 'Object',
	#instVars : [
		'graph'
	],
	#category : 'RDF-Conformance-Tests-Support',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Support'
}

{ #category : 'reading' }
LDAnswerReader class >> readFrom: anAddress [
	"LDSolutions, a graph, or true or false."

	^ self new readFrom: anAddress
]

{ #category : 'private' }
LDAnswerReader >> indexOf: aNode [

	^ (graph objectsOf: aNode predicate: (self term: 'index')) anyOne value
]

{ #category : 'reading' }
LDAnswerReader >> readFrom: anAddress [

	| extension node |
	extension := anAddress copyAfterLast: $..
	(LDFormat all anySatisfy: [ :each | each extensions includes: extension ]) ifFalse: [
		^ (LDResultFormat forFileName: anAddress) read: (LDManifest contentsAt: anAddress) ].
	graph := LDManifest readGraph: anAddress.
	node := (graph subjectsOf: LDRdf type object: (self term: 'ResultSet'))
		        ifEmpty: [ ^ graph ]
		        ifNotEmpty: [ :found | found anyOne ].
	(graph objectsOf: node predicate: (self term: 'boolean')) ifNotEmpty: [ :found | ^ found anyOne value ].
	^ self solutionsAt: node
]

{ #category : 'private' }
LDAnswerReader >> rowAt: aNode for: names [

	| row |
	row := Array new: names size.
	(graph objectsOf: aNode predicate: (self term: 'binding')) do: [ :each |
			| name |
			name := (graph objectsOf: each predicate: (self term: 'variable')) anyOne lexical.
			row at: (names indexOf: name) put: (graph objectsOf: each predicate: (self term: 'value')) anyOne ].
	^ row
]

{ #category : 'private' }
LDAnswerReader >> solutionsAt: aNode [

	| names solutions |
	names := (graph objectsOf: aNode predicate: (self term: 'resultVariable')) collect: [ :each | each lexical ] as: Array.
	solutions := (graph objectsOf: aNode predicate: (self term: 'solution')) asArray.
	(solutions allSatisfy: [ :each | (graph objectsOf: each predicate: (self term: 'index')) isNotEmpty ]) ifTrue: [
		solutions := solutions sorted: [ :one :other | (self indexOf: one) <= (self indexOf: other) ] ].
	^ LDSolutions variables: names rows: (solutions collect: [ :each | self rowAt: each for: names ])
]

{ #category : 'private' }
LDAnswerReader >> term: aName [

	^ LDIri from: 'http://www.w3.org/2001/sw/DataAccess/tests/result-set#' , aName
]
