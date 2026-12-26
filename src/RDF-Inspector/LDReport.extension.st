Extension { #name : 'LDReport' }

{ #category : '*RDF-Inspector' }
LDReport >> inspectionFaults: aBuilder [

	<inspectorPresentationOrder: 0 title: 'Faults'>
	^ LDInspectorRow
		  tableOn: aBuilder
		  titles: #( 'Node' 'Path' 'Value' 'Message' 'Severity' 'Shape' )
		  rows: (faults collect: [ :each | LDInspectorRow texts: each inspectionTexts target: each ])
]
