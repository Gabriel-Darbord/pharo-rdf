"
I am an operator of logic. SPARQL has three answers: true, false, and an error. An error does not matter when the other side decides: false && error is false, and true || error is true.
"
Class {
	#name : 'LDOr',
	#superclass : 'LDOperation',
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'evaluating' }
LDOr >> testBlockIn: aScope [

	| left right |
	left := arguments first testBlockIn: aScope.
	right := arguments second testBlockIn: aScope.
	^ [ :row |
		  (left value: row)
			  ifNil: [
					  (right value: row) == true
						  ifTrue: [ true ]
						  ifFalse: [ nil ] ]
			  ifNotNil: [ :first | first or: [ right value: row ] ] ]
]

{ #category : 'accessing' }
LDOr >> text [

	^ '||'
]

{ #category : 'evaluating' }
LDOr >> valueBlockIn: aScope [

	^ self booleanBlockIn: aScope
]
