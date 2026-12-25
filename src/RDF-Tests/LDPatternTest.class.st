"
I test queries that a program makes without a text. Each must be equal to the one that the parser makes.
"
Class {
	#name : 'LDPatternTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-SPARQL',
	#package : 'RDF-Tests',
	#tag : 'SPARQL'
}

{ #category : 'asserting' }
LDPatternTest >> assert: aQuery isText: aString [

	| expected |
	expected := LDQuery fromString: 'PREFIX : <http://example.org/> ' , aString.
	self assert: aQuery equals: expected.
	self assert: aQuery asSparql equals: (expected prefixes: LDPrefixes new) asSparql
]

{ #category : 'running' }
LDPatternTest >> ex [

	^ LDNamespace on: 'http://example.org/'
]

{ #category : 'private' }
LDPatternTest >> people [

	^ LDPattern facts: {
			  {
				  #x.
				  (self ex / 'name').
				  #name }.
			  {
				  #x.
				  (self ex / 'age').
				  #age } }
]

{ #category : 'tests' }
LDPatternTest >> testConstruct [

	self
		assert: (self people construct: { {
					 #name.
					 (self ex / 'of').
					 #x } })
		isText: 'CONSTRUCT { ?name :of ?x } { ?x :name ?name ; :age ?age }'
]

{ #category : 'tests' }
LDPatternTest >> testGroups [

	self
		assert: ((self people select: {
					  #age.
					  (#n -> (LDAggregate named: 'COUNT' on: #x)) }) groupBy: #( age ))
		isText: 'SELECT ?age (COUNT(?x) AS ?n) { ?x :name ?name ; :age ?age } GROUP BY ?age'
]

{ #category : 'tests' }
LDPatternTest >> testModifiers [

	self
		assert: (((self people select: #( name )) orderBy: #( name ))
				 limit: 3;
				 offset: 1;
				 yourself)
		isText: 'SELECT ?name { ?x :name ?name ; :age ?age } ORDER BY ?name LIMIT 3 OFFSET 1'
]

{ #category : 'tests' }
LDPatternTest >> testOptionalMinusUnion [

	| mail |
	mail := LDPattern facts: { {
			        #x.
			        (self ex / 'mail').
			        #mail } }.
	self assert: (self people optional: mail) selectAll isText: 'SELECT * { ?x :name ?name ; :age ?age OPTIONAL { ?x :mail ?mail } }'.
	self assert: (self people minus: mail) selectAll isText: 'SELECT * { ?x :name ?name ; :age ?age MINUS { ?x :mail ?mail } }'.
	self assert: (self people | mail) selectAll isText: 'SELECT * { { ?x :name ?name ; :age ?age } UNION { ?x :mail ?mail } }'.
	self
		assert: (self people filterNotExists: mail) ask
		isText: 'ASK { ?x :name ?name ; :age ?age FILTER NOT EXISTS { ?x :mail ?mail } }'
]

{ #category : 'tests' }
LDPatternTest >> testPath [

	| knows |
	knows := (self ex / 'knows') asPath.
	self
		assert: (LDPattern facts: { {
					 #x.
					 (knows oneOrMore / knows inverse).
					 #y } }) selectAll
		isText: 'SELECT * { ?x :knows+/^:knows ?y }'
]

{ #category : 'tests' }
LDPatternTest >> testPatternsDoNotChange [

	| people text |
	people := self people.
	text := people printString.
	people
		filter: #age asSparqlExpression > 1;
		optional: people.
	self assert: people printString equals: text
]

{ #category : 'tests' }
LDPatternTest >> testRun [

	| graph |
	graph := LDGraph fromTurtle: 'PREFIX : <http://example.org/> :a :name "A" ; :age 20 . :b :name "B" ; :age 10 .'.
	self
		assert: ((((self people filter: #age asSparqlExpression > 15) select: #( name )) runOn: graph) valuesOf: #name)
		equals: { 'A' asRdfTerm }
]

{ #category : 'tests' }
LDPatternTest >> testSelect [

	self
		assert: ((self people filter: #age asSparqlExpression >= 18) select: #( name )) distinct
		isText: 'SELECT DISTINCT ?name { ?x :name ?name ; :age ?age FILTER (?age >= 18) }'
]
