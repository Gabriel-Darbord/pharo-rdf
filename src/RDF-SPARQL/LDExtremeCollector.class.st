"
I am MIN and MAX. I compare terms as ORDER BY does, so I can compare any two of them.
"
Class {
	#name : 'LDExtremeCollector',
	#superclass : 'LDCollector',
	#instVars : [
		'best',
		'isMinimum'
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
LDExtremeCollector >> collect: aTerm [

	(best isNil or: [ self prefers: aTerm ]) ifTrue: [ best := aTerm ]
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

	^ best
]

{ #category : 'initialization' }
LDExtremeCollector >> setAggregate: anAggregate [

	super setAggregate: anAggregate.
	isMinimum := anAggregate name = 'MIN'
]
