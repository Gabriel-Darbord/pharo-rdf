"
I am MIN and MAX. I compare terms as ORDER BY does, so I can compare any two of them.

ORDER BY puts a missing value before all others. So one row without a value, or with an error, leaves MIN without a result, and does not change MAX.
"
Class {
	#name : 'LDExtremeCollector',
	#superclass : 'LDCollector',
	#instVars : [
		'best',
		'isMinimum',
		'failed'
	],
	#category : 'RDF-SPARQL-Aggregates',
	#package : 'RDF-SPARQL',
	#tag : 'Aggregates'
}

{ #category : 'accessing' }
LDExtremeCollector class >> names [

	^ #( 'MIN' 'MAX' )
]

{ #category : 'collecting' }
LDExtremeCollector >> addError [

	failed := isMinimum
]

{ #category : 'collecting' }
LDExtremeCollector >> collect: aTerm [

	(best isNil or: [ self prefers: aTerm ]) ifTrue: [ best := aTerm ]
]

{ #category : 'initialization' }
LDExtremeCollector >> initialize [

	super initialize.
	failed := false
]

{ #category : 'collecting' }
LDExtremeCollector >> prefers: aTerm [

	| difference |
	difference := aTerm compareTo: best.
	^ isMinimum
		  ifTrue: [ difference < 0 ]
		  ifFalse: [ difference > 0 ]
]

{ #category : 'accessing' }
LDExtremeCollector >> result [

	^ failed ifFalse: [ best ]
]

{ #category : 'initialization' }
LDExtremeCollector >> setAggregate: anAggregate [

	super setAggregate: anAggregate.
	isMinimum := anAggregate name = 'MIN'
]
