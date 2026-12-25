"
I give the solutions of all my patterns, one after the other.
"
Class {
	#name : 'LDUnion',
	#superclass : 'LDPattern',
	#instVars : [
		'patterns'
	],
	#category : 'RDF-SPARQL-Patterns',
	#package : 'RDF-SPARQL',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
LDUnion class >> of: aCollection [

	^ self basicNew setPatterns: aCollection asArray
]

{ #category : 'planning' }
LDUnion >> addStepsTo: aChain [

	| chains |
	chains := patterns collect: [ :each |
			          aChain branchChain
				          add: each;
				          yourself ].
	aChain
		addStep: (LDUnionStep on: chains)
		certain: (chains allButFirst inject: chains first certain into: [ :found :each | found intersection: each certain ])
		possible: (chains flatCollect: [ :each | each possible ])
]

{ #category : 'accessing' }
LDUnion >> certainVariables [

	^ patterns allButFirst inject: patterns first certainVariables into: [ :found :each | found intersection: each certainVariables ]
]

{ #category : 'planning' }
LDUnion >> estimateIn: aChain [

	^ patterns sum: [ :each | each estimateIn: aChain ]
]

{ #category : 'enumerating' }
LDUnion >> mentionedVariablesDo: aBlock [

	patterns do: [ :each | each mentionedVariablesDo: aBlock ]
]

{ #category : 'comparing' }
LDUnion >> parts [

	^ patterns
]

{ #category : 'accessing' }
LDUnion >> patterns [

	^ patterns
]

{ #category : 'initialization' }
LDUnion >> setPatterns: anArray [

	patterns := anArray
]

{ #category : 'rewriting' }
LDUnion >> simplifiedIn: aNamer [

	^ LDUnion of: (patterns collect: [ :each | each simplifiedIn: aNamer ])
]

{ #category : 'enumerating' }
LDUnion >> variablesDo: aBlock [

	patterns do: [ :each | each variablesDo: aBlock ]
]

{ #category : 'writing' }
LDUnion >> writeOn: aSparqlWriter [

	patterns do: [ :each | aSparqlWriter writeGroup: each ] separatedBy: [ aSparqlWriter nextPutAll: ' UNION ' ]
]

{ #category : 'building' }
LDUnion >> | aPattern [

	^ LDUnion of: (patterns copyWith: aPattern)
]
