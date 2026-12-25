"
I am SUM. The sum of nothing is 0. One value that is no number, or one error, and there is no sum.
"
Class {
	#name : 'LDSumCollector',
	#superclass : 'LDCollector',
	#instVars : [
		'total'
	],
	#category : 'RDF-SPARQL-Aggregates',
	#package : 'RDF-SPARQL',
	#tag : 'Aggregates'
}

{ #category : 'accessing' }
LDSumCollector class >> names [

	^ #( 'SUM' )
]

{ #category : 'collecting' }
LDSumCollector >> addError [

	total := nil
]

{ #category : 'collecting' }
LDSumCollector >> collect: aTerm [
	"What is no number answers nil to #plus:."

	total ifNotNil: [ total := total plus: aTerm ]
]

{ #category : 'initialization' }
LDSumCollector >> initialize [

	super initialize.
	total := 0 asRdfTerm
]

{ #category : 'accessing' }
LDSumCollector >> result [

	^ total
]
