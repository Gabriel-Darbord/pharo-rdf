"
I am a term in an expression: my value is the term.

	LDConstant on: 18
"
Class {
	#name : 'LDConstant',
	#superclass : 'LDExpression',
	#instVars : [
		'term'
	],
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'instance creation' }
LDConstant class >> on: anObject [

	^ self basicNew setTerm: anObject asRdfTerm
]

{ #category : 'comparing' }
LDConstant >> = anObject [

	^ self class == anObject class and: [ term = anObject term ]
]

{ #category : 'comparing' }
LDConstant >> hash [

	^ term hash
]

{ #category : 'initialization' }
LDConstant >> setTerm: aTerm [

	term := aTerm
]

{ #category : 'accessing' }
LDConstant >> term [

	^ term
]

{ #category : 'evaluating' }
LDConstant >> valueBlockIn: aScope [

	^ [ :row | term ]
]

{ #category : 'writing' }
LDConstant >> writeOn: aSparqlWriter [

	aSparqlWriter writeNode: term
]
