"
I join each row with the solutions of an LDTable. Two solutions fit when no variable has two different values.

The variables that always have a value on both sides are my keys: I find the solutions with the same keys in a dictionary.
"
Class {
	#name : 'LDTableStep',
	#superclass : 'LDStep',
	#instVars : [
		'table',
		'places',
		'keyIndexes',
		'keyPlaces',
		'indexedRows',
		'index'
	],
	#category : 'RDF-SPARQL-Steps',
	#package : 'RDF-SPARQL',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
LDTableStep class >> on: aTable keys: anArray [
	"The array has the indexes, in a row of the table, of the values that are always there on both sides."

	^ self basicNew setTable: aTable keys: anArray
]

{ #category : 'running' }
LDTableStep >> rowsFor: aRow [

	| rows |
	rows := table rows.
	keyIndexes ifEmpty: [ ^ rows ].
	rows == indexedRows ifFalse: [
			index := rows groupedBy: [ :each | keyIndexes collect: [ :key | each at: key ] ].
			indexedRows := rows ].
	^ index at: (keyPlaces collect: [ :each | aRow at: each ]) ifAbsent: [ #(  ) ]
]

{ #category : 'running' }
LDTableStep >> run: aRow [

	(self rowsFor: aRow) do: [ :each | self runNextWith: each at: places in: aRow ]
]

{ #category : 'running' }
LDTableStep >> setTable: aTable keys: anArray [

	table := aTable.
	places := aTable places.
	keyIndexes := anArray.
	keyPlaces := anArray collect: [ :each | places at: each ]
]
