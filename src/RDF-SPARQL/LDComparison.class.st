"
I compare two values with = != < > <= or >=. The terms compare themselves, with #hasSameValueAs: and #isValueLessThan:. Two values that have no order, such as a number and a text, give an error.
"
Class {
	#name : 'LDComparison',
	#superclass : 'LDOperation',
	#instVars : [
		'operator'
	],
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'instance creation' }
LDComparison class >> operator: aSymbol with: anObject with: otherObject [

	^ (self with: anObject with: otherObject)
		  setOperator: aSymbol asSymbol;
		  yourself
]

{ #category : 'evaluating' }
LDComparison >> comparisonBlock [
	"A block that compares two terms."

	^ operator caseOf: {
			  ([ #= ] -> [ [ :one :other | one hasSameValueAs: other ] ]).
			  ([ #'!=' ] -> [ [ :one :other | (one hasSameValueAs: other) ifNotNil: [ :same | same not ] ] ]).
			  ([ #< ] -> [ [ :one :other | one isValueLessThan: other ] ]).
			  ([ #> ] -> [ [ :one :other | other isValueLessThan: one ] ]).
			  ([ #'<=' ] -> [ [ :one :other | (one isValueLessThan: other) ifNotNil: [ :less | less or: [ one hasSameValueAs: other ] ] ] ]).
			  ([ #'>=' ] -> [ [ :one :other | (other isValueLessThan: one) ifNotNil: [ :less | less or: [ one hasSameValueAs: other ] ] ] ]) }
]

{ #category : 'initialization' }
LDComparison >> setOperator: aSymbol [

	operator := aSymbol
]

{ #category : 'evaluating' }
LDComparison >> testBlockIn: aScope [

	| left right comparison |
	left := arguments first valueBlockIn: aScope.
	right := arguments second valueBlockIn: aScope.
	comparison := self comparisonBlock.
	^ [ :row | (left value: row) ifNotNil: [ :one | (right value: row) ifNotNil: [ :other | comparison value: one value: other ] ] ]
]

{ #category : 'accessing' }
LDComparison >> text [

	^ operator
]

{ #category : 'evaluating' }
LDComparison >> valueBlockIn: aScope [

	^ self booleanBlockIn: aScope
]
