"
I write ""SPARQL Query Results XML Format"".
"
Class {
	#name : 'LDXmlResultWriter',
	#superclass : 'LDXmlWriter',
	#category : 'RDF-SPARQL-Results',
	#package : 'RDF-SPARQL',
	#tag : 'Results'
}

{ #category : 'writing' }
LDXmlResultWriter >> write: anAnswer [

	stream
		nextPutAll: '<?xml version="1.0"?>';
		lf;
		nextPutAll: '<sparql xmlns="http://www.w3.org/2005/sparql-results#">';
		lf.
	anAnswer writeAsAnswerOn: self.
	stream
		nextPutAll: '</sparql>';
		lf
]

{ #category : 'writing' }
LDXmlResultWriter >> writeBoolean: aBoolean [

	stream
		nextPutAll: '<head></head>';
		lf;
		nextPutAll: '<boolean>';
		print: aBoolean;
		nextPutAll: '</boolean>';
		lf
]

{ #category : 'private' }
LDXmlResultWriter >> writeElement: aName attribute: anAttributeOrNil value: aString text: aText [

	stream
		nextPut: $<;
		nextPutAll: aName.
	anAttributeOrNil ifNotNil: [ self writeAttribute: anAttributeOrNil value: aString ].
	stream nextPut: $>.
	self write: aText escaping: '&<>'.
	stream
		nextPutAll: '</';
		nextPutAll: aName;
		nextPut: $>
]

{ #category : 'private' }
LDXmlResultWriter >> writeSolution: aSolution [

	stream nextPutAll: '<result>'.
	aSolution keysAndValuesDo: [ :name :term |
			stream nextPutAll: '<binding'.
			self writeAttribute: 'name' value: name.
			stream nextPut: $>.
			self writeTerm: term.
			stream nextPutAll: '</binding>' ].
	stream
		nextPutAll: '</result>';
		lf
]

{ #category : 'writing' }
LDXmlResultWriter >> writeSolutions: anLDSolutions [

	stream nextPutAll: '<head>'.
	anLDSolutions variables do: [ :each |
			stream nextPutAll: '<variable'.
			self writeAttribute: 'name' value: each.
			stream nextPutAll: '/>' ].
	stream
		nextPutAll: '</head>';
		lf;
		nextPutAll: '<results>';
		lf.
	anLDSolutions do: [ :each | self writeSolution: each ].
	stream
		nextPutAll: '</results>';
		lf
]

{ #category : 'private' }
LDXmlResultWriter >> writeTerm: aTerm [

	aTerm isIri ifTrue: [
			^ self
				  writeElement: 'uri'
				  attribute: nil
				  value: nil
				  text: aTerm value ].
	aTerm isBlankNode ifTrue: [
			^ self
				  writeElement: 'bnode'
				  attribute: nil
				  value: nil
				  text: (self labelOf: aTerm) ].
	aTerm language ifNotNil: [ :language |
			^ self
				  writeElement: 'literal'
				  attribute: 'xml:lang'
				  value: language
				  text: aTerm lexical ].
	aTerm isString ifTrue: [
			^ self
				  writeElement: 'literal'
				  attribute: nil
				  value: nil
				  text: aTerm lexical ].
	self
		writeElement: 'literal'
		attribute: 'datatype'
		value: aTerm datatype value
		text: aTerm lexical
]
