"
I write ""SPARQL 1.1 Query Results JSON Format"".
"
Class {
	#name : 'LDJsonResultWriter',
	#superclass : 'LDResultWriter',
	#category : 'RDF-SPARQL-Results',
	#package : 'RDF-SPARQL',
	#tag : 'Results'
}

{ #category : 'private' }
LDJsonResultWriter >> fieldsOf: aSolution [

	| fields |
	fields := OrderedDictionary new.
	aSolution keysAndValuesDo: [ :name :term | fields at: name put: (self fieldsOfTerm: term) ].
	^ fields
]

{ #category : 'private' }
LDJsonResultWriter >> fieldsOfTerm: aTerm [

	| fields |
	fields := OrderedDictionary new.
	aTerm isIri ifTrue: [
			^ fields
				  at: 'type' put: 'uri';
				  at: 'value' put: aTerm value;
				  yourself ].
	aTerm isBlankNode ifTrue: [
			^ fields
				  at: 'type' put: 'bnode';
				  at: 'value' put: (self labelOf: aTerm);
				  yourself ].
	fields
		at: 'type' put: 'literal';
		at: 'value' put: aTerm lexical.
	aTerm language ifNotNil: [ :language |
			^ fields
				  at: 'xml:lang' put: language;
				  yourself ].
	aTerm isString ifFalse: [ fields at: 'datatype' put: aTerm datatype value ].
	^ fields
]

{ #category : 'writing' }
LDJsonResultWriter >> writeBoolean: aBoolean [

	stream
		nextPutAll: '{"head":{},"boolean":';
		print: aBoolean;
		nextPut: $}
]

{ #category : 'writing' }
LDJsonResultWriter >> writeSolutions: anLDSolutions [

	stream nextPutAll: '{"head":{"vars":'.
	STONJSON put: anLDSolutions variables onStream: stream.
	stream nextPutAll: '},"results":{"bindings":['.
	anLDSolutions
		do: [ :each |
				stream lf.
				STONJSON put: (self fieldsOf: each) onStream: stream ]
		separatedBy: [ stream nextPut: $, ].
	stream nextPutAll: ']}}'
]
