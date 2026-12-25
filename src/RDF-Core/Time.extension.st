Extension { #name : 'Time' }

{ #category : '*RDF-Core' }
Time >> asRdfTerm [

	^ LDLiteral lexical: (String streamContents: [ :stream | self print24: true showSeconds: true on: stream ]) datatype: LDXsd time
]
