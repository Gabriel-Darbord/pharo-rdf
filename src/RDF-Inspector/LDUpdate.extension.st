Extension { #name : 'LDUpdate' }

{ #category : '*RDF-Inspector' }
LDUpdate >> inspectionText: aBuilder [

	<inspectorPresentationOrder: 0 title: 'SPARQL'>
	^ aBuilder newText
		  text: self asSparql;
		  beNotEditable;
		  yourself
]
