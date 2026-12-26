"
I am AVG. The average of nothing is 0, as the standard says.
"
Class {
	#name : 'LDAverageCollector',
	#superclass : 'LDSumCollector',
	#instVars : [
		'count'
	],
	#category : 'RDF-SPARQL-Aggregates',
	#package : 'RDF-SPARQL',
	#tag : 'Aggregates'
}

{ #category : 'accessing' }
LDAverageCollector class >> names [

	^ #( 'AVG' )
]

{ #category : 'collecting' }
LDAverageCollector >> collect: aTerm [

	super collect: aTerm.
	count := count + 1
]

{ #category : 'initialization' }
LDAverageCollector >> initialize [

	super initialize.
	count := 0
]

{ #category : 'accessing' }
LDAverageCollector >> result [

	^ count = 0
		  ifTrue: [ total ]
		  ifFalse: [ total ifNotNil: [ total dividedBy: count asRdfTerm ] ]
]
