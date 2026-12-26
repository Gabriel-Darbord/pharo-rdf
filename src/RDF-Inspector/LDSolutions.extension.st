Extension { #name : 'LDSolutions' }

{ #category : '*RDF-Inspector' }
LDSolutions >> inspectionSolutions: aBuilder [
	"A column for each variable. The order is lower than that of the pane that each collection has."

	<inspectorPresentationOrder: -10 title: 'Solutions'>
	| prefixes |
	prefixes := LDPrefixes new
		            addCommon;
		            yourself.
	^ LDInspectorRow
		  tableOn: aBuilder
		  titles: (variables collect: [ :each | '?' , each ])
		  rows:
		  (self asArray collect: [ :each | LDInspectorRow texts: (each values collect: [ :term | prefixes textOf: term ]) target: each ])
]
