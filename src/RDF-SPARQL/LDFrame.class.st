"
I hold the row that a part of a query begins with: its base.

The base of a query has the values that the program gave to its variables. The base of EXISTS has the values of the solution to test, and it changes for each solution. The variables that get their value from the base are my parameters. They have the same value everywhere in my part of the query, as if the value was written in its text.

What does not depend on the solutions before it, such as the right side of MINUS, begins with my base.
"
Class {
	#name : 'LDFrame',
	#superclass : 'Object',
	#instVars : [
		'execution',
		'layout',
		'parameters',
		'base'
	],
	#category : 'RDF-SPARQL-Evaluation',
	#package : 'RDF-SPARQL',
	#tag : 'Evaluation'
}

{ #category : 'instance creation' }
LDFrame class >> execution: anExecution layout: aLayout parameters: aSet [

	^ self basicNew setExecution: anExecution layout: aLayout parameters: aSet
]

{ #category : 'accessing' }
LDFrame >> base [

	^ base
]

{ #category : 'accessing' }
LDFrame >> base: aRow [

	base := aRow
]

{ #category : 'accessing' }
LDFrame >> execution [

	^ execution
]

{ #category : 'accessing' }
LDFrame >> hasParameter: aVariable [

	^ parameters includes: aVariable
]

{ #category : 'accessing' }
LDFrame >> layout [

	^ layout
]

{ #category : 'accessing' }
LDFrame >> newRow [
	"A row that begins as my base."

	^ base copy
]

{ #category : 'accessing' }
LDFrame >> parameters [
	"The set of the variables that can have a value in my base."

	^ parameters
]

{ #category : 'accessing' }
LDFrame >> placeOf: aVariable [

	^ layout placeOf: aVariable
]

{ #category : 'accessing' }
LDFrame >> setExecution: anExecution layout: aLayout parameters: aSet [

	execution := anExecution.
	layout := aLayout.
	parameters := aSet
]
