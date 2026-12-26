"
I test operators and functions. An error in an expression leaves the variable without a value.
"
Class {
	#name : 'LDExpressionTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-SPARQL',
	#package : 'RDF-Tests',
	#tag : 'SPARQL'
}

{ #category : 'private' }
LDExpressionTest >> assertAll: pairs [
	"Each expression, and the text of its result. Nil says that it has none, because of an error."

	pairs do: [ :each |
			| found expected |
			found := self resultOf: each key.
			expected := each value ifNotNil: [ :text | self resultOf: text ].
			self assert: found printString , ' for ' , each key equals: expected printString , ' for ' , each key ]
]

{ #category : 'private' }
LDExpressionTest >> resultOf: aString [

	| options answer |
	options := LDQueryOptions new
		           moment: (DateAndTime
				            year: 2024
				            month: 2
				            day: 29
				            hour: 12
				            minute: 30
				            second: 5
				            offset: 0 hours);
		           yourself.
	answer := (LDQuery fromString: 'PREFIX xsd: <http://www.w3.org/2001/XMLSchema#> SELECT (' , aString , ' AS ?v) {}')
		          runOn: LDGraph new
		          options: options.
	^ answer first at: #v ifAbsent: [ nil ]
]

{ #category : 'tests' }
LDExpressionTest >> testComparisons [

	self assertAll: {
			('1 = 1.0' -> 'true').
			('1 < 1.5e0' -> 'true').
			('"a" < "b"' -> 'true').
			('"a" = "a"@en' -> 'false').
			('"a"@en = "a"@EN' -> 'true').
			('false < true' -> 'true').
			('<http://a.org/> = <http://a.org/>' -> 'true').
			('<http://a.org/> < <http://b.org/>' -> nil).
			('1 = "x"^^<http://a.org/unknown>' -> nil).
			('2 IN (1, 2, 3)' -> 'true').
			('2 NOT IN (1, 3)' -> 'true').
			('2 IN (1/0, 2)' -> 'true').
			('2 IN (1/0, 3)' -> nil).
			('"2020-01-01T00:00:00Z"^^xsd:dateTime < "2020-01-01T00:00:00-01:00"^^xsd:dateTime' -> 'true') }
]

{ #category : 'tests' }
LDExpressionTest >> testConversions [

	self assertAll: {
			('xsd:integer("12")' -> '12').
			('xsd:integer(" 012 ")' -> '12').
			('xsd:integer("1.5")' -> nil).
			('xsd:integer(1.9)' -> '1').
			('xsd:decimal("1.50")' -> '1.5').
			('xsd:double("1")' -> '1.0E0').
			('xsd:string(1.5e0)' -> '"1.5"').
			('xsd:string(0e0)' -> '"0"').
			('xsd:boolean("1")' -> 'true').
			('xsd:boolean(0)' -> 'false').
			('xsd:integer(<http://a.org/>)' -> nil).
			('xsd:dateTime("2020-01-01T00:00:00Z")' -> '"2020-01-01T00:00:00Z"^^xsd:dateTime') }
]

{ #category : 'tests' }
LDExpressionTest >> testHashes [

	self assertAll: {
			('MD5("abc")' -> '"900150983cd24fb0d6963f7d28e17f72"').
			('SHA1("abc")' -> '"a9993e364706816aba3e25717850c26c9cd0d89d"').
			('SHA256("abc")' -> '"ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"').
			('SHA384("abc")' -> '"cb00753f45a35e8bb5a03d699ac65007272c32ab0eded1631a8b605a43ff5bed8086072ba1e7cc2358baeca134c825a7"').
			('SHA512("abc")'
			 ->
			 '"ddaf35a193617abacc417349ae20413112e6fa4e89a97ea20a9eeee64b55d39a2192992a274fc1a836ba3c23a3feebbd454d4423643ce80e2a9ac94fa54ca49f"') }
]

{ #category : 'tests' }
LDExpressionTest >> testLogicWithErrors [
	"An error is no value: true || error is true, and false || error is an error."

	self assertAll: {
			('true || 1/0' -> 'true').
			('1/0 || true' -> 'true').
			('false || 1/0' -> nil).
			('false && 1/0' -> 'false').
			('1/0 && false' -> 'false').
			('true && 1/0' -> nil).
			('!(1/0)' -> nil).
			('!""' -> 'true').
			('!"a"' -> 'false').
			('!0' -> 'true').
			('IF(1 < 2, "a", 1/0)' -> '"a"').
			('IF(1/0, "a", "b")' -> nil).
			('COALESCE(1/0, ?none, 5)' -> '5').
			('COALESCE(1/0)' -> nil) }
]

{ #category : 'tests' }
LDExpressionTest >> testNumbers [

	self assertAll: {
			('1 + 2' -> '3').
			('1 + 2.5' -> '3.5').
			('1 + 2.5e0' -> '3.5E0').
			('7 / 2' -> '3.5').
			('0.1 + 0.2' -> '0.3').
			('1 / 0' -> nil).
			('1 / 0.0e0' -> '"INF"^^xsd:double').
			('-(3) * 2' -> '-6').
			('1 + "2"' -> nil).
			('2 + 3 * 4' -> '14').
			('10 - 3 - 2' -> '5').
			('5-3' -> '2') }
]

{ #category : 'tests' }
LDExpressionTest >> testRounding [

	self assertAll: {
			('ROUND(2.5)' -> '"3"^^xsd:decimal').
			('ROUND(-2.5)' -> '"-2"^^xsd:decimal').
			('CEIL(2.1)' -> '"3"^^xsd:decimal').
			('FLOOR(-2.1)' -> '"-3"^^xsd:decimal').
			('ABS(-4)' -> '4').
			('ROUND("x")' -> nil) }
]

{ #category : 'tests' }
LDExpressionTest >> testTerms [

	self assertAll: {
			('STR(<http://a.org/>)' -> '"http://a.org/"').
			('STR(01)' -> '"01"').
			('LANG("a"@en)' -> '"en"').
			('LANG("a")' -> '""').
			('DATATYPE("a")' -> 'xsd:string').
			('DATATYPE(1.0)' -> 'xsd:decimal').
			('IRI("http://a.org/")' -> '<http://a.org/>').
			('STRDT("1", xsd:integer)' -> '1').
			('STRLANG("a", "en")' -> '"a"@en').
			('STRLANG("a"@en, "fr")' -> nil).
			('ISNUMERIC("x"^^xsd:integer)' -> 'false').
			('ISBLANK(BNODE())' -> 'true').
			('SAMETERM(1, 01)' -> 'false').
			('ISIRI(UUID())' -> 'true').
			('STRLEN(STRUUID())' -> '36') }
]

{ #category : 'tests' }
LDExpressionTest >> testTexts [

	self assertAll: {
			('STRLEN("a😀b")' -> '3').
			('SUBSTR("motor car", 6)' -> '" car"').
			('SUBSTR("metadata"@en, 4, 3)' -> '"ada"@en').
			('SUBSTR("12345", 1.5, 2.6)' -> '"234"').
			('UCASE("aé"@fr)' -> '"AÉ"@fr').
			('STRSTARTS("foobar"@en, "foo")' -> 'true').
			('STRSTARTS("foobar"@en, "foo"@fr)' -> nil).
			('STRENDS("foobar", "bar")' -> 'true').
			('CONTAINS("foobar", "ob")' -> 'true').
			('STRBEFORE("abc"@en, "b")' -> '"a"@en').
			('STRBEFORE("abc"@en, "x")' -> '""').
			('STRAFTER("abc", "b")' -> '"c"').
			('ENCODE_FOR_URI("Los Ángeles/1")' -> '"Los%20%C3%81ngeles%2F1"').
			('CONCAT("a"@en, "b"@en)' -> '"ab"@en').
			('CONCAT("a"@en, "b")' -> '"ab"').
			('CONCAT()' -> '""').
			('REPLACE("abcb", "b(.)?", "[$1]")' -> '"a[c][]"').
			('REPLACE("abc", "x*", "-")' -> nil).
			('REGEX("Alice", "^ali", "i")' -> 'true').
			('LANGMATCHES("en-GB", "en")' -> 'true').
			('LANGMATCHES("", "*")' -> 'false') }
]

{ #category : 'tests' }
LDExpressionTest >> testTimes [

	self assertAll: {
			('NOW()' -> '"2024-02-29T12:30:05Z"^^xsd:dateTime').
			('MONTH(NOW())' -> '2').
			('SECONDS("2011-01-10T14:45:13.815-05:00"^^xsd:dateTime)' -> '13.815').
			('TIMEZONE("2011-01-10T14:45:13.815-05:00"^^xsd:dateTime)' -> '"-PT5H"^^xsd:dayTimeDuration').
			('TZ("2011-01-10T14:45:13.815-05:00"^^xsd:dateTime)' -> '"-05:00"').
			('TZ("2011-01-10T14:45:13"^^xsd:dateTime)' -> '""').
			('TIMEZONE("2011-01-10T14:45:13"^^xsd:dateTime)' -> nil) }
]
