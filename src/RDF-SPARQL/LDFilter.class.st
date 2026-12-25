"
I give the solutions of a pattern for which all my conditions are true. An error counts as false. My conditions see only the variables of my pattern.
"
Class {
	#name : 'LDFilter',
	#superclass : 'LDPattern',
	#instVars : [
		'pattern',
		'conditions'
	],
	#category : 'RDF-SPARQL-Patterns',
	#package : 'RDF-SPARQL',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
LDFilter class >> on: aPattern conditions: aCollection [

	^ self basicNew setPattern: aPattern conditions: aCollection asArray
]

{ #category : 'planning' }
LDFilter >> addStepsTo: aChain [

	aChain addConditions: conditions visible: pattern variables during: [ aChain add: pattern ]
]

{ #category : 'accessing' }
LDFilter >> certainVariables [

	^ pattern certainVariables
]

{ #category : 'planning' }
LDFilter >> conditionVariables [

	^ (conditions flatCollect: [ :each | each variables ]) asSet
]

{ #category : 'accessing' }
LDFilter >> conditions [

	^ conditions
]

{ #category : 'planning' }
LDFilter >> estimateIn: aChain [

	^ (pattern estimateIn: aChain) / 2
]

{ #category : 'building' }
LDFilter >> filter: anObject [

	^ LDFilter on: pattern conditions: (conditions copyWith: anObject asSparqlExpression)
]

{ #category : 'planning' }
LDFilter >> isSafeIn: aChain [

	^ (aChain changes: (self conditionVariables intersection: pattern variables) except: pattern certainVariables) not
]

{ #category : 'enumerating' }
LDFilter >> mentionedVariablesDo: aBlock [

	pattern mentionedVariablesDo: aBlock.
	conditions do: [ :each | each variablesDo: aBlock ]
]

{ #category : 'planning' }
LDFilter >> optionalConditions [

	^ conditions
]

{ #category : 'comparing' }
LDFilter >> parts [

	^ {
		  pattern.
		  conditions }
]

{ #category : 'accessing' }
LDFilter >> pattern [

	^ pattern
]

{ #category : 'planning' }
LDFilter >> patternWithoutOptionalConditions [

	^ pattern
]

{ #category : 'initialization' }
LDFilter >> setPattern: aPattern conditions: anArray [

	pattern := aPattern.
	conditions := anArray
]

{ #category : 'testing' }
LDFilter >> sharesGroup [

	^ false
]

{ #category : 'rewriting' }
LDFilter >> simplifiedIn: aNamer [

	^ LDFilter on: (pattern simplifiedIn: aNamer) conditions: conditions
]

{ #category : 'enumerating' }
LDFilter >> variablesDo: aBlock [

	pattern variablesDo: aBlock
]

{ #category : 'writing' }
LDFilter >> writeContentsOn: aSparqlWriter [

	aSparqlWriter writeBefore: pattern.
	conditions
		do: [ :each |
				aSparqlWriter
					nextPutAll: 'FILTER ';
					writeCondition: each ]
		separatedBy: [ aSparqlWriter newLine ]
]

{ #category : 'writing' }
LDFilter >> writeOn: aSparqlWriter [

	aSparqlWriter writeGroup: self
]
