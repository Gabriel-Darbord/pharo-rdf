"
I give the solutions of a pattern, with more values from the addition where it fits. A solution that the addition does not fit stays as it is.

A filter written directly in the addition sees the variables of the pattern too. When it refuses, the solution stays without the addition.
"
Class {
	#name : 'LDOptional',
	#superclass : 'LDPattern',
	#instVars : [
		'pattern',
		'addition'
	],
	#category : 'RDF-SPARQL-Patterns',
	#package : 'RDF-SPARQL',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
LDOptional class >> on: aPattern with: anAddition [

	^ self basicNew setPattern: aPattern addition: anAddition
]

{ #category : 'planning' }
LDOptional >> addStepsTo: aChain [

	| chain visible |
	aChain add: pattern.
	chain := aChain branchChain.
	visible := pattern variables | addition variables.
	chain addConditions: self liftedConditions visible: visible during: [ chain add: addition patternWithoutOptionalConditions ].
	aChain addStep: (LDOptionalStep on: chain) certain: #(  ) possible: addition variables
]

{ #category : 'accessing' }
LDOptional >> addition [

	^ addition
]

{ #category : 'accessing' }
LDOptional >> certainVariables [

	^ pattern certainVariables
]

{ #category : 'testing' }
LDOptional >> continuesGroup [

	^ true
]

{ #category : 'planning' }
LDOptional >> estimateIn: aChain [

	^ pattern estimateIn: aChain
]

{ #category : 'planning' }
LDOptional >> isSafeIn: aChain [

	| variables |
	variables := addition variables.
	self liftedConditions ifNotEmpty: [
			| visible |
			visible := variables | pattern variables.
			self liftedConditions do: [ :each | variables addAll: (each variables intersection: visible) ] ].
	^ (aChain changes: variables except: pattern certainVariables) not
]

{ #category : 'planning' }
LDOptional >> liftedConditions [
	"The FILTER that stands directly in the braces of OPTIONAL also sees the variables before OPTIONAL."

	^ addition optionalConditions
]

{ #category : 'enumerating' }
LDOptional >> mentionedVariablesDo: aBlock [

	pattern mentionedVariablesDo: aBlock.
	addition mentionedVariablesDo: aBlock
]

{ #category : 'comparing' }
LDOptional >> parts [

	^ {
		  pattern.
		  addition }
]

{ #category : 'accessing' }
LDOptional >> pattern [

	^ pattern
]

{ #category : 'initialization' }
LDOptional >> setPattern: aPattern addition: anAddition [

	pattern := aPattern.
	addition := anAddition
]

{ #category : 'rewriting' }
LDOptional >> simplifiedIn: aNamer [

	^ LDOptional on: (pattern simplifiedIn: aNamer) with: (addition simplifiedIn: aNamer)
]

{ #category : 'enumerating' }
LDOptional >> variablesDo: aBlock [

	pattern variablesDo: aBlock.
	addition variablesDo: aBlock
]

{ #category : 'writing' }
LDOptional >> writeContentsOn: aSparqlWriter [

	aSparqlWriter writeBefore: pattern.
	aSparqlWriter nextPutAll: 'OPTIONAL '.
	aSparqlWriter writeGroup: addition
]

{ #category : 'writing' }
LDOptional >> writeOn: aSparqlWriter [

	aSparqlWriter writeGroup: self
]
