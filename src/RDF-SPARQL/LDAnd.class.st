"
I am an operator of logic. SPARQL has three answers: true, false, and an error. An error does not matter when the other side decides: false && error is false, and true || error is true.
"
Class {
	#name : 'LDAnd',
	#superclass : 'LDOperation',
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'planning' }
LDAnd >> conjuncts [

	^ arguments flatCollect: [ :each | each conjuncts ]
]

{ #category : 'evaluating' }
LDAnd >> testBlockIn: aScope [

	| left right |
	left := arguments first testBlockIn: aScope.
	right := arguments second testBlockIn: aScope.
	^ [ :row |
		  (left value: row)
			  ifNil: [
					  (right value: row) == false
						  ifTrue: [ false ]
						  ifFalse: [ nil ] ]
			  ifNotNil: [ :first | first and: [ right value: row ] ] ]
]

{ #category : 'accessing' }
LDAnd >> text [

	^ '&&'
]

{ #category : 'evaluating' }
LDAnd >> valueBlockIn: aScope [

	^ self booleanBlockIn: aScope
]
