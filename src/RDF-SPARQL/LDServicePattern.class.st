"
I ask another server, with SERVICE. I open no connection: the program gives a block that asks, see LDQueryOptions. Without it a query with SERVICE is refused.
"
Class {
	#name : 'LDServicePattern',
	#superclass : 'LDPattern',
	#instVars : [
		'name',
		'pattern',
		'isSilent'
	],
	#category : 'RDF-SPARQL-Patterns',
	#package : 'RDF-SPARQL',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
LDServicePattern class >> name: aTermOrVariable pattern: aPattern isSilent: aBoolean [

	^ self basicNew setName: aTermOrVariable pattern: aPattern isSilent: aBoolean
]

{ #category : 'planning' }
LDServicePattern >> addStepsTo: aChain [
	"With a variable as the name, the server is known only when the query runs."

	| execution |
	name isVariable ifTrue: [
		^ aChain addStep: (LDServiceStep pattern: self chain: aChain) certain: #(  ) possible: pattern variables ].
	execution := aChain frame execution.
	aChain
		addTable: (LDTable
				 places: (self columns collect: [ :each | aChain frame placeOf: each ])
				 rows: [ execution rowsOf: self columns fromService: self at: name ])
		of: self columns
		certain: self certainVariables
]

{ #category : 'accessing' }
LDServicePattern >> certainVariables [
	"Nobody knows what the other server answers."

	^ Set new
]

{ #category : 'planning' }
LDServicePattern >> columns [
	"What the other server can answer."

	^ (LDSelect on: pattern) columns
]

{ #category : 'planning' }
LDServicePattern >> estimateIn: aChain [
	"When the name is a variable, another pattern must give it a value first."

	^ (aChain hasValueFor: name)
		  ifTrue: [ 1000 ]
		  ifFalse: [ 1.0e30 ]
]

{ #category : 'testing' }
LDServicePattern >> isSilent [
	"Whether a failure of the other server counts as one empty solution."

	^ isSilent
]

{ #category : 'accessing' }
LDServicePattern >> name [

	^ name
]

{ #category : 'comparing' }
LDServicePattern >> parts [

	^ {
		  name.
		  pattern.
		  isSilent }
]

{ #category : 'accessing' }
LDServicePattern >> pattern [

	^ pattern
]

{ #category : 'initialization' }
LDServicePattern >> setName: aTermOrVariable pattern: aPattern isSilent: aBoolean [

	name := aTermOrVariable.
	pattern := aPattern.
	isSilent := aBoolean
]

{ #category : 'enumerating' }
LDServicePattern >> variablesDo: aBlock [

	name isVariable ifTrue: [ aBlock value: name ].
	pattern variablesDo: aBlock
]

{ #category : 'writing' }
LDServicePattern >> writeOn: aSparqlWriter [

	aSparqlWriter nextPutAll: 'SERVICE '.
	isSilent ifTrue: [ aSparqlWriter nextPutAll: 'SILENT ' ].
	aSparqlWriter
		writeNode: name;
		nextPutAll: ' ';
		writeGroup: pattern
]
