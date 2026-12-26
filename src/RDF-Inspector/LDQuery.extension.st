Extension { #name : 'LDQuery' }

{ #category : '*RDF-Inspector' }
LDQuery >> inspectionText: aBuilder [

	<inspectorPresentationOrder: 0 title: 'SPARQL'>
	^ aBuilder newText
		  text: self asSparql;
		  beNotEditable;
		  yourself
]
