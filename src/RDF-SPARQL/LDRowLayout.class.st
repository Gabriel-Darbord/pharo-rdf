"
I give each variable of a query its place in a row. A row is an array. Its place holds nil while the variable has no value.

A subquery has a layout of its own, because its variables are not those of the query around it. An aggregate also has a place: its value is computed once for each group.

	LDRowLayout new placeOf: #x asSparqlNode
"
Class {
	#name : 'LDRowLayout',
	#superclass : 'Object',
	#instVars : [
		'places',
		'hiddenCount'
	],
	#category : 'RDF-SPARQL-Evaluation',
	#package : 'RDF-SPARQL',
	#tag : 'Evaluation'
}

{ #category : 'initialization' }
LDRowLayout >> initialize [

	super initialize.
	places := Dictionary new.
	hiddenCount := 0
]

{ #category : 'accessing' }
LDRowLayout >> newPlace [
	"A place that no part of the query names."

	^ self placeOf: self nextHiddenVariable
]

{ #category : 'accessing' }
LDRowLayout >> newRow [

	^ Array new: places size
]

{ #category : 'accessing' }
LDRowLayout >> nextHiddenVariable [
	"A name with a space cannot come from the text of a query."

	hiddenCount := hiddenCount + 1.
	^ LDHiddenVariable named: ' ' , hiddenCount printString
]

{ #category : 'accessing' }
LDRowLayout >> placeOf: aVariableOrAggregate [

	^ places at: aVariableOrAggregate ifAbsentPut: [ places size + 1 ]
]
