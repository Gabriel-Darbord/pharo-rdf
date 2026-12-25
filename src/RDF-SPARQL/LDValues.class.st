"
I give solutions that are written in the query. Nil in a row is UNDEF: the variable has no value there.

	LDValues of: #( name age ) rows: #( #( 'Ana' 31 ) #( 'Bo' nil ) )
"
Class {
	#name : 'LDValues',
	#superclass : 'LDPattern',
	#instVars : [
		'columns',
		'rows'
	],
	#category : 'RDF-SPARQL-Patterns',
	#package : 'RDF-SPARQL',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
LDValues class >> of: variables rows: aCollection [
	"Each row is an array with a term, or nil, for each variable."

	^ self basicNew
		  setColumns: (variables collect: [ :each | each asSparqlNode ] as: Array)
		  rows: (aCollection collect: [ :row | row collect: [ :each | each ifNotNil: [ each asRdfTerm ] ] as: Array ] as: Array)
]

{ #category : 'planning' }
LDValues >> addStepsTo: aChain [

	| places |
	places := columns collect: [ :each | aChain frame placeOf: each ].
	aChain addTable: (LDTable places: places rows: [ rows ]) of: columns certain: self certainVariables
]

{ #category : 'accessing' }
LDValues >> certainVariables [

	| found |
	found := Set new.
	columns doWithIndex: [ :each :index | (rows allSatisfy: [ :row | (row at: index) isNotNil ]) ifTrue: [ found add: each ] ].
	^ found
]

{ #category : 'accessing' }
LDValues >> columns [

	^ columns
]

{ #category : 'planning' }
LDValues >> estimateIn: aChain [

	^ (columns anySatisfy: [ :each | aChain hasValueFor: each ])
		  ifTrue: [ rows size / 10 ]
		  ifFalse: [ rows size ]
]

{ #category : 'comparing' }
LDValues >> parts [

	^ {
		  columns.
		  rows }
]

{ #category : 'accessing' }
LDValues >> rows [

	^ rows
]

{ #category : 'initialization' }
LDValues >> setColumns: anArray rows: anArrayOfRows [

	columns := anArray.
	rows := anArrayOfRows
]

{ #category : 'enumerating' }
LDValues >> variablesDo: aBlock [

	columns do: aBlock
]

{ #category : 'writing' }
LDValues >> writeOn: aSparqlWriter [

	aSparqlWriter nextPutAll: 'VALUES ('.
	columns do: [ :each |
			aSparqlWriter
				nextPutAll: ' ';
				writeNode: each ].
	aSparqlWriter nextPutAll: ' ) {'.
	rows do: [ :row |
			aSparqlWriter nextPutAll: ' ('.
			row do: [ :each |
					aSparqlWriter nextPutAll: ' '.
					each ifNil: [ aSparqlWriter nextPutAll: 'UNDEF' ] ifNotNil: [ aSparqlWriter writeNode: each ] ].
			aSparqlWriter nextPutAll: ' )' ].
	aSparqlWriter nextPutAll: ' }'
]
