Extension { #name : 'LDSolution' }

{ #category : '*RDF-Inspector' }
LDSolution >> inspectionValues: aBuilder [

	<inspectorPresentationOrder: 0 title: 'Values'>
	^ LDInspectorRow tableOn: aBuilder titles: #( 'Variable' 'Value' ) rows: (Array streamContents: [ :stream |
				   self keysAndValuesDo: [ :name :term |
						   stream nextPut: (LDInspectorRow
								    texts: {
										    ('?' , name).
										    term asNTriples }
								    target: term) ] ])
]
