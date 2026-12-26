Extension { #name : 'DateAndTime' }

{ #category : '*RDF-Core' }
DateAndTime >> asRdfTerm [

	^ (LDDatatype at: LDXsd dateTime) literalFor: (LDMoment fromDateAndTime: self)
]
