"
I am DELETE and INSERT with a pattern. My query finds the solutions. Then I take out the facts of all solutions, and only then I add the new ones, so that the pattern sees no change.

	| age |
	age := 'http://example.org/age' asIri.
	((LDPattern facts: { { #x. age. #age } })
		delete: { { #x. age. #age } })
		insert: { { #x. age. 32 } }

INSERT DATA and DELETE DATA are my case with an empty pattern, which has one solution.

	LDModify insert: { { 'http://example.org/ana' asIri. 'http://example.org/age' asIri. 31 } }

My graph is the name after WITH, or nil. My insertions and deletions are patterns of facts.
"
Class {
	#name : 'LDModify',
	#superclass : 'LDUpdateOperation',
	#instVars : [
		'graph',
		'deletions',
		'insertions',
		'query'
	],
	#category : 'RDF-SPARQL-Updates',
	#package : 'RDF-SPARQL',
	#tag : 'Updates'
}

{ #category : 'instance creation' }
LDModify class >> delete: aCollection [
	"An operation that takes out these facts."

	^ self new delete: aCollection
]

{ #category : 'instance creation' }
LDModify class >> insert: aCollection [
	"An operation that adds these facts. They are written as in LDPattern class>>#facts:."

	^ self new insert: aCollection
]

{ #category : 'instance creation' }
LDModify class >> on: aPattern [
	"An operation for each solution of the pattern."

	^ self new setPattern: aPattern
]

{ #category : 'building' }
LDModify >> delete: aCollection [
	"Take out these facts for each solution, too."

	deletions := deletions , (LDPattern facts: aCollection) patternsToJoin
]

{ #category : 'building' }
LDModify >> delete: aCollection inGraph: anIriOrVariable [

	deletions := deletions copyWith: ((LDPattern facts: aCollection) inGraph: anIriOrVariable)
]

{ #category : 'accessing' }
LDModify >> deletions [
	"The patterns of the facts to take out."

	^ deletions
]

{ #category : 'accessing' }
LDModify >> graph [

	^ graph
]

{ #category : 'initialization' }
LDModify >> initialize [

	super initialize.
	deletions := #(  ).
	insertions := #(  ).
	query := LDSelect on: LDJoin none
]

{ #category : 'building' }
LDModify >> insert: aCollection [
	"Add these facts for each solution, too."

	insertions := insertions , (LDPattern facts: aCollection) patternsToJoin
]

{ #category : 'building' }
LDModify >> insert: aCollection inGraph: anIriOrVariable [

	insertions := insertions copyWith: ((LDPattern facts: aCollection) inGraph: anIriOrVariable)
]

{ #category : 'accessing' }
LDModify >> insertions [
	"The patterns of the facts to add. A blank node in them is a new node for each solution."

	^ insertions
]

{ #category : 'testing' }
LDModify >> isOnlyData [
	"Whether the short text with DATA can say me. A label of a blank node can stand in one INSERT DATA only, so I use the long text for them."

	| maker |
	graph ifNotNil: [ ^ false ].
	deletions isEmpty = insertions isEmpty ifTrue: [ ^ false ].
	query = (LDSelect on: LDJoin none) ifFalse: [ ^ false ].
	maker := LDFactMaker on: deletions , insertions.
	^ maker variables isEmpty and: [ maker makesNodes not ]
]

{ #category : 'comparing' }
LDModify >> parts [

	^ {
		  graph.
		  deletions.
		  insertions.
		  query }
]

{ #category : 'accessing' }
LDModify >> pattern [

	^ query pattern
]

{ #category : 'accessing' }
LDModify >> query [
	"It has the pattern, and the names after USING."

	^ query
]

{ #category : 'running' }
LDModify >> runIn: anUpdateRun [

	| deleter inserter removed added |
	deleter := LDFactMaker on: deletions.
	inserter := LDFactMaker on: insertions.
	removed := OrderedCollection new.
	added := OrderedCollection new.
	self
		solutionsOf: {
				deleter.
				inserter }
		in: anUpdateRun
		do: [ :deleterRow :inserterRow |
				deleter valuesOf: deleterRow factsDo: [ :subject :predicate :object :name |
						removed add: {
								subject.
								predicate.
								object.
								(name ifNil: [ graph ]) } ].
				inserter valuesOf: inserterRow factsDo: [ :subject :predicate :object :name |
						added add: {
								subject.
								predicate.
								object.
								(name ifNil: [ graph ]) } ] ].
	removed do: [ :each |
			anUpdateRun
				removeSubject: each first
				predicate: each second
				object: each third
				graph: each fourth ].
	added do: [ :each |
			anUpdateRun
				addSubject: each first
				predicate: each second
				object: each third
				graph: each fourth ]
]

{ #category : 'initialization' }
LDModify >> setDeletions: aCollection [

	deletions := aCollection
]

{ #category : 'initialization' }
LDModify >> setInsertions: aCollection [

	insertions := aCollection
]

{ #category : 'initialization' }
LDModify >> setPattern: aPattern [

	query setPattern: aPattern
]

{ #category : 'running' }
LDModify >> solutionsOf: makers in: anUpdateRun do: aBlock [
	"Give the values of the variables of both makers, for each solution."

	| execution variables size |
	execution := anUpdateRun executionWith: (anUpdateRun graphOrEmpty: graph).
	execution selectGraphsOf: query.
	size := makers first variables size.
	variables := makers first variables , makers second variables.
	(query planFor: variables in: execution) solutionsDo: [ :row | aBlock value: (row first: size) value: (row allButFirst: size) ]
]

{ #category : 'building' }
LDModify >> using: anIri [
	"Look for the pattern in this graph, together with the others that I am given."

	query from: anIri
]

{ #category : 'building' }
LDModify >> usingNamed: anIri [

	query fromNamed: anIri
]

{ #category : 'building' }
LDModify >> with: anIri [
	"Work in this graph, wherever no other graph is named."

	graph := anIri asIri
]

{ #category : 'writing' }
LDModify >> writeFacts: aCollection after: aString on: aSparqlWriter [

	aCollection ifEmpty: [ ^ self ].
	aSparqlWriter
		nextPutAll: aString;
		writeGroup: (LDJoin of: aCollection)
]

{ #category : 'writing' }
LDModify >> writeGraphsOn: aSparqlWriter [

	query defaultGraphs do: [ :each |
			aSparqlWriter
				newLine;
				nextPutAll: 'USING ';
				writeNode: each ].
	query namedGraphs do: [ :each |
			aSparqlWriter
				newLine;
				nextPutAll: 'USING NAMED ';
				writeNode: each ]
]

{ #category : 'writing' }
LDModify >> writeOn: aSparqlWriter [

	self isOnlyData ifTrue: [
			self writeFacts: insertions after: 'INSERT DATA ' on: aSparqlWriter.
			^ self writeFacts: deletions after: 'DELETE DATA ' on: aSparqlWriter ].
	graph ifNotNil: [
			aSparqlWriter
				nextPutAll: 'WITH ';
				writeNode: graph;
				newLine ].
	self writeFacts: deletions after: 'DELETE ' on: aSparqlWriter.
	(deletions isNotEmpty and: [ insertions isNotEmpty ]) ifTrue: [ aSparqlWriter newLine ].
	(deletions isEmpty and: [ insertions isEmpty ]) ifTrue: [ aSparqlWriter nextPutAll: 'INSERT { }' ].
	self writeFacts: insertions after: 'INSERT ' on: aSparqlWriter.
	self writeGraphsOn: aSparqlWriter.
	aSparqlWriter
		newLine;
		nextPutAll: 'WHERE ';
		writeGroup: query pattern
]
