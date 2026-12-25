"
I am SAMPLE. I answer the first value that comes.
"
Class {
	#name : 'LDSampleCollector',
	#superclass : 'LDCollector',
	#instVars : [
		'sample'
	],
	#category : 'RDF-SPARQL-Aggregates',
	#package : 'RDF-SPARQL',
	#tag : 'Aggregates'
}

{ #category : 'accessing' }
LDSampleCollector class >> names [

	^ #( 'SAMPLE' )
]

{ #category : 'collecting' }
LDSampleCollector >> collect: aTerm [

	sample ifNil: [ sample := aTerm ]
]

{ #category : 'accessing' }
LDSampleCollector >> result [

	^ sample
]
