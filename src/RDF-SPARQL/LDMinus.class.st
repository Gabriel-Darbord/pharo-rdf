"
I give the solutions of a pattern, but those that a solution of another pattern fits. Two solutions without a common variable do not fit here, so they remove nothing.
"
Class {
	#name : 'LDMinus',
	#superclass : 'LDPattern',
	#instVars : [
		'pattern',
		'removed'
	],
	#category : 'RDF-SPARQL-Patterns',
	#package : 'RDF-SPARQL',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
LDMinus class >> on: aPattern without: otherPattern [

	^ self basicNew setPattern: aPattern removed: otherPattern
]

{ #category : 'planning' }
LDMinus >> addStepsTo: aChain [

	| common table certain |
	aChain add: pattern.
	common := self commonVariables reject: [ :each | (aChain frame hasParameter: each) and: [ aChain certain includes: each ] ].
	common ifEmpty: [ ^ self ].
	certain := removed certainVariables.
	table := aChain tableOf: removed for: common asArray.
	aChain
		addStep: (LDMinusStep frame: aChain frame table: table isCertain: (common allSatisfy: [ :each |
					  (certain includes: each) and: [ (aChain certain includes: each) and: [ (aChain frame hasParameter: each) not ] ] ]))
		certain: #(  )
		possible: #(  )
]

{ #category : 'accessing' }
LDMinus >> certainVariables [

	^ pattern certainVariables
]

{ #category : 'planning' }
LDMinus >> commonVariables [

	^ pattern variables intersection: removed variables
]

{ #category : 'testing' }
LDMinus >> continuesGroup [

	^ true
]

{ #category : 'planning' }
LDMinus >> estimateIn: aChain [

	^ pattern estimateIn: aChain
]

{ #category : 'planning' }
LDMinus >> isSafeIn: aChain [

	^ (aChain changes: self commonVariables except: pattern certainVariables) not
]

{ #category : 'enumerating' }
LDMinus >> mentionedVariablesDo: aBlock [

	pattern mentionedVariablesDo: aBlock.
	removed mentionedVariablesDo: aBlock
]

{ #category : 'comparing' }
LDMinus >> parts [

	^ {
		  pattern.
		  removed }
]

{ #category : 'accessing' }
LDMinus >> pattern [

	^ pattern
]

{ #category : 'accessing' }
LDMinus >> removed [

	^ removed
]

{ #category : 'initialization' }
LDMinus >> setPattern: aPattern removed: otherPattern [

	pattern := aPattern.
	removed := otherPattern
]

{ #category : 'rewriting' }
LDMinus >> simplifiedIn: aNamer [

	^ LDMinus on: (pattern simplifiedIn: aNamer) without: (removed simplifiedIn: aNamer)
]

{ #category : 'enumerating' }
LDMinus >> variablesDo: aBlock [

	pattern variablesDo: aBlock
]

{ #category : 'writing' }
LDMinus >> writeContentsOn: aSparqlWriter [

	aSparqlWriter writeBefore: pattern.
	aSparqlWriter nextPutAll: 'MINUS '.
	aSparqlWriter writeGroup: removed
]

{ #category : 'writing' }
LDMinus >> writeOn: aSparqlWriter [

	aSparqlWriter writeGroup: self
]
