"
I write solutions as comma-separated values. Each term is its text only: IRIs, numbers and texts look alike.
"
Class {
	#name : 'LDCsvResultWriter',
	#superclass : 'LDResultWriter',
	#category : 'RDF-SPARQL-Results',
	#package : 'RDF-SPARQL',
	#tag : 'Results'
}

{ #category : 'private' }
LDCsvResultWriter >> textOf: aTermOrNil [

	aTermOrNil ifNil: [ ^ '' ].
	aTermOrNil isBlankNode ifTrue: [ ^ '_:' , (self labelOf: aTermOrNil) ].
	^ aTermOrNil isIri
		  ifTrue: [ aTermOrNil value ]
		  ifFalse: [ aTermOrNil lexical ]
]

{ #category : 'private' }
LDCsvResultWriter >> writeRow: texts [

	texts do: [ :each | self writeText: each ] separatedBy: [ stream nextPut: $, ].
	stream
		cr;
		lf
]

{ #category : 'writing' }
LDCsvResultWriter >> writeSolutions: anLDSolutions [

	self writeRow: anLDSolutions variables.
	anLDSolutions rows do: [ :row | self writeRow: (row collect: [ :each | self textOf: each ]) ]
]

{ #category : 'private' }
LDCsvResultWriter >> writeText: aString [
	"Only what would end the value needs quotes."

	(aString includesAny: {
			 $,.
			 $".
			 Character cr.
			 Character lf }) ifFalse: [ ^ stream nextPutAll: aString ].
	stream
		nextPut: $";
		nextPutAll: (aString copyReplaceAll: '"' with: '""');
		nextPut: $"
]
