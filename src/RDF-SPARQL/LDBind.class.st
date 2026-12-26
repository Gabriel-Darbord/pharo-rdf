"
I give the solutions of a pattern, with the value of an expression in one variable more. An error leaves the variable without a value.
"
Class {
	#name : 'LDBind',
	#superclass : 'LDPattern',
	#instVars : [
		'pattern',
		'variable',
		'expression'
	],
	#category : 'RDF-SPARQL-Patterns',
	#package : 'RDF-SPARQL',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
LDBind class >> on: aPattern variable: aVariable expression: anExpression [

	^ self basicNew setPattern: aPattern variable: aVariable expression: anExpression
]

{ #category : 'planning' }
LDBind >> addStepsTo: aChain [

	aChain add: pattern.
	aChain addBinding: variable to: expression visible: pattern variables
]

{ #category : 'accessing' }
LDBind >> certainVariables [
	"The expression can be an error, so my variable is not certain."

	^ pattern certainVariables
]

{ #category : 'testing' }
LDBind >> continuesGroup [

	^ true
]

{ #category : 'planning' }
LDBind >> estimateIn: aChain [

	^ pattern estimateIn: aChain
]

{ #category : 'accessing' }
LDBind >> expression [

	^ expression
]

{ #category : 'planning' }
LDBind >> isSafeIn: aChain [

	^ (aChain changes: (expression variables intersection: pattern variables) except: pattern certainVariables) not
]

{ #category : 'enumerating' }
LDBind >> mentionedVariablesDo: aBlock [

	pattern mentionedVariablesDo: aBlock.
	aBlock value: variable.
	expression variablesDo: aBlock
]

{ #category : 'comparing' }
LDBind >> parts [

	^ {
		  pattern.
		  variable.
		  expression }
]

{ #category : 'accessing' }
LDBind >> pattern [

	^ pattern
]

{ #category : 'initialization' }
LDBind >> setPattern: aPattern variable: aVariable expression: anExpression [

	pattern := aPattern.
	variable := aVariable.
	expression := anExpression
]

{ #category : 'rewriting' }
LDBind >> simplifiedIn: aNamer [

	^ LDBind on: (pattern simplifiedIn: aNamer) variable: variable expression: expression
]

{ #category : 'accessing' }
LDBind >> variable [

	^ variable
]

{ #category : 'enumerating' }
LDBind >> variablesDo: aBlock [

	pattern variablesDo: aBlock.
	aBlock value: variable
]

{ #category : 'writing' }
LDBind >> writeContentsOn: aSparqlWriter [

	aSparqlWriter writeBefore: pattern.
	aSparqlWriter
		nextPutAll: 'BIND ';
		writeNaming: expression as: variable
]

{ #category : 'writing' }
LDBind >> writeOn: aSparqlWriter [

	aSparqlWriter writeGroup: self
]
