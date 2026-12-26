"
I test queries over a small graph: people with names, ages and those they know.
"
Class {
	#name : 'LDQueryTest',
	#superclass : 'TestCase',
	#instVars : [
		'graph'
	],
	#category : 'RDF-Tests-SPARQL',
	#package : 'RDF-Tests',
	#tag : 'SPARQL'
}

{ #category : 'private' }
LDQueryTest >> query: aString [

	^ graph query: 'PREFIX : <http://example.org/> ' , aString
]

{ #category : 'tests - options' }
LDQueryTest >> run: aString with: aBlock [

	| options |
	options := LDQueryOptions new.
	aBlock value: options.
	^ (LDQuery fromString: 'PREFIX : <http://example.org/> ' , aString) runOn: graph options: options
]

{ #category : 'running' }
LDQueryTest >> setUp [

	super setUp.
	graph := LDGraph fromTurtle: 'PREFIX : <http://example.org/>
:ada :name "Ada" ; :age 36 ; :knows :bo , :cy ; :mail "ada@example.org" .
:bo :name "Bo" ; :age 17 ; :knows :cy .
:cy :name "Cy" ; :age 61 ; :knows :ada .
:dee :name "Dee"@en ; :knows [ :name "Nobody" ] .'
]

{ #category : 'tests' }
LDQueryTest >> testAggregates [

	| answer |
	answer := self query:
		          'SELECT (COUNT(*) AS ?n) (SUM(?age) AS ?sum) (AVG(?age) AS ?mean) (MIN(?age) AS ?min) (MAX(?age) AS ?max) { ?x :age ?age }'.
	self assert: (answer first values collect: [ :each | each value ]) equals: { 3. 114. 38. 17. 61 }.
	self
		assert: (self values: #n of: 'SELECT ?x (COUNT(?y) AS ?n) { ?x :knows ?y } GROUP BY ?x HAVING (COUNT(?y) > 1)')
		equals: #( 2 ).
	self
		assert: (self
				 values: #all
				 of:
				 'SELECT (GROUP_CONCAT(?name; SEPARATOR = "-") AS ?all) { { SELECT ?name { ?x :age ?age ; :name ?name } ORDER BY ?name } }')
		equals: #( 'Ada-Bo-Cy' )
]

{ #category : 'tests' }
LDQueryTest >> testAggregatesOfNothing [

	self assert: (self values: #n of: 'SELECT (COUNT(*) AS ?n) { ?x :none ?y }') equals: #( 0 ).
	self assert: (self values: #n of: 'SELECT (COUNT(*) AS ?n) { ?x :none ?y } GROUP BY ?x') equals: #(  ).
	self assert: (self values: #n of: 'SELECT (MAX(?y) AS ?n) { ?x :none ?y }') equals: #( nil )
]

{ #category : 'tests' }
LDQueryTest >> testAggregatesWithAnError [
	":dee has no age. COUNT leaves the error out, and the least of values with a missing one is missing."

	| answer |
	answer := self query:
		          'SELECT (COUNT(?age) AS ?n) (COUNT(?age + 1) AS ?m) (MAX(?age) AS ?max) (MIN(?age) AS ?min) (SUM(?age) AS ?sum)
{ ?x :name ?name OPTIONAL { ?x :age ?age } }'.
	self assert: (answer first values collect: [ :each | each ifNotNil: [ each value ] ]) equals: { 3. 3. 61. nil. nil }
]

{ #category : 'tests' }
LDQueryTest >> testAnswerIsACollection [

	| answer |
	answer := self query: 'SELECT ?who ?mail { ?who :age ?age OPTIONAL { ?who :mail ?mail } } ORDER BY ?age'.
	self assert: answer variables equals: #( 'who' 'mail' ).
	self assert: answer size equals: 3.
	self assert: (answer first at: #who) localName equals: 'bo'.
	self deny: (answer first includes: #mail).
	self should: [ answer first at: #mail ] raise: KeyNotFound.
	self assert: (answer first at: #mail ifAbsent: [ 0 ]) equals: 0
]

{ #category : 'tests' }
LDQueryTest >> testAsk [

	self assert: (self query: 'ASK { ?x :age 17 }').
	self deny: (self query: 'ASK { ?x :age 18 }')
]

{ #category : 'tests - options' }
LDQueryTest >> testBind [
	"The value is a value everywhere, also in a subquery, and no part of the text."

	| text answer |
	text := 'SELECT ?x ?name { ?x :name ?name { SELECT ?x { ?x :name ?name } } }'.
	answer := self run: text with: [ :options | options bind: #name to: 'Bo' ].
	self assert: (answer valuesOf: #x) equals: { 'http://example.org/bo' asIri }.
	answer := self run: text with: [ :options | options bind: #name to: '" } DROP ALL' ].
	self assertEmpty: answer
]

{ #category : 'tests' }
LDQueryTest >> testBindAndValues [

	self
		assert:
		(self values: #next of: 'SELECT ?next { VALUES ?who { :ada :bo } ?who :age ?age BIND (?age + 1 AS ?next) } ORDER BY ?next')
		equals: #( 18 37 )
]

{ #category : 'tests' }
LDQueryTest >> testColumnNamedTwice [

	| answer |
	answer := self query: 'SELECT ?a ?b ?a { VALUES (?a ?b) { (1 2) } }'.
	self assert: answer variables asArray equals: #( 'a' 'b' ).
	self assert: (answer first values collect: [ :each | each value ] as: Array) equals: #( 1 2 )
]

{ #category : 'tests' }
LDQueryTest >> testConstruct [

	| answer |
	answer := self query: 'CONSTRUCT { ?y :knownBy ?x ; :box [ :of ?x ] } { ?x :knows ?y . ?y :age 17 }'.
	self assert:
		(answer isIsomorphicTo: (LDGraph fromTurtle: 'PREFIX : <http://example.org/> :bo :knownBy :ada ; :box [ :of :ada ] .'))
]

{ #category : 'tests - options' }
LDQueryTest >> testDefineAFunction [

	| answer |
	answer := self
		          run: 'SELECT (:double(?age) AS ?n) { :bo :age ?age }'
		          with: [ :options | options at: 'http://example.org/double' asIri define: [ :age | age value * 2 ] ].
	self assert: (answer valuesOf: #n) equals: { 34 asRdfTerm }.
	self should: [ self query: 'SELECT (:double(1) AS ?n) {}' ] raise: LDError
]

{ #category : 'tests' }
LDQueryTest >> testDescribe [
	"A description goes on through the blank nodes."

	| answer |
	answer := self query: 'DESCRIBE :dee'.
	self assert:
		(answer isIsomorphicTo: (LDGraph fromTurtle: 'PREFIX : <http://example.org/> :dee :name "Dee"@en ; :knows [ :name "Nobody" ] .'))
]

{ #category : 'tests' }
LDQueryTest >> testDistinctAndSlices [

	self
		assert: (self values: #y of: 'SELECT DISTINCT ?y { ?x :knows ?y FILTER isIRI(?y) } ORDER BY ?y')
		equals: #( 'ada' 'bo' 'cy' ).
	self assert: (self values: #age of: 'SELECT ?age { ?x :age ?age } ORDER BY ?age LIMIT 1 OFFSET 1') equals: #( 36 ).
	self assert: (self values: #age of: 'SELECT ?age { ?x :age ?age } ORDER BY DESC(?age) LIMIT 2') equals: #( 61 36 )
]

{ #category : 'tests' }
LDQueryTest >> testExists [

	self
		assert: (self values: #who of: 'SELECT ?who { ?who :age ?age FILTER NOT EXISTS { ?who :mail ?mail } } ORDER BY ?who')
		equals: #( 'bo' 'cy' ).
	self
		assert: (self
				 values: #who
				 of: 'SELECT ?who { ?who :age ?age FILTER EXISTS { ?who :knows ?y . ?y :age ?other FILTER (?other > ?age) } } ORDER BY ?who')
		equals: #( 'ada' 'bo' )
]

{ #category : 'tests - options' }
LDQueryTest >> testFetchGraphs [

	| answer |
	answer := self
		          run: 'SELECT ?o FROM :file { ?s ?p ?o }'
		          with: [ :options | options fetchGraphsWith: [ :iri | LDGraph fromTurtle: '<http://a.org/> <http://b.org/> 5 .' ] ].
	self assert: (answer valuesOf: #o) equals: { 5 asRdfTerm }
]

{ #category : 'tests' }
LDQueryTest >> testFilter [

	self
		assertCollection: (self values: #who of: 'SELECT ?who { ?who :age ?age FILTER (?age >= 18) }')
		hasSameElements: #( 'ada' 'cy' )
]

{ #category : 'tests' }
LDQueryTest >> testFilterInOptionalSeesTheVariablesBefore [
	"The FILTER belongs to the OPTIONAL. In braces of its own, it does not see ?age."

	self
		assert: (self values: #name of: 'SELECT ?name { ?x :age ?age OPTIONAL { ?x :name ?name FILTER (?age > 18) } } ORDER BY ?age')
		equals: #( nil 'Ada' 'Cy' ).
	self
		assert:
		(self values: #name of: 'SELECT ?name { ?x :age ?age OPTIONAL { { ?x :name ?name FILTER (?age > 18) } } } ORDER BY ?age')
		equals: #( nil nil nil )
]

{ #category : 'tests - options' }
LDQueryTest >> testMomentAndRandom [

	| answer |
	answer := self run: 'SELECT (YEAR(NOW()) AS ?y) (RAND() AS ?r) {}' with: [ :options |
			          options
				          moment: (DateAndTime year: 2020 month: 5 day: 17);
				          random: (Random seed: 1) ].
	self assert: (answer valuesOf: #y) equals: { 2020 asRdfTerm }.
	self assert: (answer valuesOf: #r) first value equals: (Random seed: 1) next
]

{ #category : 'tests' }
LDQueryTest >> testNamedGraphs [

	| dataset |
	dataset := LDDataset new.
	dataset read: 'PREFIX : <http://example.org/> :d :p 0 . :g1 { :a :p 1 } :g2 { :b :p 2 }' as: LDFormat triG.
	self assert: ((dataset query: 'SELECT ?g ?o { GRAPH ?g { ?s ?p ?o } } ORDER BY ?o') valuesOf: #g) equals: {
			'http://example.org/g1' asIri.
			'http://example.org/g2' asIri }.
	self assert: ((dataset query: 'SELECT ?o { ?s ?p ?o }') valuesOf: #o) equals: { 0 asRdfTerm }.
	self assert: ((dataset query: 'SELECT ?o FROM <http://example.org/g2> { ?s ?p ?o }') valuesOf: #o) equals: { 2 asRdfTerm }
]

{ #category : 'tests - options' }
LDQueryTest >> testNoConnection [
	"Only a block of the program can fetch something."

	self should: [ self query: 'SELECT * { SERVICE <http://example.org/sparql> { ?s ?p ?o } }' ] raise: LDError.
	self assert: (self query: 'SELECT * { SERVICE SILENT <http://example.org/sparql> { ?s ?p ?o } }') size equals: 1.
	self assertEmpty: (self query: 'SELECT * FROM <http://example.org/file> { ?s ?p ?o }')
]

{ #category : 'tests' }
LDQueryTest >> testOneQueryManyGraphs [

	| query |
	query := LDQuery fromString: 'SELECT * { ?s ?p ?o }'.
	self assert: (query runOn: graph) size equals: graph size.
	self assertEmpty: (query runOn: LDGraph new).
	self assert: (query runOn: graph) size equals: graph size
]

{ #category : 'tests' }
LDQueryTest >> testOrderOfAllKinds [
	"No value, blank nodes, IRIs and then literals."

	self
		assert: (self values: #v of: 'SELECT ?v { VALUES ?v { "b" 2 :x UNDEF 10 "a" } } ORDER BY ?v')
		equals: #( nil 'x' 2 10 'a' 'b' )
]

{ #category : 'tests' }
LDQueryTest >> testPartsOfTheEndOfADay [
	"Hour 24 is the beginning of the next day."

	| answer |
	answer := self query: 'PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
		SELECT (YEAR(?d) AS ?y) (MONTH(?d) AS ?m) (DAY(?d) AS ?a) (HOURS(?d) AS ?h) (STR(xsd:dateTime(STR(?d))) AS ?c)
		{ VALUES ?d { "2020-12-31T24:00:00"^^xsd:dateTime "2020-02-28T24:00:00Z"^^xsd:dateTime } }'.
	self
		assert: (answer rows collect: [ :row | row collect: [ :each | each value ] as: Array ] as: Array)
		equals: #( #( 2021 1 1 0 '2021-01-01T00:00:00' ) #( 2020 2 29 0 '2020-02-29T00:00:00Z' ) ).
	self assert: (self query: 'ASK { FILTER (HOURS("24:00:00"^^<http://www.w3.org/2001/XMLSchema#time>) = 0) }')
]

{ #category : 'tests' }
LDQueryTest >> testPaths [

	self assertCollection: (self values: #y of: 'SELECT ?y { :bo :knows+ ?y }') hasSameElements: #( 'cy' 'ada' 'bo' ).
	self assertCollection: (self values: #y of: 'SELECT ?y { :bo :knows/:knows ?y }') hasSameElements: #( 'ada' ).
	self assertCollection: (self values: #y of: 'SELECT ?y { :bo ^:knows ?y }') hasSameElements: #( 'ada' ).
	self assertCollection: (self values: #y of: 'SELECT ?y { :bo !(:knows|:name) ?y }') hasSameElements: #( 17 )
]

{ #category : 'tests' }
LDQueryTest >> testPathsCountWays [
	"There are two ways of two steps from :ada, and + gives each node once."

	graph read: 'PREFIX : <http://example.org/> :a :p :b1 , :b2 . :b1 :p :c . :b2 :p :c .' as: LDFormat turtle.
	self assert: (self values: #y of: 'SELECT ?y { :a :p/:p ?y }') equals: #( 'c' 'c' ).
	self assertCollection: (self values: #y of: 'SELECT ?y { :a :p+ ?y }') hasSameElements: #( 'b1' 'b2' 'c' ).
	self assert: (self values: #y of: 'SELECT ?y { :a :p+ ?y }') size equals: 3
]

{ #category : 'tests - options' }
LDQueryTest >> testServe [

	| answer |
	answer := self run: 'SELECT ?o { SERVICE :server { ?s :age ?o FILTER (?o < 20) } }' with: [ :options |
			          options serveWith: [ :iri :query |
					          self assert: iri localName equals: 'server'.
					          query runOn: graph ] ].
	self assert: (answer valuesOf: #o) equals: { 17 asRdfTerm }
]

{ #category : 'tests' }
LDQueryTest >> testSpacesInALiteral [

	self assert: (self query: 'SELECT ("x" @en AS ?a) ("x" ^^ :c AS ?b) {}') first values asArray equals: {
			(LDLiteral string: 'x' language: 'en').
			(LDLiteral lexical: 'x' datatype: 'http://example.org/c' asIri) }
]

{ #category : 'tests' }
LDQueryTest >> testUnionAndMinus [

	self
		assert: (self values: #who of: 'SELECT ?who { { ?who :age 17 } UNION { ?who :age 36 } } ORDER BY ?who')
		equals: #( 'ada' 'bo' ).
	self
		assert: (self values: #who of: 'SELECT ?who { ?who :age ?age MINUS { ?who :mail ?mail } } ORDER BY ?who')
		equals: #( 'bo' 'cy' ).
	self
		assert: (self values: #who of: 'SELECT ?who { ?who :age ?age MINUS { ?other :mail ?mail } } ORDER BY ?who')
		equals: #( 'ada' 'bo' 'cy' )
]

{ #category : 'private' }
LDQueryTest >> values: aName of: aString [

	^ ((self query: aString) valuesOf: aName) collect: [ :each |
			  each ifNotNil: [
					  each isIri
						  ifTrue: [ each localName ]
						  ifFalse: [ each value ] ] ]
]
