"
I add, subtract, multiply or divide two numbers. With one argument I am the sign before a number. The datatype of the result depends on those of the arguments, as LDNumberDatatype says.
"
Class {
	#name : 'LDArithmetic',
	#superclass : 'LDOperation',
	#instVars : [
		'operator'
	],
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'instance creation' }
LDArithmetic class >> operator: aSymbol with: anObject with: otherObject [

	^ (self with: anObject with: otherObject)
		  setOperator: aSymbol asSymbol;
		  yourself
]

{ #category : 'instance creation' }
LDArithmetic class >> sign: aSymbol on: anObject [

	^ (self on: anObject)
		  setOperator: aSymbol asSymbol;
		  yourself
]

{ #category : 'evaluating' }
LDArithmetic >> operationSelector [

	^ operator caseOf: {
			  ([ #+ ] -> [ #plus: ]).
			  ([ #- ] -> [ #minus: ]).
			  ([ #* ] -> [ #times: ]).
			  ([ #/ ] -> [ #dividedBy: ]) }
]

{ #category : 'initialization' }
LDArithmetic >> setOperator: aSymbol [

	operator := aSymbol
]

{ #category : 'evaluating' }
LDArithmetic >> signBlockIn: aScope [

	| value |
	value := arguments first valueBlockIn: aScope.
	^ operator = #-
		  ifTrue: [ [ :row | (value value: row) ifNotNil: [ :term | term negatedNumber ] ] ]
		  ifFalse: [
				  [ :row |
					  (value value: row) ifNotNil: [ :term |
							  term isNumeric
								  ifTrue: [ term ]
								  ifFalse: [ nil ] ] ] ]
]

{ #category : 'accessing' }
LDArithmetic >> text [

	^ operator
]

{ #category : 'evaluating' }
LDArithmetic >> valueBlockIn: aScope [

	| left right selector |
	arguments size = 1 ifTrue: [ ^ self signBlockIn: aScope ].
	left := arguments first valueBlockIn: aScope.
	right := arguments second valueBlockIn: aScope.
	selector := self operationSelector.
	^ [ :row | (left value: row) ifNotNil: [ :one | (right value: row) ifNotNil: [ :other | one perform: selector with: other ] ] ]
]
