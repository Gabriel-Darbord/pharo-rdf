"
I test the checks of a graph with shapes: what a fault tells, shapes that lead back to themselves, and shapes that are not written as the standard wants. The rules themselves are tested by the suites of the W3C.
"
Class {
	#name : 'LDShaclTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-SHACL',
	#package : 'RDF-Tests',
	#tag : 'SHACL'
}

{ #category : 'running' }
LDShaclTest >> dataForDamage [

	^ ':a :b 1, "x"@en, :c ; :knows :a, :b . :b :knows :c ; :b "2020-01-01"^^xsd:date . :c a :C .'
]

{ #category : 'running' }
LDShaclTest >> graph: aString [

	^ LDGraph fromTurtle: self prefixes , aString
]

{ #category : 'running' }
LDShaclTest >> iri: aName [

	^ ('http://example.org/' , aName) asIri
]

{ #category : 'running' }
LDShaclTest >> onlyFaultOf: aString with: shapesText [

	| report |
	report := self reportOf: aString with: shapesText.
	self assert: report faults size equals: 1.
	^ report faults first
]

{ #category : 'running' }
LDShaclTest >> prefixes [

	^ '@prefix : <http://example.org/> .
@prefix sh: <http://www.w3.org/ns/shacl#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
@prefix owl: <http://www.w3.org/2002/07/owl#> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .
'
]

{ #category : 'tests - wrong shapes' }
LDShaclTest >> refuse: aString with: aMessage [

	self
		should: [ self shapes: aString ]
		raise: LDError
		whoseDescriptionIncludes: aMessage
		description: aString
]

{ #category : 'running' }
LDShaclTest >> reportOf: aString with: shapesText [

	^ (self shapes: shapesText) validate: (self graph: aString)
]

{ #category : 'running' }
LDShaclTest >> rounds [

	^ 1000
]

{ #category : 'running' }
LDShaclTest >> shapes: aString [

	^ LDShapes fromTurtle: self prefixes , aString
]

{ #category : 'running' }
LDShaclTest >> shapesToDamage [

	^ { ':S sh:targetNode :a, :b ; sh:property [ sh:path ( :knows [ sh:zeroOrMorePath :b ] ) ; sh:minCount 1 ; sh:datatype xsd:integer ] ; sh:closed true ; sh:ignoredProperties ( :b ) .'.
	  ':S sh:targetClass :C ; sh:targetObjectsOf :knows ; sh:or ( :T [ sh:not :S ] ) . :T sh:property [ sh:path :b ; sh:pattern "^a+$" ; sh:flags "i" ; sh:lessThan :knows ] .'.
	  ':S sh:targetSubjectsOf :b ; sh:property [ sh:path :b ; sh:qualifiedValueShape [ sh:nodeKind sh:IRI ] ; sh:qualifiedMinCount 1 ; sh:qualifiedValueShapesDisjoint true ; sh:languageIn ( "en" ) ] .'.
	  ':S sh:targetNode :a ; sh:sparql [ sh:message "{?value} is wrong" ; sh:select "SELECT $this ?value { $this $PATH ?value FILTER(isIRI(?value)) }" ] ; sh:path :b ; sh:in ( 1 2 3 ) .'.
	  ':D a sh:ConstraintComponent ; sh:parameter [ sh:path :than ; sh:optional false ] ; sh:validator [ sh:ask "ASK { FILTER(?value > $than) }" ] . :S sh:targetNode :a ; sh:property [ sh:path :b ; :than 0 ] .' }
]

{ #category : 'tests - recursion' }
LDShaclTest >> testCircleOfPropertiesIsRefused [

	self
		refuse: ':S sh:targetNode :a ; sh:property :P . :P sh:path :b ; sh:property :Q . :Q sh:path :c ; sh:property :P .'
		with: 'leads back to itself'
]

{ #category : 'tests - queries' }
LDShaclTest >> testComponent [
	"One rule with a name and a parameter, for nodes and for values."

	| shapes report |
	shapes := '
	:Longer a sh:ConstraintComponent ; sh:parameter [ sh:path :than ] ;
		sh:validator [ sh:message "Not longer than {$than}" ; sh:ask "ASK { FILTER(strlen(str($value)) > $than) }" ] .
	:S sh:targetNode :a ; sh:property [ sh:path :b ; :than 2, 3 ] .'.
	report := self reportOf: ':a :b "x", "xyz", "xyzt" .' with: shapes.
	self assert: report faults size equals: 3.
	self
		assert: (report faults collect: [ :each | each messages first lexical ] as: Set)
		equals: (Set with: 'Not longer than 2' with: 'Not longer than 3').
	self assert: report faults first component equals: (self iri: 'Longer')
]

{ #category : 'tests - wrong shapes' }
LDShaclTest >> testDamagedShapes [
	"Damaged shapes check the graph, or they are refused with an LDError. Nothing else happens."

	| random damager graph |
	random := Random seed: 31.
	damager := LDDamager seed: 32.
	graph := self graph: self dataForDamage.
	self rounds timesRepeat: [
			| text |
			text := self prefixes , (damager damage: (self shapesToDamage atRandom: random)).
			[ ((LDShapes fromTurtle: text) validate: graph) asGraph ]
				on: LDError
				do: [ :error | self denyEmpty: error messageText ] ]
]

{ #category : 'tests - queries' }
LDShaclTest >> testDataStaysAsItIs [
	"The graph of shapes is there for a query, but not in the data of the program."

	| dataset |
	dataset := LDDataset fromTriG: self prefixes , ':a :b 1 .'.
	(self shapes: ':S sh:targetNode :a ; sh:sparql [ sh:select "SELECT $this { GRAPH $shapesGraph { $currentShape ?p ?o } }" ] .')
		validate: dataset.
	self assertEmpty: dataset graphNames
]

{ #category : 'tests - shapes' }
LDShaclTest >> testDatasetIsCheckedByItsDefaultGraph [

	| dataset report |
	dataset := LDDataset fromTriG: self prefixes , ':a :b 1 . :g { :a :b 2 }'.
	report := (self shapes: ':S sh:targetNode :a ; sh:property [ sh:path :b ; sh:maxExclusive 1 ] .') validate: dataset.
	self assert: (report faults collect: [ :each | each value ]) equals: { 1 asRdfTerm }
]

{ #category : 'tests - faults' }
LDShaclTest >> testDetailsOfAnInnerShape [
	"The report of the standard says only that the inner shape is not kept. The details say why."

	| fault |
	fault := self
		         onlyFaultOf: ':a :lives :p . :p :zip "x" .'
		         with:
		         ':S sh:targetNode :a ; sh:property [ sh:path :lives ; sh:node :Place ] . :Place sh:property [ sh:path :zip ; sh:pattern "^[0-9]+$" ] .'.
	self assert: fault component equals: (LDShacl iri: #NodeConstraintComponent).
	self assert: fault details size equals: 1.
	self assert: fault details first focusNode equals: (self iri: 'p').
	self assert: fault details first component equals: (LDShacl iri: #PatternConstraintComponent)
]

{ #category : 'tests - faults' }
LDShaclTest >> testFactsOfALongPath [
	"The facts are those of one way from the node to the value."

	| fault |
	fault := self
		         onlyFaultOf: ':a :knows :b . :b :knows :c, :a . :c :knows :d . :d :age "x" . :a :likes :d .'
		         with: ':S sh:targetNode :a ; sh:property [ sh:path ( [ sh:oneOrMorePath :knows ] :age ) ; sh:datatype xsd:integer ] .'.
	self assert: (fault facts collect: [ :each | each subject localName ]) equals: #( 'a' 'b' 'c' 'd' ).
	fault := self
		         onlyFaultOf: ':a :child :b . :b :name "x" .'
		         with:
		         ':S sh:targetNode :b ; sh:property [ sh:path [ sh:alternativePath ( :other [ sh:inversePath :child ] ) ] ; sh:nodeKind sh:Literal ] .'.
	self assert: fault facts equals: { (LDTriple subject: (self iri: 'a') predicate: (self iri: 'child') object: (self iri: 'b')) }
]

{ #category : 'tests - faults' }
LDShaclTest >> testFactsOfTheOtherRules [
	"The facts of a node, of a predicate that is not allowed, and of a second predicate."

	| fault |
	fault := self onlyFaultOf: ':a :b 1 ; :c 2 .' with: ':S sh:targetNode :a ; sh:nodeKind sh:Literal .'.
	self assert: fault facts size equals: 2.
	fault := self onlyFaultOf: ':a :b 1 ; :c 2 .' with: ':S sh:targetNode :a ; sh:closed true ; sh:property [ sh:path :b ] .'.
	self assert: fault facts equals: { (LDTriple subject: (self iri: 'a') predicate: (self iri: 'c') object: 2 asRdfTerm) }.
	fault := self onlyFaultOf: ':a :from 9 ; :to 4 .' with: ':S sh:targetNode :a ; sh:property [ sh:path :from ; sh:lessThan :to ] .'.
	self assert: fault facts size equals: 2
]

{ #category : 'tests - faults' }
LDShaclTest >> testFaultWithAValue [

	| fault |
	fault := self
		         onlyFaultOf: ':ana :age "old", 7 ; :name "Ana" .'
		         with: ':Person sh:targetNode :ana ; sh:property :Age . :Age sh:path :age ; sh:datatype xsd:integer .'.
	self assert: fault focusNode equals: (self iri: 'ana').
	self assert: fault value equals: 'old' asRdfTerm.
	self assert: fault path equals: (self iri: 'age') asPath.
	self assert: fault shape node equals: (self iri: 'Age').
	self assert: fault component equals: (LDShacl iri: #DatatypeConstraintComponent).
	self assert: fault severity equals: (LDShacl iri: #Violation).
	self assert: fault facts equals: { (LDTriple subject: (self iri: 'ana') predicate: (self iri: 'age') object: 'old' asRdfTerm) }.
	self assert: fault messages equals: { '"old" is not a right literal of the datatype xsd:integer.' asRdfTerm }
]

{ #category : 'tests - faults' }
LDShaclTest >> testFaultWithoutAValue [
	"Too many values: each of them is a fact of the fault."

	| fault |
	fault := self
		         onlyFaultOf: ':ana :mail "a", "b" ; :name "Ana" .'
		         with: ':Person sh:targetNode :ana ; sh:property [ sh:path :mail ; sh:maxCount 1 ] .'.
	self assert: fault value isNil.
	self assert: fault facts size equals: 2.
	self assert: fault explanation equals: 'There are 2 values for :mail, and there must be at most 1.'.
	fault := self
		         onlyFaultOf: ':ana :name "Ana" .'
		         with: ':Person sh:targetNode :ana ; sh:property [ sh:path :mail ; sh:minCount 1 ] .'.
	self assertEmpty: fault facts
]

{ #category : 'tests - reports' }
LDShaclTest >> testFaultsOfANode [

	| report |
	report := self
		          reportOf: ':a :b 1 . :c :b 2, 3 .'
		          with: ':S sh:targetSubjectsOf :b ; sh:property [ sh:path :b ; sh:maxExclusive 1 ] .'.
	self assert: report faults size equals: 3.
	self assert: (report faultsOf: (self iri: 'c')) size equals: 2.
	self assertEmpty: (report faultsOf: (self iri: 'b'))
]

{ #category : 'tests - shapes' }
LDShaclTest >> testGraphValidatesItself [

	| graph |
	graph := self graph: ':a a :C . :C a rdfs:Class, sh:NodeShape ; sh:property [ sh:path :b ; sh:minCount 1 ] .'.
	self assert: (graph validateWith: graph) faults size equals: 1
]

{ #category : 'tests - recursion' }
LDShaclTest >> testManyNodesInACircle [
	"Each node is asked about once, so this takes no long time."

	| graph shapes |
	graph := LDGraph new.
	0 to: 299 do: [ :each |
			1 to: 5 do: [ :step |
					graph add: {
							(self iri: 'n' , each asString).
							(self iri: 'knows').
							(self iri: 'n' , (each * step + 1 \\ 300) asString) } ] ].
	shapes := self shapes: ':S sh:targetSubjectsOf :knows ; sh:property [ sh:path :knows ; sh:node :S ] .'.
	self assert: (shapes validate: graph) conforms.
	graph add: {
			(self iri: 'n7').
			(self iri: 'knows').
			5 }.
	self assert: (shapes validate: graph) conforms.
	shapes := self shapes: ':S sh:targetSubjectsOf :knows ; sh:nodeKind sh:IRI ; sh:property [ sh:path :knows ; sh:node :S ] .'.
	self deny: (shapes validate: graph) conforms
]

{ #category : 'tests - queries' }
LDShaclTest >> testMessageOfAQuery [
	"The values of the variables stand in the message."

	| fault |
	fault := self
		         onlyFaultOf: ':a :from 9 ; :to 4 .'
		         with: ':S sh:targetNode :a ; sh:sparql :Q . :Q sh:prefixes : ; sh:message "{$this}: {?value} is after {?end}" ;
	sh:select "SELECT $this ?value ?end { $this ex:from ?value ; ex:to ?end FILTER(?value > ?end) }" .
	: sh:declare [ sh:prefix "ex" ; sh:namespace "http://example.org/" ] .'.
	self assert: fault messages equals: { ':a: 9 is after 4' asRdfTerm }.
	self assert: fault value equals: 9 asRdfTerm.
	self assert: fault constraint sourceConstraint equals: (self iri: 'Q')
]

{ #category : 'tests - faults' }
LDShaclTest >> testMessagesAndSeverityOfTheShape [

	| report fault |
	report := self
		          reportOf: ':a :b 1 .'
		          with: ':S sh:targetNode :a ; sh:nodeKind sh:Literal ; sh:severity sh:Warning ; sh:message "Falsch"@de, "Wrong"@en .'.
	fault := report faults first.
	self assertCollection: fault messages hasSameElements: {
			(LDLiteral string: 'Falsch' language: 'de').
			(LDLiteral string: 'Wrong' language: 'en') }.
	self assert: fault severity equals: (LDShacl iri: #Warning).
	self assert: fault explanation equals: ':a is not of the kind Literal.'.
	self deny: report conforms
]

{ #category : 'tests - shapes' }
LDShaclTest >> testOneNodeWithOneShape [
	"The targets do not matter then, and the shape needs none."

	| shapes graph |
	shapes := self shapes: ':S sh:property [ sh:path :b ; sh:minCount 1 ] .'.
	graph := self graph: ':a :b 1 . :c :d 1 .'.
	self assertEmpty: shapes shapes.
	self assert: (shapes validate: graph) conforms.
	self assert: (shapes validate: (self iri: 'a') in: graph with: (self iri: 'S')) conforms.
	self deny: (shapes validate: (self iri: 'c') in: graph with: (self iri: 'S')) conforms
]

{ #category : 'tests - wrong shapes' }
LDShaclTest >> testOnlyTrueCounts [
	"The standard takes the literal true and no other one."

	self assert: (self reportOf: ':a :b 1 .' with: ':S sh:targetNode :a ; sh:closed "yes" .') conforms.
	self deny: (self reportOf: ':a :b 1 .' with: ':S sh:targetNode :a ; sh:closed true .') conforms.
	self assert: (self reportOf: ':a :b 1 .' with: ':S sh:targetNode :a ; sh:closed true ; sh:deactivated true .') conforms
]

{ #category : 'tests - queries' }
LDShaclTest >> testQueryThatIsNotAllowed [
	"The message says where in the query, and why."

	{
		('SELECT $this { $this ?p ?o MINUS { $this ?p 1 } }' -> 'MINUS').
		('SELECT $this { VALUES ?x { 1 } }' -> 'VALUES').
		('SELECT $this { $this ?p ?o } VALUES ?x { 1 }' -> 'VALUES').
		('SELECT $this { SERVICE <http://a.b> { ?s ?p ?o } }' -> 'SERVICE').
		('SELECT $this { BIND(1 AS $this) }' -> '?this').
		('SELECT $this { { SELECT ?o { $this ?p ?o } } }' -> '$this').
		('SELECT $this { $this ?p }' -> 'Line 1').
		('ASK { }' -> 'kind') } do: [ :each |
		self refuse: ':S sh:targetNode :a ; sh:sparql [ sh:select "' , each key , '" ] .' with: each value ]
]

{ #category : 'tests - queries' }
LDShaclTest >> testQueryWithAFunctionOfTheProgram [

	| shapes graph options |
	shapes := self shapes:
		          ':S sh:targetNode :a ; sh:sparql [ sh:select "SELECT $this ?value { $this ?p ?value FILTER(<http://example.org/odd>(?value)) }" ] .'.
	graph := self graph: ':a :b 1, 2, 3 .'.
	options := LDQueryOptions new
		           at: (self iri: 'odd') define: [ :number | number value odd ];
		           yourself.
	self assert: (shapes validate: graph options: options) faults size equals: 2.
	self should: [ shapes validate: graph ] raise: LDError
]

{ #category : 'tests - reports' }
LDShaclTest >> testReportAsAGraph [
	"The path of a result has blank nodes of its own."

	| report expected |
	report := self
		          reportOf: ':a :b :c . :c :d 1 .'
		          with: ':S sh:targetNode :a ; sh:property :P . :P sh:path ( :b :d ) ; sh:maxInclusive 0 ; sh:message "Too much" .'.
	expected := self graph: '[] a sh:ValidationReport ; sh:conforms false ; sh:result [ a sh:ValidationResult ;
	sh:focusNode :a ; sh:value 1 ; sh:resultPath ( :b :d ) ; sh:resultSeverity sh:Violation ; sh:resultMessage "Too much" ;
	sh:sourceShape :P ; sh:sourceConstraintComponent sh:MaxInclusiveConstraintComponent ] .'.
	self assert: (report asGraph isIsomorphicTo: expected).
	self assert: ((LDGraph fromTurtle: report asGraph asTurtle) isIsomorphicTo: expected)
]

{ #category : 'tests - reports' }
LDShaclTest >> testReportWithoutFaults [

	| report |
	report := self reportOf: ':a :b 1 .' with: ':S sh:targetNode :a ; sh:property [ sh:path :b ; sh:maxCount 1 ] .'.
	self assert: report conforms.
	self assertEmpty: report faults.
	self assert: report asGraph size equals: 2.
	self assert: report printString equals: 'LDReport(conforms)'
]

{ #category : 'tests - recursion' }
LDShaclTest >> testShapeThatLeadsToItself [
	"A question that is still open counts as answered with yes."

	| shapes |
	shapes := ':S sh:targetNode :a ; sh:property [ sh:path :knows ; sh:node :S ] ; sh:property [ sh:path :name ; sh:minCount 1 ] .'.
	self assert: (self reportOf: ':a :knows :b ; :name "a" . :b :knows :a ; :name "b" .' with: shapes) conforms.
	self
		assert: (self reportOf: ':a :knows :b ; :name "a" . :b :knows :c ; :name "b" . :c :knows :a .' with: shapes) faults size
		equals: 1
]

{ #category : 'tests - wrong shapes' }
LDShaclTest >> testWrongShapesAreRefused [
	"Each message names what is wrong."

	self refuse: ':S sh:targetNode :a ; sh:property :P . :P sh:nodeKind sh:IRI .' with: 'no sh:path'.
	self refuse: ':S sh:targetNode :a ; sh:minCount 1 .' with: 'no sh:path'.
	self refuse: ':S sh:targetNode :a ; sh:path :b ; sh:minCount "1" .' with: 'sh:minCount must be a whole number'.
	self refuse: ':S sh:targetNode :a ; sh:path :b, :c .' with: 'more than one value for sh:path'.
	self refuse: ':S sh:targetNode :a ; sh:path [ sh:inversePath "x" ] .' with: 'not a path'.
	self refuse: ':S sh:targetNode :a ; sh:path ( :b ) .' with: 'not a path'.
	self refuse: ':S sh:targetNode :a ; sh:pattern "(" .' with: 'In sh:pattern of <http://example.org/S>'.
	self refuse: ':S sh:targetNode :a ; sh:datatype "x" .' with: 'sh:datatype must be an IRI'.
	self refuse: ':S sh:targetNode :a ; sh:minInclusive :b .' with: 'sh:minInclusive must be a literal'.
	self refuse: ':S sh:targetNode :a ; sh:in :b .' with: 'list'.
	self refuse: ':S sh:targetNode :a ; sh:node "x" .' with: 'literal'.
	self refuse: ':S sh:targetNode :a ; sh:nodeKind :Other .' with: 'sh:nodeKind'.
	self refuse: '[] sh:entailment <http://www.w3.org/ns/entailment/RDFS> . :S sh:targetNode :a .' with: 'entailment'
]
