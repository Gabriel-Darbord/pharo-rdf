"
I measure this project on a graph of about 100,000 facts: people with a name, an age, a city, a team, sometimes an address for mail, and other people they know. The graph is the same each time.

	LDBenchmark run

answers a table for the documentation. The first lines are the reading and the writing of the graph, and then come ten common queries. Each time is the best of three runs.
"
Class {
	#name : 'LDBenchmark',
	#superclass : 'Object',
	#instVars : [
		'random',
		'graph'
	],
	#category : 'RDF-Benchmarks',
	#package : 'RDF-Benchmarks'
}

{ #category : 'running' }
LDBenchmark class >> factCount [

	^ 100000
]

{ #category : 'running' }
LDBenchmark class >> run [

	<script: 'self run inspect'>
	^ self new run
]

{ #category : 'private' }
LDBenchmark >> addPerson: aNumber of: people to: aGraph [

	| person |
	person := aGraph node: (self iri: 'person/' , aNumber printString).
	aGraph
		add: {
				person.
				LDRdf type.
				(self iri: 'Person') };
		add: {
				person.
				(self iri: 'name').
				(self nameFor: aNumber) };
		add: {
				person.
				(self iri: 'age').
				(random nextInteger: 90) };
		add: {
				person.
				(self iri: 'city').
				(self iri: 'city/' , (random nextInteger: 200) printString) };
		add: {
				person.
				(self iri: 'team').
				(self iri: 'team/' , (random nextInteger: 1000) printString) }.
	aNumber even ifTrue: [
			aGraph add: {
					person.
					(self iri: 'mail').
					('p' , aNumber printString , '@example.org') } ].
	[ (aGraph countSubject: person asRdfTerm predicate: (self iri: 'knows') object: nil) < (4 + (aNumber \\ 2)) ] whileTrue: [
			aGraph add: {
					person.
					(self iri: 'knows').
					(self iri: 'person/' , (random nextInteger: people) printString) } ]
]

{ #category : 'private' }
LDBenchmark >> formatsOn: aStream [

	LDFormat all do: [ :format |
			| text |
			text := format stringOf: graph.
			self
				on: aStream
				write: 'Read ' , format name
				time: (self millisecondsOf: [ LDGraph new read: text as: format ])
				size: graph size.
			self
				on: aStream
				write: 'Write ' , format name
				time: (self millisecondsOf: [ format stringOf: graph ])
				size: graph size ]
]

{ #category : 'accessing' }
LDBenchmark >> graph [

	^ graph
]

{ #category : 'initialization' }
LDBenchmark >> initialize [

	super initialize.
	random := Random seed: 42.
	graph := self makeGraph
]

{ #category : 'private' }
LDBenchmark >> iri: aString [

	^ LDIri from: 'http://example.org/' , aString
]

{ #category : 'private' }
LDBenchmark >> makeGraph [

	| made people |
	made := LDGraph new.
	made prefixes at: '' put: 'http://example.org/'.
	people := self class factCount // 10.
	1 to: people do: [ :index | self addPerson: index of: people to: made ].
	^ made
]

{ #category : 'private' }
LDBenchmark >> millisecondsOf: aBlock [

	^ ((1 to: 3) collect: [ :each |
			   Smalltalk garbageCollect.
			   aBlock timeToRun asMilliSeconds ]) min
]

{ #category : 'private' }
LDBenchmark >> nameFor: aNumber [

	^ (#( 'Ada' 'Ben' 'Chloe' 'Dan' 'Eva' 'Finn' 'Gina' 'Hugo' ) atRandom: random) , ' ' , aNumber printString
]

{ #category : 'private' }
LDBenchmark >> on: aStream write: aString time: milliseconds size: anInteger [

	aStream << '| ' << aString << ' | '.
	aStream print: milliseconds.
	aStream << ' ms | '.
	aStream print: anInteger.
	aStream
		<< ' |';
		lf
]

{ #category : 'accessing' }
LDBenchmark >> queries [
	"What each query asks, and its text."

	^ {
		  ('All facts about one person' -> 'SELECT ?p ?o { <person/77> ?p ?o }').
		  ('The names in one city' -> 'SELECT ?name { ?x a :Person ; :name ?name ; :city <city/7> }').
		  ('The ten oldest people' -> 'SELECT ?x ?age { ?x :age ?age } ORDER BY DESC(?age) ?x LIMIT 10').
		  ('The number of people for each city' -> 'SELECT ?city (COUNT(*) AS ?n) { ?x :city ?city } GROUP BY ?city').
		  ('Mail, when there is one' -> 'SELECT ?name ?mail { ?x :team <team/7> ; :name ?name OPTIONAL { ?x :mail ?mail } }').
		  ('Pairs that know each other' -> 'SELECT ?x ?y { ?x :knows ?y . ?y :knows ?x }').
		  ('All that one person can reach' -> 'SELECT (COUNT(?y) AS ?n) { <person/77> :knows+ ?y }').
		  ('People without mail over 80' -> 'SELECT ?x { ?x :age ?age FILTER (?age > 80) FILTER NOT EXISTS { ?x :mail ?mail } }').
		  ('Names that contain a text' -> 'SELECT ?x { ?x :name ?name FILTER CONTAINS(?name, "777") }').
		  ('The mean age of each team'
		   -> 'SELECT ?team (AVG(?age) AS ?mean) { ?x :team ?team ; :age ?age } GROUP BY ?team ORDER BY DESC(?mean)') }
]

{ #category : 'private' }
LDBenchmark >> queriesOn: aStream [

	self queries do: [ :each |
			| query size |
			query := LDQuery fromString: 'PREFIX : <http://example.org/> ' , each value base: 'http://example.org/'.
			self
				on: aStream
				write: each key
				time: (self millisecondsOf: [ size := (query runOn: graph) size ])
				size: size ]
]

{ #category : 'running' }
LDBenchmark >> run [
	"A line of text for each measure: what, the time in milliseconds and the size of the answer."

	^ String streamContents: [ :stream |
			  self formatsOn: stream.
			  self queriesOn: stream ]
]
