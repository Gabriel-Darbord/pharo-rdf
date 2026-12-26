"
I am COUNT. I count the values. Errors do not count.
"
Class {
	#name : 'LDCountCollector',
	#superclass : 'LDCollector',
	#instVars : [
		'count'
	],
	#category : 'RDF-SPARQL-Aggregates',
	#package : 'RDF-SPARQL',
	#tag : 'Aggregates'
}

{ #category : 'accessing' }
LDCountCollector class >> names [

	^ #( 'COUNT' )
]

{ #category : 'collecting' }
LDCountCollector >> collect: aTerm [

	count := count + 1
]

{ #category : 'initialization' }
LDCountCollector >> initialize [

	super initialize.
	count := 0
]

{ #category : 'accessing' }
LDCountCollector >> result [

	^ count asRdfTerm
]
