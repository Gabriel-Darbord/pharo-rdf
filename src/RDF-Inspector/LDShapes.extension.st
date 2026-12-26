Extension { #name : 'LDShapes' }

{ #category : '*RDF-Inspector' }
LDShapes >> inspectionShapes: aBuilder [
	"The shapes with a target. Each row leads to the shape in its graph."

	<inspectorPresentationOrder: 0 title: 'Shapes'>
	| names |
	names := graph prefixes withCommon.
	^ LDInspectorRow tableOn: aBuilder titles: #( 'Shape' 'Rules' ) rows: (shapes collect: [ :each |
				   LDInspectorRow
					   texts: {
							   (names textOf: each node).
							   (', ' join: (each constraints collect: [ :rule | rule componentNode localName ])) }
					   target: (graph node: each node) ])
]
