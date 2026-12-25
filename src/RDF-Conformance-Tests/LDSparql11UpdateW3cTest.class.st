"
I run the tests of SPARQL 1.1 Update. After the update, the whole dataset is compared.

A graph for LOAD or USING is a file of the tests, so I give the update a block that reads it.
"
Class {
	#name : 'LDSparql11UpdateW3cTest',
	#superclass : 'LDSparqlW3cTest',
	#category : 'RDF-Conformance-Tests-SPARQL',
	#package : 'RDF-Conformance-Tests',
	#tag : 'SPARQL'
}

{ #category : 'accessing' }
LDSparql11UpdateW3cTest class >> manifestPath [

	^ 'rdf-tests/sparql/sparql11/manifest-sparql11-update.ttl'
]

{ #category : 'running' }
LDSparql11UpdateW3cTest >> actions [

	^ Dictionary newFromPairs:
		  #( 'PositiveUpdateSyntaxTest11' #accept: 'NegativeUpdateSyntaxTest11' #refuse: 'NegativeSyntaxTest11' #refuse: 'UpdateEvaluationTest'
		     #compareDataset: )
]

{ #category : 'running' }
LDSparql11UpdateW3cTest >> compareDataset: anEntry [
	"The update is also read back from its own text."

	| update |
	update := self queryAt: (self partOf: anEntry action of: anEntry named: 'request').
	self assert: (self read: update asSparql base: nil) equals: update.
	self
		assert: (update runOn: (self datasetAt: anEntry action of: anEntry) options: self options)
		isSameAs: (self datasetAt: anEntry result of: anEntry)
]

{ #category : 'private' }
LDSparql11UpdateW3cTest >> datasetAt: aNode of: anEntry [
	"The dataset before or after the update: a file, and files with the names of their graphs."

	| dataset graph |
	dataset := LDDataset new.
	graph := anEntry manifest graph.
	(graph objectsOf: aNode predicate: (self updateTerm: 'data')) do: [ :each | LDManifest readInto: dataset from: each value ].
	(graph objectsOf: aNode predicate: (self updateTerm: 'graphData')) do: [ :each |
			| file name |
			file := (graph objectsOf: each predicate: (self updateTerm: 'graph')) anyOne.
			name := (graph objectsOf: each predicate: (LDIri from: 'http://www.w3.org/2000/01/rdf-schema#label')) anyOne.
			dataset graphNamed: (LDIri from: name value) put: (LDManifest readGraph: file value) ].
	^ dataset
]

{ #category : 'private' }
LDSparql11UpdateW3cTest >> partOf: aNode of: anEntry named: aName [

	^ (anEntry manifest graph objectsOf: aNode predicate: (self updateTerm: aName)) anyOne
]

{ #category : 'private' }
LDSparql11UpdateW3cTest >> read: aString base: aStringOrNil [

	^ LDUpdate fromString: aString base: aStringOrNil
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testAddAdd01 [

	self runTestNamed: 'add/add01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testAddAdd02 [

	self runTestNamed: 'add/add02'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testAddAdd03 [

	self runTestNamed: 'add/add03'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testAddAdd04 [

	self runTestNamed: 'add/add04'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testAddAdd05 [

	self runTestNamed: 'add/add05'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testAddAdd06 [

	self runTestNamed: 'add/add06'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testAddAdd07 [

	self runTestNamed: 'add/add07'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testAddAdd08 [

	self runTestNamed: 'add/add08'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testBasicUpdateInsert05a [

	self runTestNamed: 'basic-update/insert-05a'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testBasicUpdateInsertDataSameBnode [

	self runTestNamed: 'basic-update/insert-data-same-bnode'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testBasicUpdateInsertDataSpo1 [

	self runTestNamed: 'basic-update/insert-data-spo1'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testBasicUpdateInsertDataSpoNamed1 [

	self runTestNamed: 'basic-update/insert-data-spo-named1'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testBasicUpdateInsertDataSpoNamed2 [

	self runTestNamed: 'basic-update/insert-data-spo-named2'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testBasicUpdateInsertDataSpoNamed3 [

	self runTestNamed: 'basic-update/insert-data-spo-named3'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testBasicUpdateInsertUsing01 [

	self runTestNamed: 'basic-update/insert-using-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testBasicUpdateInsertWhere01 [

	self runTestNamed: 'basic-update/insert-where-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testBasicUpdateInsertWhere02 [

	self runTestNamed: 'basic-update/insert-where-02'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testBasicUpdateInsertWhere03 [

	self runTestNamed: 'basic-update/insert-where-03'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testBasicUpdateInsertWhere04 [

	self runTestNamed: 'basic-update/insert-where-04'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testBasicUpdateInsertWhereSameBnode [

	self runTestNamed: 'basic-update/insert-where-same-bnode'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testBasicUpdateInsertWhereSameBnode2 [

	self runTestNamed: 'basic-update/insert-where-same-bnode2'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testClearDawgClearAll01 [

	self runTestNamed: 'clear/dawg-clear-all-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testClearDawgClearDefault01 [

	self runTestNamed: 'clear/dawg-clear-default-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testClearDawgClearGraph01 [

	self runTestNamed: 'clear/dawg-clear-graph-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testClearDawgClearNamed01 [

	self runTestNamed: 'clear/dawg-clear-named-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testCopyCopy01 [

	self runTestNamed: 'copy/copy01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testCopyCopy02 [

	self runTestNamed: 'copy/copy02'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testCopyCopy03 [

	self runTestNamed: 'copy/copy03'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testCopyCopy04 [

	self runTestNamed: 'copy/copy04'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testCopyCopy06 [

	self runTestNamed: 'copy/copy06'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testCopyCopy07 [

	self runTestNamed: 'copy/copy07'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDataDawgDeleteData01 [

	self runTestNamed: 'delete-data/dawg-delete-data-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDataDawgDeleteData02 [

	self runTestNamed: 'delete-data/dawg-delete-data-02'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDataDawgDeleteData03 [

	self runTestNamed: 'delete-data/dawg-delete-data-03'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDataDawgDeleteData04 [

	self runTestNamed: 'delete-data/dawg-delete-data-04'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDataDawgDeleteData05 [

	self runTestNamed: 'delete-data/dawg-delete-data-05'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDataDawgDeleteData06 [

	self runTestNamed: 'delete-data/dawg-delete-data-06'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDelete01 [

	self runTestNamed: 'delete/dawg-delete-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDelete02 [

	self runTestNamed: 'delete/dawg-delete-02'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDelete03 [

	self runTestNamed: 'delete/dawg-delete-03'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDelete04 [

	self runTestNamed: 'delete/dawg-delete-04'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDelete05 [

	self runTestNamed: 'delete/dawg-delete-05'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDelete06 [

	self runTestNamed: 'delete/dawg-delete-06'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDelete07 [

	self runTestNamed: 'delete/dawg-delete-07'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDeleteUsing01 [

	self runTestNamed: 'delete/dawg-delete-using-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDeleteUsing02a [

	self runTestNamed: 'delete/dawg-delete-using-02a'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDeleteUsing03 [

	self runTestNamed: 'delete/dawg-delete-using-03'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDeleteUsing04 [

	self runTestNamed: 'delete/dawg-delete-using-04'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDeleteUsing05 [

	self runTestNamed: 'delete/dawg-delete-using-05'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDeleteUsing06a [

	self runTestNamed: 'delete/dawg-delete-using-06a'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDeleteWith01 [

	self runTestNamed: 'delete/dawg-delete-with-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDeleteWith02 [

	self runTestNamed: 'delete/dawg-delete-with-02'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDeleteWith03 [

	self runTestNamed: 'delete/dawg-delete-with-03'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDeleteWith04 [

	self runTestNamed: 'delete/dawg-delete-with-04'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDeleteWith05 [

	self runTestNamed: 'delete/dawg-delete-with-05'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteDawgDeleteWith06 [

	self runTestNamed: 'delete/dawg-delete-with-06'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert01 [

	self runTestNamed: 'delete-insert/dawg-delete-insert-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert01b [

	self runTestNamed: 'delete-insert/dawg-delete-insert-01b'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert01c [

	self runTestNamed: 'delete-insert/dawg-delete-insert-01c'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert02 [

	self runTestNamed: 'delete-insert/dawg-delete-insert-02'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert03 [

	self runTestNamed: 'delete-insert/dawg-delete-insert-03'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert03b [

	self runTestNamed: 'delete-insert/dawg-delete-insert-03b'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert04 [

	self runTestNamed: 'delete-insert/dawg-delete-insert-04'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert04b [

	self runTestNamed: 'delete-insert/dawg-delete-insert-04b'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert05 [

	self runTestNamed: 'delete-insert/dawg-delete-insert-05'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert05b [

	self runTestNamed: 'delete-insert/dawg-delete-insert-05b'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert06 [

	self runTestNamed: 'delete-insert/dawg-delete-insert-06'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert06b [

	self runTestNamed: 'delete-insert/dawg-delete-insert-06b'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert07 [

	self runTestNamed: 'delete-insert/dawg-delete-insert-07'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert07b [

	self runTestNamed: 'delete-insert/dawg-delete-insert-07b'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert08 [

	self runTestNamed: 'delete-insert/dawg-delete-insert-08'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDawgDeleteInsert09 [

	self runTestNamed: 'delete-insert/dawg-delete-insert-09'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteInsertDeleteInsertHalloweenProblem [

	self runTestNamed: 'delete-insert/delete-insert-halloween-problem'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteWhereDawgDeleteWhere01 [

	self runTestNamed: 'delete-where/dawg-delete-where-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteWhereDawgDeleteWhere02 [

	self runTestNamed: 'delete-where/dawg-delete-where-02'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteWhereDawgDeleteWhere03 [

	self runTestNamed: 'delete-where/dawg-delete-where-03'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteWhereDawgDeleteWhere04 [

	self runTestNamed: 'delete-where/dawg-delete-where-04'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteWhereDawgDeleteWhere05 [

	self runTestNamed: 'delete-where/dawg-delete-where-05'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDeleteWhereDawgDeleteWhere06 [

	self runTestNamed: 'delete-where/dawg-delete-where-06'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDropDawgDropAll01 [

	self runTestNamed: 'drop/dawg-drop-all-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDropDawgDropDefault01 [

	self runTestNamed: 'drop/dawg-drop-default-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDropDawgDropGraph01 [

	self runTestNamed: 'drop/dawg-drop-graph-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testDropDawgDropNamed01 [

	self runTestNamed: 'drop/dawg-drop-named-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testMoveMove01 [

	self runTestNamed: 'move/move01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testMoveMove02 [

	self runTestNamed: 'move/move02'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testMoveMove03 [

	self runTestNamed: 'move/move03'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testMoveMove04 [

	self runTestNamed: 'move/move04'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testMoveMove06 [

	self runTestNamed: 'move/move06'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testMoveMove07 [

	self runTestNamed: 'move/move07'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test1 [

	self runTestNamed: 'syntax-update-1/test_1'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test10 [

	self runTestNamed: 'syntax-update-1/test_10'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test11 [

	self runTestNamed: 'syntax-update-1/test_11'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test12 [

	self runTestNamed: 'syntax-update-1/test_12'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test13 [

	self runTestNamed: 'syntax-update-1/test_13'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test14 [

	self runTestNamed: 'syntax-update-1/test_14'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test15 [

	self runTestNamed: 'syntax-update-1/test_15'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test16 [

	self runTestNamed: 'syntax-update-1/test_16'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test17 [

	self runTestNamed: 'syntax-update-1/test_17'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test18 [

	self runTestNamed: 'syntax-update-1/test_18'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test19 [

	self runTestNamed: 'syntax-update-1/test_19'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test2 [

	self runTestNamed: 'syntax-update-1/test_2'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test20 [

	self runTestNamed: 'syntax-update-1/test_20'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test21 [

	self runTestNamed: 'syntax-update-1/test_21'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test22 [

	self runTestNamed: 'syntax-update-1/test_22'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test23 [

	self runTestNamed: 'syntax-update-1/test_23'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test24 [

	self runTestNamed: 'syntax-update-1/test_24'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test25 [

	self runTestNamed: 'syntax-update-1/test_25'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test26 [

	self runTestNamed: 'syntax-update-1/test_26'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test27 [

	self runTestNamed: 'syntax-update-1/test_27'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test28 [

	self runTestNamed: 'syntax-update-1/test_28'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test29 [

	self runTestNamed: 'syntax-update-1/test_29'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test3 [

	self runTestNamed: 'syntax-update-1/test_3'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test30 [

	self runTestNamed: 'syntax-update-1/test_30'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test31 [

	self runTestNamed: 'syntax-update-1/test_31'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test32 [

	self runTestNamed: 'syntax-update-1/test_32'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test33 [

	self runTestNamed: 'syntax-update-1/test_33'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test34 [

	self runTestNamed: 'syntax-update-1/test_34'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test35 [

	self runTestNamed: 'syntax-update-1/test_35'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test36 [

	self runTestNamed: 'syntax-update-1/test_36'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test37 [

	self runTestNamed: 'syntax-update-1/test_37'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test38 [

	self runTestNamed: 'syntax-update-1/test_38'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test39 [

	self runTestNamed: 'syntax-update-1/test_39'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test4 [

	self runTestNamed: 'syntax-update-1/test_4'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test40 [

	self runTestNamed: 'syntax-update-1/test_40'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test41 [

	self runTestNamed: 'syntax-update-1/test_41'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test42 [

	self runTestNamed: 'syntax-update-1/test_42'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test43 [

	self runTestNamed: 'syntax-update-1/test_43'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test44 [

	self runTestNamed: 'syntax-update-1/test_44'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test45 [

	self runTestNamed: 'syntax-update-1/test_45'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test46 [

	self runTestNamed: 'syntax-update-1/test_46'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test47 [

	self runTestNamed: 'syntax-update-1/test_47'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test48 [

	self runTestNamed: 'syntax-update-1/test_48'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test49 [

	self runTestNamed: 'syntax-update-1/test_49'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test5 [

	self runTestNamed: 'syntax-update-1/test_5'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test50 [

	self runTestNamed: 'syntax-update-1/test_50'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test51 [

	self runTestNamed: 'syntax-update-1/test_51'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test52 [

	self runTestNamed: 'syntax-update-1/test_52'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test53 [

	self runTestNamed: 'syntax-update-1/test_53'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test54 [

	self runTestNamed: 'syntax-update-1/test_54'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test6 [

	self runTestNamed: 'syntax-update-1/test_6'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test7 [

	self runTestNamed: 'syntax-update-1/test_7'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test8 [

	self runTestNamed: 'syntax-update-1/test_8'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate1Test9 [

	self runTestNamed: 'syntax-update-1/test_9'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testSyntaxUpdate2SyntaxUpdateOther01 [

	self runTestNamed: 'syntax-update-2/syntax-update-other-01'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testUpdateSilentAddSilent [

	self runTestNamed: 'update-silent/add-silent'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testUpdateSilentAddToDefaultSilent [

	self runTestNamed: 'update-silent/add-to-default-silent'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testUpdateSilentClearDefaultSilent [

	self runTestNamed: 'update-silent/clear-default-silent'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testUpdateSilentClearSilent [

	self runTestNamed: 'update-silent/clear-silent'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testUpdateSilentCopySilent [

	self runTestNamed: 'update-silent/copy-silent'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testUpdateSilentCopyToDefaultSilent [

	self runTestNamed: 'update-silent/copy-to-default-silent'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testUpdateSilentCreateSilent [

	self runTestNamed: 'update-silent/create-silent'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testUpdateSilentDropDefaultSilent [

	self runTestNamed: 'update-silent/drop-default-silent'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testUpdateSilentDropSilent [

	self runTestNamed: 'update-silent/drop-silent'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testUpdateSilentLoadIntoSilent [

	self runTestNamed: 'update-silent/load-into-silent'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testUpdateSilentLoadSilent [

	self runTestNamed: 'update-silent/load-silent'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testUpdateSilentMoveSilent [

	self runTestNamed: 'update-silent/move-silent'
]

{ #category : 'generated tests' }
LDSparql11UpdateW3cTest >> testUpdateSilentMoveToDefaultSilent [

	self runTestNamed: 'update-silent/move-to-default-silent'
]

{ #category : 'private' }
LDSparql11UpdateW3cTest >> updateTerm: aName [

	^ LDIri from: 'http://www.w3.org/2009/sparql/tests/test-update#' , aName
]
