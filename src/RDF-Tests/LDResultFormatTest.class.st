"
I test the four formats for the answer of a query.
"
Class {
	#name : 'LDResultFormatTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-SPARQL',
	#package : 'RDF-Tests',
	#tag : 'SPARQL'
}

{ #category : 'asserting' }
LDResultFormatTest >> assertRoundTripOf: solutions in: aFormat [

	| read |
	read := aFormat read: (aFormat stringOf: solutions).
	self assert: read variables equals: solutions variables.
	self assert: read size equals: solutions size.
	read rows with: solutions rows do: [ :one :other |
			one with: other do: [ :term :expected |
					(expected isNotNil and: [ expected isBlankNode ])
						ifTrue: [ self assert: term isBlankNode ]
						ifFalse: [ self assert: term equals: expected ] ] ]
]

{ #category : 'private' }
LDResultFormatTest >> solutions [

	| rows |
	rows := {
		        {
			        'http://example.org/a?b=c&d' asIri.
			        ('a "text", <with> & ' , String crlf , 'two lines') }.
		        {
			        LDBlankNode new.
			        nil }.
		        {
			        nil.
			        (LDLiteral string: 'chat' language: 'fr') }.
		        {
			        5.
			        (LDLiteral lexical: '05' datatype: LDXsd integer) }.
		        { 1.5. true }.
		        { 'é😀'. '' } }.
	^ LDSolutions
		  variables: #( 'x' 'long_name' )
		  rows: (rows collect: [ :row | row collect: [ :each | each ifNotNil: [ each asRdfTerm ] ] ])
]

{ #category : 'tests' }
LDResultFormatTest >> testAsk [

	{
		LDResultFormat json.
		LDResultFormat xml } do: [ :each |
			self assert: (each read: (each stringOf: true)).
			self deny: (each read: (each stringOf: false)) ]
]

{ #category : 'tests' }
LDResultFormatTest >> testBrokenFiles [
	"A broken answer gives a clear error and nothing else."

	| damager random |
	damager := LDDamager seed: 21.
	{
		LDResultFormat json.
		LDResultFormat xml.
		LDResultFormat tsv } do: [ :format |
			| text |
			text := format stringOf: self solutions.
			300 timesRepeat: [
					[ format read: (damager damage: text) ]
						on: LDError
						do: [ :error | self deny: error messageText isEmpty ] ] ]
]

{ #category : 'tests' }
LDResultFormatTest >> testCsv [

	self
		assert: (LDResultFormat csv stringOf: (LDSolutions variables: #( 'x' 'y' ) rows: {
						  {
							  'http://a.org/' asIri.
							  'a,b' asRdfTerm }.
						  {
							  nil.
							  'say "a"' asRdfTerm } }))
		equals: (String crlf join: { 'x,y'. 'http://a.org/,"a,b"'. ',"say ""a"""'. '' }).
	self should: [ LDResultFormat csv read: 'x' ] raise: LDError
]

{ #category : 'tests' }
LDResultFormatTest >> testCutAnywhere [
	"JSON and XML show where they end, so no cut can pass."

	{
		LDResultFormat json.
		LDResultFormat xml } do: [ :format |
			{
				self solutions.
				true } do: [ :answer |
					| text |
					text := (format stringOf: answer) trimRight.
					0 to: text size - 1 do: [ :size | self should: [ format read: (text first: size) ] raise: LDError ].
					self should: [ format read: text , text ] raise: LDError.
					self should: [ format read: text , 'x' ] raise: LDError ] ]
]

{ #category : 'tests' }
LDResultFormatTest >> testDamagedJson [
	"None of these can be read without the loss of a value."

	| json start |
	json := LDResultFormat json.
	start := '{"head":{"vars":["a"]},"results":{"bindings":[{'.
	self assert: (json read: start , '"a":{"type":"literal","value":"1"}}]}} ' , String crlf) rows equals: { { '1' asRdfTerm } }.
	#( '"b":{"type":"literal","value":"1"}}]}}' '"a":{"type":"literal","value":"1"},"a":{"type":"literal","value":"2"}}]}}'
	   '"a":{"type":"literal","value":"1","value":"2"}}]}}' '"a":{"type":"literal","value":"1","lang":"fr"}}]}}'
	   '"a":{"type":"literal","value":"1","xml:lang":"fr","datatype":"http://a.org/b"}}]}}'
	   '"a":{"type":"xliteral","value":"1"}}]}}' '"a":{"type":"literal","value":"1"}}]}}{}'
	   '"a":{"type":"literal","value":"1"}}]},"boolean":true}' ) do: [ :each |
		self should: [ json read: start , each ] raise: LDError ].
	self should: [ json read: '{"head":{},"boolean":true} {"head":{},"boolean":false}' ] raise: LDError
]

{ #category : 'tests' }
LDResultFormatTest >> testDamagedTsv [

	| tsv |
	tsv := LDResultFormat tsv.
	{ '?a b<c|1'. '?a	?a|1	2'. '?|1'. 'a|1'. '?a |1'. '?a#b|1'. '$a|1'. '?a|1 2'. '?a|1 # 2'. '?a|"x" #"'. '?a|_:'. '?a|_:b c' } do: [
		:each | self should: [ tsv read: (each copyReplaceAll: '|' with: String lf) ] raise: LDError ].
	self should: [ tsv read: '?a' , String cr , '1' , String cr ] raise: LDError
]

{ #category : 'tests' }
LDResultFormatTest >> testDamagedXml [
	"None of these can be read without the loss of a value."

	| xml start row |
	xml := LDResultFormat xml.
	start := '<sparql xmlns="http://www.w3.org/2005/sparql-results#"><head><variable name="a"/></head>'.
	row := '<results><result><binding name="a"><literal>1</literal></binding></result></results>'.
	self assert: (xml read: start , row , ' </sparql> <!-- the end -->' , String crlf) rows equals: { { '1' asRdfTerm } }.
	{
		(row , row).
		(row , '<boolean>true</boolean>').
		('<boolean>true</boolean>' , row).
		'<boolean>true</boolean><boolean>false</boolean>'.
		(row copyReplaceAll: '<literal>' with: '<literal x="1">').
		(row copyReplaceAll: '<literal>' with: '<literal xml:lang="fr" datatype="http://a.org/b">') } do: [ :each |
		self should: [ xml read: start , each , '</sparql>' ] raise: LDError ]
]

{ #category : 'tests' }
LDResultFormatTest >> testFind [

	self assert: (LDResultFormat forFileName: 'answer.srx') name equals: LDResultFormat xml name.
	self
		assert: (LDResultFormat forMediaType: 'application/sparql-results+json; charset=utf-8') name
		equals: LDResultFormat json name.
	self should: [ LDResultFormat forMediaType: 'image/png' ] raise: LDError
]

{ #category : 'tests' }
LDResultFormatTest >> testJsonWithANameTwice [

	self
		assert:
		(LDResultFormat json read: '{"head":{"vars":["a","a"]},"results":{"bindings":[{"a":{"type":"literal","value":"1"}}]}}') rows
		equals: { { '1' asRdfTerm } }
]

{ #category : 'tests' }
LDResultFormatTest >> testNoSolutions [

	{
		LDResultFormat json.
		LDResultFormat xml.
		LDResultFormat tsv } do: [ :each | self assertRoundTripOf: (LDSolutions variables: #( 'a' ) rows: #(  )) in: each ]
]

{ #category : 'tests' }
LDResultFormatTest >> testRoundTrip [

	{
		LDResultFormat json.
		LDResultFormat xml.
		LDResultFormat tsv } do: [ :each | self assertRoundTripOf: self solutions in: each ]
]

{ #category : 'tests' }
LDResultFormatTest >> testSameNodeKeepsItsName [
	"Also in what is read: one label is one node."

	| node read |
	node := LDBlankNode new.
	read := LDResultFormat json read: (LDResultFormat json stringOf: (LDSolutions variables: #( 'a' 'b' ) rows: { {
					          node.
					          node } })).
	self assert: (read first at: #a) equals: (read first at: #b)
]

{ #category : 'tests' }
LDResultFormatTest >> testTsvWithCrLf [

	self assert: ((LDResultFormat tsv read: (String crlf join: #( '?a' '1' '"x"@en' '' ))) valuesOf: 'a') asArray equals: {
			1 asRdfTerm.
			(LDLiteral string: 'x' language: 'en') }
]

{ #category : 'tests' }
LDResultFormatTest >> testXmlWithANameTwice [

	| start |
	start := '<sparql xmlns="http://www.w3.org/2005/sparql-results#"><head><variable name="a"/><variable name="a"/></head><results><result><binding name="a"><literal>1</literal></binding>'.
	self assert: (LDResultFormat xml read: start , '</result></results></sparql>') rows equals: { { '1' asRdfTerm } }.
	self
		should: [ LDResultFormat xml read: start , '<binding name="a"><literal>2</literal></binding></result></results></sparql>' ]
		raise: LDError
]
