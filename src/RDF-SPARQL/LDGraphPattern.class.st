"
I look for a pattern in a named graph. When my name is a variable, I look in each named graph and give its name to the variable.
"
Class {
	#name : 'LDGraphPattern',
	#superclass : 'LDPattern',
	#instVars : [
		'name',
		'pattern'
	],
	#category : 'RDF-SPARQL-Patterns',
	#package : 'RDF-SPARQL',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
LDGraphPattern class >> name: aTermOrVariable pattern: aPattern [

	^ self basicNew setName: aTermOrVariable pattern: aPattern
]

{ #category : 'planning' }
LDGraphPattern >> addStepsTo: aChain [

	name isVariable ifFalse: [
			| graph |
			graph := aChain dataset
				         graphNamed: name
				         ifAbsent: [ ^ aChain addStep: LDNoStep new certain: pattern certainVariables possible: pattern variables ].
			^ aChain withSource: (LDGraphSource on: graph) do: [ aChain add: pattern ] ].
	aChain withSource: (self largestSourceIn: aChain) do: [
			aChain
				addStep: (LDNamedGraphStep dataset: aChain dataset source: aChain source place: (aChain frame placeOf: name))
				certain: { name }
				possible: #(  ).
			aChain add: pattern ]
]

{ #category : 'accessing' }
LDGraphPattern >> certainVariables [

	| found |
	found := pattern certainVariables.
	name isVariable ifTrue: [ found add: name ].
	^ found
]

{ #category : 'planning' }
LDGraphPattern >> estimateIn: aChain [

	| source estimate |
	source := name isVariable
		          ifTrue: [ self largestSourceIn: aChain ]
		          ifFalse: [ LDGraphSource on: (aChain dataset graphNamed: name ifAbsent: [ ^ 0 ]) ].
	estimate := aChain withSource: source do: [ pattern estimateIn: aChain ].
	^ (aChain hasValueFor: name)
		  ifTrue: [ estimate ]
		  ifFalse: [ estimate * aChain dataset graphNames size ]
]

{ #category : 'evaluating' }
LDGraphPattern >> factsInGraph: aNameOrNil [

	^ pattern factsInGraph: name
]

{ #category : 'planning' }
LDGraphPattern >> largestSourceIn: aChain [
	"To put the steps in order, I look at one graph only."

	| largest |
	largest := LDGraph new.
	aChain dataset namedGraphsDo: [ :each :graph | graph size > largest size ifTrue: [ largest := graph ] ].
	^ LDGraphSource on: largest
]

{ #category : 'enumerating' }
LDGraphPattern >> mentionedVariablesDo: aBlock [

	name isVariable ifTrue: [ aBlock value: name ].
	pattern mentionedVariablesDo: aBlock
]

{ #category : 'accessing' }
LDGraphPattern >> name [

	^ name
]

{ #category : 'comparing' }
LDGraphPattern >> parts [

	^ {
		  name.
		  pattern }
]

{ #category : 'accessing' }
LDGraphPattern >> pattern [

	^ pattern
]

{ #category : 'initialization' }
LDGraphPattern >> setName: aTermOrVariable pattern: aPattern [

	name := aTermOrVariable.
	pattern := aPattern
]

{ #category : 'rewriting' }
LDGraphPattern >> simplifiedIn: aNamer [

	^ LDGraphPattern name: name pattern: (pattern simplifiedIn: aNamer)
]

{ #category : 'enumerating' }
LDGraphPattern >> variablesDo: aBlock [

	name isVariable ifTrue: [ aBlock value: name ].
	pattern variablesDo: aBlock
]

{ #category : 'writing' }
LDGraphPattern >> writeOn: aSparqlWriter [

	aSparqlWriter
		nextPutAll: 'GRAPH ';
		writeNode: name;
		nextPutAll: ' ';
		writeGroup: pattern
]
