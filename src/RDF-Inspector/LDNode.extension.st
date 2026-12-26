Extension { #name : 'LDNode' }

{ #category : '*RDF-Inspector' }
LDNode >> inspectionIncoming: aBuilder [
	"Each row leads to the node at the other end."

	<inspectorPresentationOrder: 1 title: 'Facts to it'>
	| names |
	names := graph prefixes withCommon.
	^ LDInspectorRow
		  tableOn: aBuilder
		  titles: #( 'Subject' 'Predicate' )
		  rows:
		  (self incoming collect: [ :each |
			   LDInspectorRow texts: [ (each textsWith: names) allButLast ] target: (graph node: each subject) ])
]

{ #category : '*RDF-Inspector' }
LDNode >> inspectionOutgoing: aBuilder [
	"Each row leads to the node at the other end."

	<inspectorPresentationOrder: 0 title: 'Facts from it'>
	| names |
	names := graph prefixes withCommon.
	^ LDInspectorRow
		  tableOn: aBuilder
		  titles: #( 'Predicate' 'Object' )
		  rows:
		  (self outgoing collect: [ :each |
			   LDInspectorRow texts: [ (each textsWith: names) allButFirst ] target: (graph node: each object) ])
]
