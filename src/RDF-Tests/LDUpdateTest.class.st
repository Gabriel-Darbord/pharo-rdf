"
I test updates: what each operation changes, and that a failed update changes nothing.
"
Class {
	#name : 'LDUpdateTest',
	#superclass : 'TestCase',
	#instVars : [
		'dataset'
	],
	#category : 'RDF-Tests-SPARQL',
	#package : 'RDF-Tests',
	#tag : 'SPARQL'
}

{ #category : 'asserting' }
LDUpdateTest >> assertFacts: aString [
	"The whole dataset, as TriG."

	| expected |
	expected := LDDataset fromTriG: 'PREFIX : <http://example.org/> ' , aString.
	self assert: (dataset isIsomorphicTo: expected) description: [ dataset asTriG ]
]

{ #category : 'asserting' }
LDUpdateTest >> assertRefused: aString column: aNumber [

	self
		should: [ LDUpdate fromString: aString ]
		raise: LDSyntaxError
		withExceptionDo: [ :error | self assert: error column equals: aNumber ]
]

{ #category : 'private' }
LDUpdateTest >> iri: aName [

	^ ('http://example.org/' , aName) asIri
]

{ #category : 'private' }
LDUpdateTest >> rounds [

	^ 1000
]

{ #category : 'private' }
LDUpdateTest >> runDamaged: aString before: aDataset [

	| update |
	update := [ LDUpdate fromString: aString ]
		          on: LDSyntaxError
		          do: [ :error | ^ self assert: (error line > 0 and: [ error column > 0 ]) ].
	[ ^ update runOn: dataset ]
		on: LDError
		do: [ :error | self deny: error messageText isEmpty ].
	self assert: (dataset isIsomorphicTo: aDataset)
]

{ #category : 'running' }
LDUpdateTest >> setUp [

	super setUp.
	dataset := LDDataset fromTriG: 'PREFIX : <http://example.org/>
:ada :age 36 ; :knows :bo . :bo :age 17 .
:g { :ada :age 40 . }
:h { :cy :age 5 . }'
]

{ #category : 'tests - failures' }
LDUpdateTest >> testAllOrNothing [
	"The last operation fails, so all others are taken back."

	| graph before |
	graph := dataset graphNamed: (self iri: 'g').
	before := dataset copy.
	self
		should: [
				self update: 'INSERT DATA { :x :y :z . GRAPH :new { :x :y :z } } ; DELETE WHERE { ?s :age ?a } ; COPY :h TO :g ;
			MOVE :h TO DEFAULT ; CREATE GRAPH :other ; DROP GRAPH :g ; CLEAR ALL ; DROP GRAPH :none' ]
		raise: LDError.
	self assert: (dataset isIsomorphicTo: before).
	self assertCollection: dataset graphNames hasSameElements: before graphNames.
	self assert: (dataset graphNamed: (self iri: 'g')) identicalTo: graph
]

{ #category : 'tests - graphs' }
LDUpdateTest >> testClear [

	self update: 'CLEAR GRAPH :g'.
	self assertFacts: ':ada :age 36 ; :knows :bo . :bo :age 17 . :h { :cy :age 5 }'.
	self update: 'CLEAR NAMED'.
	self assertFacts: ':ada :age 36 ; :knows :bo . :bo :age 17 .'.
	self assert: dataset graphNames size equals: 2.
	self update: 'CLEAR ALL'.
	self assertEmpty: dataset
]

{ #category : 'tests - graphs' }
LDUpdateTest >> testCopyMoveAndAdd [

	self update: 'COPY :h TO :g'.
	self assertFacts: ':ada :age 36 ; :knows :bo . :bo :age 17 . :g { :cy :age 5 } :h { :cy :age 5 }'.
	self update: 'MOVE DEFAULT TO GRAPH :h ; ADD :g TO DEFAULT ; COPY :g TO :g ; MOVE :g TO :g'.
	self assertFacts: ':cy :age 5 . :g { :cy :age 5 } :h { :ada :age 36 ; :knows :bo . :bo :age 17 }'
]

{ #category : 'tests - graphs' }
LDUpdateTest >> testCreate [

	self update: 'CREATE GRAPH :new'.
	self assert: (dataset graphNames includes: (self iri: 'new')).
	self should: [ self update: 'CREATE GRAPH :new' ] raise: LDError.
	self update: 'CREATE SILENT GRAPH :new'
]

{ #category : 'tests - damage' }
LDUpdateTest >> testDamagedUpdates [
	"A damaged update runs, or it is refused with a place, or it is an LDError. After an error the facts are as before."

	| random damager before |
	random := Random seed: 21.
	damager := LDDamager seed: 22.
	before := dataset copy.
	self rounds timesRepeat: [
			dataset := before copy.
			self runDamaged: (damager damage: (self updatesToDamage atRandom: random)) before: before ]
]

{ #category : 'tests - data' }
LDUpdateTest >> testDeleteData [

	self update: 'DELETE DATA { :ada :age 36 , 37 . GRAPH :g { :ada :age 40 } GRAPH :none { :a :b :c } }'.
	self assertFacts: ':ada :knows :bo . :bo :age 17 . :h { :cy :age 5 }'.
	self assert: (dataset graphNames includes: (self iri: 'g')).
	self deny: (dataset graphNames includes: (self iri: 'none'))
]

{ #category : 'tests - patterns' }
LDUpdateTest >> testDeleteWhere [

	self update: 'DELETE WHERE { ?s :age ?a . GRAPH ?g { ?s :age ?b } }'.
	self assertFacts: ':ada :knows :bo . :bo :age 17 . :h { :cy :age 5 }'
]

{ #category : 'tests - graphs' }
LDUpdateTest >> testDrop [

	self update: 'DROP DEFAULT ; DROP GRAPH :g'.
	self assertFacts: ':h { :cy :age 5 }'.
	self assert: dataset graphNames asArray equals: { (self iri: 'h') }
]

{ #category : 'tests - text' }
LDUpdateTest >> testEmptyUpdate [

	#( '' '  # nothing' 'PREFIX : <http://example.org/>' ) do: [ :each | self assertEmpty: (LDUpdate fromString: each) operations ].
	self assert: (LDUpdate fromString: 'CLEAR ALL ;') operations size equals: 1
]

{ #category : 'tests - patterns' }
LDUpdateTest >> testInsertAfterDelete [
	"A fact that is both taken out and added is there at the end."

	self update: 'DELETE { ?s :age ?a } INSERT { ?s :age ?a } WHERE { ?s :age ?a }'.
	self assertFacts: ':ada :age 36 ; :knows :bo . :bo :age 17 . :g { :ada :age 40 } :h { :cy :age 5 }'
]

{ #category : 'tests - data' }
LDUpdateTest >> testInsertData [

	self update: 'INSERT DATA { :cy :knows _:x . GRAPH :g { _:x :age 1 } GRAPH :new { :a :b "c"@en } }'.
	self assertFacts:
		':ada :age 36 ; :knows :bo . :bo :age 17 . :cy :knows _:x . :g { :ada :age 40 . _:x :age 1 } :h { :cy :age 5 } :new { :a :b "c"@en }'
]

{ #category : 'tests - loading' }
LDUpdateTest >> testLoadIsRefused [
	"No connection is opened: the program must give a block."

	self should: [ self update: 'LOAD <http://example.org/f.ttl>' ] raise: LDError.
	self update: 'LOAD SILENT <http://example.org/f.ttl>'.
	self assertFacts: ':ada :age 36 ; :knows :bo . :bo :age 17 . :g { :ada :age 40 } :h { :cy :age 5 }'
]

{ #category : 'tests - loading' }
LDUpdateTest >> testLoadWithABlock [

	| options asked |
	asked := OrderedCollection new.
	options := LDQueryOptions new.
	options fetchGraphsWith: [ :iri |
			asked add: iri value.
			LDGraph fromTurtle: '<http://example.org/x> <http://example.org/age> 1 .' ].
	dataset := LDDataset new.
	(LDUpdate fromString: 'LOAD <http://example.org/f.ttl> INTO GRAPH <http://example.org/g>') runOn: dataset options: options.
	self assertFacts: ':g { :x :age 1 }'.
	self assert: asked asArray equals: #( 'http://example.org/f.ttl' )
]

{ #category : 'tests - patterns' }
LDUpdateTest >> testNewNodesForEachSolution [

	self update: 'INSERT { ?s :is [ :of ?a ] } WHERE { ?s :age ?a }'.
	self assertFacts:
		':ada :age 36 ; :knows :bo ; :is [ :of 36 ] . :bo :age 17 ; :is [ :of 17 ] . :g { :ada :age 40 } :h { :cy :age 5 }'
]

{ #category : 'tests - text' }
LDUpdateTest >> testRefusedTexts [

	self assertRefused: 'INSERT DATA { ?x <b:p> 1 }' column: 15.
	self assertRefused: 'DELETE DATA { _:x <b:p> 1 }' column: 15.
	self assertRefused: 'DELETE { [] <b:p> 1 } WHERE { }' column: 10.
	self assertRefused: 'DELETE WHERE { _:a <b:p> 1 }' column: 16.
	self assertRefused: 'INSERT { <b:s> <b:p> 1 }' column: 25.
	self assertRefused: 'CLEAR SILENT <b:s>' column: 14.
	self assertRefused: 'CLEAR ALL CLEAR ALL' column: 11.
	self assertRefused: 'CLEAR ALL ; ; CLEAR ALL' column: 13.
	self assertRefused: 'SELECT * { ?s ?p ?o }' column: 1.
	self assertRefused: 'INSERT DATA { GRAPH <b:g> { GRAPH <b:h> { } } }' column: 29
]

{ #category : 'tests - failures' }
LDUpdateTest >> testStoppedByTheProgram [
	"The changes are also taken back when a block of the program ends the update."

	| options |
	options := LDQueryOptions new.
	options fetchGraphsWith: [ :iri |
		^ self assertFacts: ':ada :age 36 ; :knows :bo . :bo :age 17 . :new :a :b . :g { :ada :age 40 } :h { :cy :age 5 }' ].
	(LDUpdate fromString: 'PREFIX : <http://example.org/> INSERT DATA { :new :a :b } ; LOAD <http://example.org/f.ttl>')
		runOn: dataset
		options: options.
	self fail
]

{ #category : 'tests - patterns' }
LDUpdateTest >> testThePatternSeesNoChange [
	"Each number moves to the next. None moves twice."

	self update: 'INSERT DATA { :x :n 1 . :y :n 2 . :z :n 3 } ;
		DELETE { ?s :n ?n } INSERT { ?s :n ?m } WHERE { ?s :n ?n BIND (?n + 1 AS ?m) }'.
	self assertFacts: ':ada :age 36 ; :knows :bo . :bo :age 17 . :x :n 2 . :y :n 3 . :z :n 4 . :g { :ada :age 40 } :h { :cy :age 5 }'
]

{ #category : 'tests - graphs' }
LDUpdateTest >> testUnknownGraphs [

	#( 'CLEAR GRAPH :no' 'DROP GRAPH :no' 'COPY :no TO DEFAULT' 'MOVE :no TO :g' 'ADD :no TO :no' ) do: [ :each |
			| silent |
			self should: [ self update: each ] raise: LDError.
			silent := each copyReplaceAll: each substrings first with: each substrings first , ' SILENT'.
			self update: silent ].
	self assertFacts: ':ada :age 36 ; :knows :bo . :bo :age 17 . :g { :ada :age 40 } :h { :cy :age 5 }'
]

{ #category : 'tests - text' }
LDUpdateTest >> testUpdateOfAGraph [

	| graph |
	graph := LDGraph fromTurtle: 'PREFIX : <http://example.org/> :ada :age 36 .'.
	graph update: 'PREFIX : <http://example.org/> DELETE { ?x :age ?a } INSERT { ?x :age 37 } WHERE { ?x :age ?a }'.
	self assert: (graph objectsOf: (self iri: 'ada') predicate: (self iri: 'age')) anyOne value equals: 37
]

{ #category : 'tests - patterns' }
LDUpdateTest >> testUsing [
	"USING changes where I look, not where I write."

	self update: 'WITH :g INSERT { ?s :old ?a } USING :h WHERE { ?s :age ?a }'.
	self assertFacts: ':ada :age 36 ; :knows :bo . :bo :age 17 . :g { :ada :age 40 . :cy :old 5 } :h { :cy :age 5 }'
]

{ #category : 'tests - patterns' }
LDUpdateTest >> testWith [
	"The graph after WITH is where I look and where I write."

	self update: 'WITH :g DELETE { ?s :age ?a } INSERT { ?s :old ?a . GRAPH :h { ?s :old ?a } } WHERE { ?s :age ?a }'.
	self assertFacts: ':ada :age 36 ; :knows :bo . :bo :age 17 . :g { :ada :old 40 } :h { :cy :age 5 . :ada :old 40 }'
]

{ #category : 'tests - text' }
LDUpdateTest >> testWithoutText [
	"An update can be made in Pharo. It is the same as the one that is read."

	| age made read |
	age := self iri: 'age'.
	made := LDUpdate of: {
			        (((LDPattern facts: { {
						           #x.
						           age.
						           #age } }) delete: { {
						          #x.
						          age.
						          #age } })
				         insert: { {
						         #x.
						         age.
						         32 } }
				         inGraph: #g;
				         using: (self iri: 'g');
				         yourself).
			        (LDModify insert: { {
					         (self iri: 'ada').
					         age.
					         1 } }).
			        (LDDrop graph: (self iri: 'h')).
			        LDClear all beSilent.
			        (LDCopy from: nil to: (self iri: 'g')) }.
	read := LDUpdate fromString: 'PREFIX : <http://example.org/>
		DELETE { ?x :age ?age } INSERT { GRAPH ?g { ?x :age 32 } } USING :g WHERE { ?x :age ?age } ;
		INSERT DATA { :ada :age 1 } ; DROP GRAPH :h ; CLEAR SILENT ALL ; COPY DEFAULT TO GRAPH :g'.
	self assert: made equals: read.
	self assert: made hash equals: read hash.
	self assert: (LDUpdate fromString: made asSparql) equals: made
]

{ #category : 'private' }
LDUpdateTest >> update: aString [

	dataset update: 'PREFIX : <http://example.org/> ' , aString
]

{ #category : 'private' }
LDUpdateTest >> updatesToDamage [

	^ #( 'PREFIX : <http://example.org/> INSERT DATA { :a :b _:c , 1.5 . GRAPH :g { _:c :d "x"@en } } ; DROP SILENT GRAPH :none'
	     'PREFIX : <http://example.org/> WITH :g DELETE { ?s :age ?a } INSERT { ?s :age ?b } USING NAMED :h WHERE { ?s :age ?a BIND (?a * 2 AS ?b) }'
	     'PREFIX : <http://example.org/> DELETE WHERE { ?s :age ?a . GRAPH ?g { ?s ?p ?a } } ; COPY DEFAULT TO :g ; MOVE :g TO :h ; ADD :h TO DEFAULT'
	     'BASE <http://example.org/> CREATE GRAPH <new> ; CLEAR NAMED ; LOAD <f.ttl> INTO GRAPH <g>' )
]
