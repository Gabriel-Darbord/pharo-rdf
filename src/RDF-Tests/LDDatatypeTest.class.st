"
I test the values of literals: which texts fit a datatype, how values compare, and the arithmetic of numbers.
"
Class {
	#name : 'LDDatatypeTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-Core',
	#package : 'RDF-Tests',
	#tag : 'Core'
}

{ #category : 'running' }
LDDatatypeTest >> assertAll: someTexts fit: aName [

	someTexts do: [ :each | self deny: (self literal: each of: aName) isIllTyped description: each printString , ' fits ' , aName ]
]

{ #category : 'running' }
LDDatatypeTest >> assertNone: someTexts fits: aName [

	someTexts do: [ :each |
		self assert: (self literal: each of: aName) isIllTyped description: each printString , ' does not fit ' , aName ]
]

{ #category : 'running' }
LDDatatypeTest >> literal: aString of: aName [

	^ LDLiteral lexical: aString datatype: (LDXsd iri: aName)
]

{ #category : 'tests' }
LDDatatypeTest >> testArithmetic [

	| type |
	type := LDDatatype at: LDXsd decimal.
	self assert: (type add: 1 / 10 to: 2 / 10) lexical equals: '0.3'.
	self assert: (type divide: 1 by: 3) lexical equals: '0.3333333333333333333333333333'.
	self assert: (type divide: 1 by: 0) isNil.
	type := LDDatatype at: LDXsd double.
	self assert: (type divide: 1.0 by: 0.0) lexical equals: 'INF'.
	self assert: (type divide: -1.0 by: 0.0) lexical equals: '-INF'.
	self assert: (type divide: 1.0 by: -0.0) lexical equals: '-INF'.
	self assert: (type divide: 0.0 by: 0.0) lexical equals: 'NaN'.
	self assert: (type multiply: 1.0e200 by: 1.0e200) lexical equals: 'INF'
]

{ #category : 'tests' }
LDDatatypeTest >> testDurationsFit [

	self assertAll: #( 'P1Y' '-P1Y2M3DT4H5M6.7S' 'PT0S' 'P1M' 'PT1M' ) fit: #duration.
	self assertNone: #( 'P' 'PT' 'P1S' 'P1YT' '1Y' 'P1M1Y' 'P-1D' ) fits: #duration.
	self assertNone: #( 'P1Y' ) fits: #dayTimeDuration.
	self assertNone: #( 'P1D' ) fits: #yearMonthDuration
]

{ #category : 'tests' }
LDDatatypeTest >> testFloatsHaveSinglePrecision [

	self assert: ((self literal: '0.1' of: #float) hasSameValueAs: (self literal: '0.10000000149011612' of: #double)).
	self assert: (self literal: '1e39' of: #float) value equals: Float infinity.
	self assert: (self literal: '16777217' of: #float) value equals: 16777216.0
]

{ #category : 'tests' }
LDDatatypeTest >> testHugeExponentsTakeNoTime [

	self assert: (self literal: '1e999999999999' of: #double) value equals: Float infinity.
	self assert: (self literal: '-1e-999999999999' of: #double) value equals: 0.0.
	self assert: (self literal: '0e999999999999' of: #double) value equals: 0.0
]

{ #category : 'tests' }
LDDatatypeTest >> testIntegersWithLimits [

	self assertAll: #( '127' '-128' ) fit: #byte.
	self assertNone: #( '128' '-129' ) fits: #byte.
	self assertAll: #( '0' '255' '-0' ) fit: #unsignedByte.
	self assertNone: #( '-1' '256' ) fits: #unsignedByte.
	self assertNone: #( '0' ) fits: #positiveInteger.
	self assertNone: #( '1' ) fits: #nonPositiveInteger.
	self assertAll: #( '18446744073709551615' ) fit: #unsignedLong.
	self assertNone: #( '18446744073709551616' ) fits: #unsignedLong
]

{ #category : 'tests' }
LDDatatypeTest >> testMomentsCompare [

	self assert:
		((self literal: '2026-12-25T10:00:00Z' of: #dateTime) hasSameValueAs: (self literal: '2026-12-25T12:00:00+02:00' of: #dateTime)).
	self assert:
		((self literal: '2026-12-25T10:00:00Z' of: #dateTime) hasSameValueAs: (self literal: '2026-12-25T10:00:00' of: #dateTime)) isNil.
	self assert:
		((self literal: '2026-12-25T10:00:00Z' of: #dateTime) isValueLessThan: (self literal: '2026-12-27T10:00:00' of: #dateTime)).
	self assert:
		((self literal: '2026-12-25T24:00:00' of: #dateTime) hasSameValueAs: (self literal: '2026-12-26T00:00:00' of: #dateTime)).
	self assert: ((self literal: '2026-12-25' of: #date) isValueLessThan: (self literal: '2026-12-26' of: #date)).
	self assert: ((self literal: 'P1M' of: #duration) isValueLessThan: (self literal: 'P30D' of: #duration)) isNil.
	self assert: ((self literal: 'P12M' of: #duration) hasSameValueAs: (self literal: 'P1Y' of: #duration)).
	self assert: ((self literal: '24:00:00' of: #time) hasSameValueAs: (self literal: '00:00:00' of: #time))
]

{ #category : 'tests' }
LDDatatypeTest >> testMomentsFit [

	self assertAll: #( '2024-02-29' '-0044-03-15' '12024-01-01' '2026-12-25Z' '2026-12-25+14:00' ) fit: #date.
	self assertNone: #( '2023-02-29' '2026-13-01' '26-01-01' '2026-1-1' '2026-12-25+14:01' '02026-01-01' ) fits: #date.
	self assertAll: #( '2026-12-25T00:00:00' '2026-12-25T24:00:00Z' '2026-12-25T23:59:59.999-05:00' ) fit: #dateTime.
	self
		assertNone: #( '2026-12-25' '2026-12-25T24:00:01' '2026-12-25T10:00' '2026-12-25T10:60:00' '2026-12-25T10:00:00.' )
		fits: #dateTime.
	self assertAll: #( '10:00:00' ) fit: #time.
	self assertAll: #( '2026' '-0001Z' ) fit: #gYear.
	self assertAll: #( '--12' ) fit: #gMonth.
	self assertAll: #( '---31' ) fit: #gDay.
	self assertAll: #( '--02-29' ) fit: #gMonthDay.
	self assertNone: #( '--02-30' ) fits: #gMonthDay.
	self assertAll: #( '2026-12' ) fit: #gYearMonth
]

{ #category : 'tests' }
LDDatatypeTest >> testNumbersCompareByValue [

	self assert: ((self literal: '1' of: #integer) hasSameValueAs: (self literal: '1.0' of: #decimal)).
	self assert: ((self literal: '1.0' of: #decimal) hasSameValueAs: (self literal: '1e0' of: #double)).
	self assert: ((self literal: '0.1' of: #decimal) hasSameValueAs: (self literal: '1e-1' of: #double)).
	self assert: ((self literal: '-0' of: #double) hasSameValueAs: (self literal: '0' of: #double)).
	self deny: ((self literal: 'NaN' of: #double) hasSameValueAs: (self literal: 'NaN' of: #double)).
	self assert: ((self literal: '9' of: #integer) isValueLessThan: (self literal: '10' of: #byte)).
	self deny: ((self literal: 'NaN' of: #double) isValueLessThan: (self literal: '1' of: #integer))
]

{ #category : 'tests' }
LDDatatypeTest >> testSomeComparisonsHaveNoAnswer [

	self assert: ('a' asRdfTerm hasSameValueAs: 1 asRdfTerm) isNil.
	self assert: ('a' asRdfTerm isValueLessThan: 1 asRdfTerm) isNil.
	self assert: ((self literal: 'a' of: #integer) hasSameValueAs: 1 asRdfTerm) isNil.
	self assert: ((self literal: 'a' of: #integer) hasSameValueAs: (self literal: 'a' of: #integer)).
	self assert:
		((LDLiteral lexical: 'a' datatype: 'http://a/b') hasSameValueAs: (LDLiteral lexical: 'b' datatype: 'http://a/b')) isNil.
	self deny: ('a' asRdfTerm hasSameValueAs: (LDLiteral string: 'a' language: 'en')).
	self deny: ('a' asRdfTerm hasSameValueAs: 'http://a' asIri).
	self assert: (1 asRdfTerm isValueLessThan: 'http://a' asIri) isNil
]

{ #category : 'tests' }
LDDatatypeTest >> testTextsFit [

	self assertAll: #( 'en' 'en-GB' ) fit: #language.
	self assertNone: #( 'a_b' ) fits: #language.
	self assertNone: { ('a' , String tab) } fits: #normalizedString.
	self assertNone: #( ' a' 'a  b' ) fits: #token.
	self assertAll: #( 'a:b' '_1' ) fit: #Name.
	self assertNone: #( 'a:b' '1' ) fits: #NCName.
	self assertAll: #( '' '0aFF' ) fit: #hexBinary.
	self assertNone: #( '0' 'xy' ) fits: #hexBinary.
	self assertAll: #( '' 'AQID' 'AQ==' ) fit: #base64Binary.
	self assertNone: #( 'AQI' 'A===' '%%%%' ) fits: #base64Binary
]

{ #category : 'tests' }
LDDatatypeTest >> testWhichTextsFit [

	self assertAll: #( '1' '-1' '+1' '007' ) fit: #integer.
	self assertNone: #( '' '1.0' '1e0' 'a' '- 1' '1 2' ' 1' ) fits: #integer.
	self assertAll: #( '1.' '.5' '-1.50' '+3' ) fit: #decimal.
	self assertNone: #( '.' '1e0' 'INF' '' ) fits: #decimal.
	self assertAll: #( '1' '1.' '.5e3' '1E-2' 'INF' '-INF' 'NaN' ) fit: #double.
	self assertNone: #( 'e3' 'inf' 'nan' '1e' '1e1.5' ) fits: #double.
	self assertAll: #( 'true' 'false' '0' '1' ) fit: #boolean.
	self assertNone: #( 'True' '2' '' ) fits: #boolean
]
