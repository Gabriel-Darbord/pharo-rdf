"
I look for what fits all my patterns together. Without any pattern I have one solution, which is empty.
"
Class {
	#name : 'LDJoin',
	#superclass : 'LDPattern',
	#instVars : [
		'patterns'
	],
	#category : 'RDF-SPARQL-Patterns',
	#package : 'RDF-SPARQL',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
LDJoin class >> allOf: aCollection [
	"The pattern itself when there is only one, unless it has a FILTER. In OPTIONAL { { ... FILTER } } the FILTER belongs to the inner braces, and I am the outer ones."

	^ (aCollection size = 1 and: [ aCollection anyOne optionalConditions isEmpty ])
		  ifTrue: [ aCollection anyOne ]
		  ifFalse: [ self of: aCollection ]
]

{ #category : 'instance creation' }
LDJoin class >> none [
	"The pattern {}."

	^ self of: #(  )
]

{ #category : 'instance creation' }
LDJoin class >> of: aCollection [

	^ self basicNew setPatterns: aCollection asArray
]

{ #category : 'planning' }
LDJoin >> addStepsTo: aChain [

	self orderedFor: aChain do: [ :each :estimate | aChain add: each ]
]

{ #category : 'accessing' }
LDJoin >> certainVariables [

	^ patterns inject: Set new into: [ :found :each |
			  found
				  addAll: each certainVariables;
				  yourself ]
]

{ #category : 'planning' }
LDJoin >> costOf: aPattern in: aChain [
	"A pattern that shares no variable with what is known multiplies the rows, so it had better come late."

	| estimate variables |
	estimate := aPattern estimateIn: aChain.
	aChain possible ifEmpty: [ ^ estimate ].
	variables := aPattern variables.
	^ (variables isEmpty or: [ variables anySatisfy: [ :each | aChain hasValueFor: each ] ])
		  ifTrue: [ estimate ]
		  ifFalse: [ (estimate max: 1) * 100 ]
]

{ #category : 'planning' }
LDJoin >> estimateIn: aChain [

	| trial total |
	trial := aChain branchChain.
	total := 1.
	self orderedFor: trial do: [ :each :estimate |
			total := total * estimate.
			trial possible addAll: each variables ].
	^ total
]

{ #category : 'evaluating' }
LDJoin >> factsInGraph: aNameOrNil [

	^ patterns flatCollect: [ :each | each factsInGraph: aNameOrNil ]
]

{ #category : 'enumerating' }
LDJoin >> mentionedVariablesDo: aBlock [

	patterns do: [ :each | each mentionedVariablesDo: aBlock ]
]

{ #category : 'planning' }
LDJoin >> orderedFor: aChain do: aBlock [
	"Give the pattern with the fewest solutions first, and then always the one with the fewest for what is known by then. The block must tell the chain about the pattern before I choose the next one."

	| waiting |
	waiting := patterns asOrderedCollection.
	[ waiting isEmpty ] whileFalse: [
			| best estimate |
			best := nil.
			waiting do: [ :each |
					| candidate |
					candidate := self costOf: each in: aChain.
					(best isNil or: [ candidate < estimate ]) ifTrue: [
							best := each.
							estimate := candidate ] ].
			waiting removeAt: (waiting identityIndexOf: best).
			aBlock value: best value: estimate ]
]

{ #category : 'comparing' }
LDJoin >> parts [

	^ patterns
]

{ #category : 'accessing' }
LDJoin >> patterns [

	^ patterns
]

{ #category : 'accessing' }
LDJoin >> patternsToJoin [

	^ patterns
]

{ #category : 'initialization' }
LDJoin >> setPatterns: anArray [

	patterns := anArray
]

{ #category : 'rewriting' }
LDJoin >> simplifiedIn: aNamer [

	^ LDJoin allOf: (patterns flatCollect: [ :each | (each simplifiedIn: aNamer) patternsToJoin ])
]

{ #category : 'enumerating' }
LDJoin >> variablesDo: aBlock [

	patterns do: [ :each | each variablesDo: aBlock ]
]

{ #category : 'writing' }
LDJoin >> writeContentsOn: aSparqlWriter [
	"An OPTIONAL, a MINUS or a BIND goes with all that is written before it. So it can only stand first here, or in braces of its own."

	patterns doWithIndex: [ :each :index |
			index > 1 ifTrue: [ aSparqlWriter newLine ].
			(index = 1 and: [ each continuesGroup ])
				ifTrue: [ each writeContentsOn: aSparqlWriter ]
				ifFalse: [ each writeOn: aSparqlWriter ] ]
]

{ #category : 'writing' }
LDJoin >> writeOn: aSparqlWriter [

	aSparqlWriter writeGroup: self
]
