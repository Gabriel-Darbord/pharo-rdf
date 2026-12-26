"
I test how a text becomes a query, and a query a text.
"
Class {
	#name : 'LDSparqlReaderTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-SPARQL',
	#package : 'RDF-Tests',
	#tag : 'SPARQL'
}

{ #category : 'private' }
LDSparqlReaderTest >> assert: aString isErrorAt: line column: column [

	[ LDQuery fromString: aString ]
		on: LDSyntaxError
		do: [ :error |
				^ self
					  assert: {
							  error line.
							  error column }
					  equals: {
							  line.
							  column } ].
	self fail: aString , ' was read as a query.'
]

{ #category : 'private' }
LDSparqlReaderTest >> assertRoundTripOf: aString [

	| query |
	query := LDQuery fromString: aString.
	self assert: (LDQuery fromString: query asSparql) equals: query
]

{ #category : 'private' }
LDSparqlReaderTest >> queriesToDamage [

	^ #( 'PREFIX : <http://example.org/> SELECT ?x (COUNT(DISTINCT ?y) AS ?n) { ?x :p/:q* ?y ; (:p|^:q)+ [ :q 2.5 ] } GROUP BY ?x HAVING (COUNT(*) > 0) ORDER BY DESC(?n) LIMIT 5 OFFSET 0'
	     'PREFIX : <http://example.org/> SELECT * { { ?a :p ?c FILTER (?c = 1 || !BOUND(?b) && ?c IN (1, "x"@en)) } UNION { ?a :q ?c MINUS { ?a :p 3 } } OPTIONAL { ?c ?d ?e FILTER (?d != -1) } }'
	     'PREFIX : <http://example.org/> CONSTRUCT { ?s ?p _:x . _:x ?p ?o } WHERE { ?s ?p ?o . FILTER REGEX(STR(?o), "^(a|b)+$", "i") }'
	     'PREFIX : <http://example.org/> ASK { VALUES (?a ?b) { (1 UNDEF) ("x" true) } BIND ((?a + 1) * 2 AS ?c) FILTER NOT EXISTS { ?a ?b ?c } }'
	     'PREFIX : <http://example.org/> SELECT (GROUP_CONCAT(STR(?x) ; SEPARATOR = ", ") AS ?y) { { SELECT ?x { ?x ?p ?o } ORDER BY ?x LIMIT 3 } } VALUES ?z { 1 }'
	     'PREFIX : <http://example.org/> SELECT (IF(ISIRI(?o), REPLACE(STR(?o), "a(.)", "$1"), SUBSTR(STR(?o), 1, 2)) AS ?r) (<http://www.w3.org/2001/XMLSchema#integer>(?o) AS ?i) { ?s ?p ?o }' )
]

{ #category : 'private' }
LDSparqlReaderTest >> rounds [

	^ 2000
]

{ #category : 'private' }
LDSparqlReaderTest >> runDamaged: aString over: aGraph [

	| query |
	query := [ LDQuery fromString: aString ]
		         on: LDSyntaxError
		         do: [ :error | ^ self assert: (error line > 0 and: [ error column > 0 ]) ].
	[ query runOn: aGraph ]
		on: LDError
		do: [ :error | self deny: error messageText isEmpty ]
]

{ #category : 'tests' }
LDSparqlReaderTest >> testBase [

	self
		assert: (LDQuery fromString: 'SELECT * { ?s <name> ?o }' base: 'http://a.org/x/y')
		equals: (LDQuery fromString: 'BASE <http://a.org/x/> SELECT * { ?s <name> ?o }')
]

{ #category : 'tests' }
LDSparqlReaderTest >> testComments [

	self
		assert: (LDQuery fromString: 'SELECT * # all of them
{ ?s <http://a.org/#name> ?o # } not the end
}')
		equals: (LDQuery fromString: 'SELECT * { ?s <http://a.org/#name> ?o }')
]

{ #category : 'tests' }
LDSparqlReaderTest >> testDamagedQueries [
	"A damaged query is read and runs, or it is refused with a place. No other error is allowed, and no run without end."

	| damager graph queries random |
	random := Random seed: 11.
	damager := LDDamager seed: 12.
	graph := LDGraph fromTurtle: 'PREFIX : <http://example.org/> :a :p :b , 1 , "x"@en . :b :p :a , _:c . _:c :q 2.5 , true .'.
	queries := self queriesToDamage.
	self rounds timesRepeat: [ self runDamaged: (damager damage: (queries atRandom: random)) over: graph ]
]

{ #category : 'tests' }
LDSparqlReaderTest >> testErrorsNameTheirPlace [

	self assert: 'SELECT ?x WHERE { ?x ?y }' isErrorAt: 1 column: 25.
	self
		assert: 'SELECT ?x WHERE {
	?x a:b ?y }'
		isErrorAt: 2
		column: 5.
	self assert: 'SELECT ?x { ?x ?y ?z' isErrorAt: 1 column: 21.
	self assert: 'SELECT (?x AS ?y) { ?y ?p ?x }' isErrorAt: 1 column: 8.
	self
		assert: 'SELECT ?p (COUNT(*) AS ?n)
	?x { ?x ?p ?z } GROUP BY ?p'
		isErrorAt: 2
		column: 2.
	self assert: '' isErrorAt: 1 column: 1
]

{ #category : 'tests' }
LDSparqlReaderTest >> testEscapesOfTheWholeText [
	"\u is read anywhere, before the words are."

	self assert: (LDQuery fromString: 'SELECT * { ?s ?p "\u0041\t\U0001F600" }') equals: (LDPattern facts: { {
				 #s.
				 #p.
				 ('A' , String tab , (Character value: 16r1F600) asString) } }) selectAll
]

{ #category : 'tests' }
LDSparqlReaderTest >> testRoundTrip [

	#( 'SELECT * { ?s ?p ?o }' 'PREFIX : <http://a.org/> SELECT ?x (COUNT(DISTINCT ?y) AS ?n) { ?x :p/:q* ?y ; (:r|^:s)+ [ :t 1.5 ] } GROUP BY ?x HAVING (COUNT(*) > 2) ORDER BY DESC(?n) LIMIT 5 OFFSET 2'
	   'SELECT * { { ?a ?b ?c FILTER (?a = 1 || !BOUND(?b) && ?c IN (1, "x"@en)) } UNION { ?a ?b ?c MINUS { ?a ?b 3 } } OPTIONAL { { ?c ?d ?e FILTER (?d != -1) } } }'
	   'CONSTRUCT { ?s ?p _:x . _:x ?p ?o } FROM <http://a.org/> WHERE { GRAPH ?g { ?s ?p ?o } }'
	   'ASK FROM NAMED <http://a.org/> { VALUES (?a ?b) { (1 UNDEF) ("x" true) } BIND ((?a + 1) * 2 AS ?c) }'
	   'DESCRIBE ?x <http://a.org/> { ?x ?p ?o . SERVICE SILENT <http://b.org/> { ?x ?q ?r } FILTER NOT EXISTS { ?x ?x ?x } }'
	   'SELECT (GROUP_CONCAT(?x ; SEPARATOR = ", ") AS ?y) { { SELECT ?x { ?x ?p ?o } LIMIT 1 } } VALUES ?z { 1 }' ) do: [ :each |
		self assertRoundTripOf: each ]
]

{ #category : 'tests' }
LDSparqlReaderTest >> testWordsInAnyCase [

	self
		assert: (LDQuery fromString: 'select distinct ?x where { ?x ?y ?z } order by ?x')
		equals: (LDQuery fromString: 'SELECT DISTINCT ?x { ?x ?y ?z } ORDER BY ASC(?x)')
]
