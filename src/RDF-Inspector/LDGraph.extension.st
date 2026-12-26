Extension { #name : 'LDGraph' }

{ #category : '*RDF-Inspector' }
LDGraph >> inspectionFacts: aBuilder [
	"Each row leads to the subject of its fact."

	<inspectorPresentationOrder: 0 title: 'Facts'>
	| names |
	names := self prefixes withCommon.
	^ LDInspectorRow
		  tableOn: aBuilder
		  titles: #( 'Subject' 'Predicate' 'Object' )
		  rows:
		  (self sortedFacts collect: [ :each | LDInspectorRow texts: [ each textsWith: names ] target: (self node: each subject) ])
]

{ #category : '*RDF-Inspector' }
LDGraph >> inspectionNodes: aBuilder [
	"The subjects, with the number of facts that begin and end there."

	<inspectorPresentationOrder: 1 title: 'Nodes'>
	| names |
	names := self prefixes withCommon.
	^ LDInspectorRow
		  tableOn: aBuilder
		  titles: #( 'Node' 'Type' 'Facts from it' 'Facts to it' )
		  rows: (self sortedSubjects collect: [ :each |
					   LDInspectorRow
						   texts: [
								   {
									   (names textOf: each).
									   (', ' join: ((self objectsOf: each predicate: LDRdf type) collect: [ :type | names textOf: type ])).
									   (self countSubject: each predicate: nil object: nil) asString.
									   (self countSubject: nil predicate: nil object: each) asString } ]
						   target: (self node: each) ])
]

{ #category : '*RDF-Inspector' }
LDGraph >> sortedFacts [
	"The facts about one subject stand together."

	^ Array streamContents: [ :stream |
		  self sortedSubjects do: [ :each | stream nextPutAll: (self triplesWithSubject: each predicate: nil object: nil) ] ]
]

{ #category : '*RDF-Inspector' }
LDGraph >> sortedSubjects [

	| found |
	found := OrderedCollection new: self subjectCount.
	self subjectsDo: [ :each | found add: each ].
	^ found asArray sort: [ :a :b | a <= b ]
]
