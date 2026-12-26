"
I am GROUP_CONCAT. I put the texts of the values after each other, with the separator between them.
"
Class {
	#name : 'LDConcatenationCollector',
	#superclass : 'LDCollector',
	#instVars : [
		'stream',
		'separator'
	],
	#category : 'RDF-SPARQL-Aggregates',
	#package : 'RDF-SPARQL',
	#tag : 'Aggregates'
}

{ #category : 'accessing' }
LDConcatenationCollector class >> names [

	^ #( 'GROUP_CONCAT' )
]

{ #category : 'collecting' }
LDConcatenationCollector >> collect: aTerm [

	stream ifNil: [ stream := WriteStream on: String new ] ifNotNil: [ stream nextPutAll: separator ].
	aTerm isBlankNode ifFalse: [ stream nextPutAll: aTerm lexical ]
]

{ #category : 'accessing' }
LDConcatenationCollector >> result [

	^ (stream ifNil: [ '' ] ifNotNil: [ stream contents ]) asRdfTerm
]

{ #category : 'initialization' }
LDConcatenationCollector >> setAggregate: anAggregate [

	super setAggregate: anAggregate.
	separator := anAggregate separator
]
