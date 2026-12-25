"
I test the terms: IRIs, blank nodes, literals, prefixes, and the objects of Pharo that become terms.
"
Class {
	#name : 'LDTermTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-Core',
	#package : 'RDF-Tests',
	#tag : 'Core'
}

{ #category : 'tests' }
LDTermTest >> testBlankNodesAreEqualByIdentity [

	| node |
	node := LDBlankNode labeled: 'a'.
	self assert: node equals: node.
	self deny: node equals: (LDBlankNode labeled: 'a')
]

{ #category : 'tests' }
LDTermTest >> testIriIsComparedCharacterByCharacter [

	self assert: 'http://a/b' asIri equals: 'http://a/b' asIri.
	self assert: 'http://a/b' asIri hash equals: 'http://a/b' asIri hash.
	self deny: 'http://A/b' asIri equals: 'http://a/b' asIri.
	self deny: 'http://a/%62' asIri equals: 'http://a/b' asIri
]

{ #category : 'tests' }
LDTermTest >> testIriRefusesWhatIsNotAbsolute [

	#( '' 'a' '/a' '//a/b' 'http://a b' 'a<b:c' '1a:b' ) do: [ :each | self should: [ each asIri ] raise: LDInvalidTerm ]
]

{ #category : 'tests' }
LDTermTest >> testLanguageTagIsChecked [

	#( '' '-' 'en-' '1' 'e n' 'en--gb' ) do: [ :each | self should: [ LDLiteral string: 'a' language: each ] raise: LDInvalidTerm ].
	self assert: (LDLiteral string: 'a' language: 'de-1996') language equals: 'de-1996'
]

{ #category : 'tests' }
LDTermTest >> testLanguagesAreComparedWithoutCase [

	| one other |
	one := LDLiteral string: 'a' language: 'en-GB'.
	other := LDLiteral string: 'a' language: 'EN-gb'.
	self assert: one equals: other.
	self assert: one hash equals: other hash.
	self assert: other language equals: 'EN-gb'
]

{ #category : 'tests' }
LDTermTest >> testLiteralsAreEqualAsTerms [

	self assert: 7 asRdfTerm equals: (LDLiteral lexical: '7' datatype: LDXsd integer).
	self deny: 7 asRdfTerm equals: (LDLiteral lexical: '07' datatype: LDXsd integer).
	self deny: 'a' asRdfTerm equals: (LDLiteral string: 'a' language: 'en')
]

{ #category : 'tests' }
LDTermTest >> testNumbersAreWrittenInTheirCanonicalForm [

	self assert: 1.0e22 asRdfTerm lexical equals: '1.0E22'.
	self assert: 0.1 asRdfTerm lexical equals: '1.0E-1'.
	self assert: Float nan asRdfTerm lexical equals: 'NaN'.
	self assert: Float infinity negated asRdfTerm lexical equals: '-INF'.
	self assert: -0.0 asRdfTerm lexical equals: '-0.0E0'.
	self assert: (-5 / 4) asRdfTerm lexical equals: '-1.25'.
	self assert: (1 / 3) asRdfTerm lexical equals: '0.3333333333333333333333333333'
]

{ #category : 'tests' }
LDTermTest >> testObjectsBecomeTermsAndBack [

	{
		12.
		(5 raisedTo: 40) negated.
		true.
		false.
		'text'.
		0.1.
		1.5s2.
		(Date year: 2026 month: 12 day: 25).
		(Time hour: 10 minute: 5 second: 7).
		(DateAndTime
			 year: 2026
			 month: 12
			 day: 25
			 hour: 1
			 minute: 2
			 second: 3
			 offset: 2 hours).
		(Duration
			 days: 1
			 hours: 2
			 minutes: 3
			 seconds: 4) } do: [ :each | self assert: each asRdfTerm asObject equals: each ]
]

{ #category : 'tests' }
LDTermTest >> testPrefixes [

	| prefixes |
	prefixes := LDPrefixes new.
	prefixes
		at: 'ex' put: 'http://example.org/';
		at: 'deep' put: 'http://example.org/deep/'.
	self assert: (prefixes expand: 'ex:a') equals: 'http://example.org/a' asIri.
	self assert: (prefixes shortNameOf: 'http://example.org/deep/a' asIri) equals: 'deep:a'.
	self assert: (prefixes shortNameOf: 'http://example.org/a/b' asIri) isNil.
	self assert: (prefixes shortNameOf: 'http://example.org/a.' asIri) isNil.
	self assert: (prefixes shortNameOf: 'http://example.org/' asIri) equals: 'ex:'.
	self should: [ prefixes expand: 'other:a' ] raise: LDInvalidTerm
]

{ #category : 'tests' }
LDTermTest >> testPrintsAsNTriples [

	self assert: 'http://a/b' asIri printString equals: '<http://a/b>'.
	self assert: 'say "hi"\' asRdfTerm printString equals: '"say \"hi\"\\"'.
	self assert: (LDLiteral string: 'chat' language: 'fr') printString equals: '"chat"@fr'.
	self assert: 12 asRdfTerm printString equals: '"12"^^<http://www.w3.org/2001/XMLSchema#integer>'
]

{ #category : 'tests' }
LDTermTest >> testReferencesAreResolvedAsInRfc3986 [
	"The examples of section 5.4 of the RFC."

	| base |
	base := LDIriReference on: 'http://a/b/c/d;p?q'.
	#( 'g:h' 'g:h' 'g' 'http://a/b/c/g' './g' 'http://a/b/c/g' 'g/' 'http://a/b/c/g/' '/g' 'http://a/g' '//g' 'http://g' '?y' 'http://a/b/c/d;p?y'
	   'g?y' 'http://a/b/c/g?y' '#s' 'http://a/b/c/d;p?q#s' 'g#s' 'http://a/b/c/g#s' 'g?y#s' 'http://a/b/c/g?y#s'
	   ';x' 'http://a/b/c/;x' 'g;x' 'http://a/b/c/g;x' '' 'http://a/b/c/d;p?q' '.' 'http://a/b/c/' './' 'http://a/b/c/'
	   '..' 'http://a/b/' '../' 'http://a/b/' '../g' 'http://a/b/g' '../..' 'http://a/' '../../' 'http://a/' '../../g' 'http://a/g'
	   '../../../g' 'http://a/g' '../../../../g' 'http://a/g' '/./g' 'http://a/g' '/../g' 'http://a/g' 'g.' 'http://a/b/c/g.'
	   '.g' 'http://a/b/c/.g' 'g..' 'http://a/b/c/g..' '..g' 'http://a/b/c/..g' './../g' 'http://a/b/g' './g/.' 'http://a/b/c/g/'
	   'g/./h' 'http://a/b/c/g/h' 'g/../h' 'http://a/b/c/h' 'g;x=1/./y' 'http://a/b/c/g;x=1/y' 'g;x=1/../y' 'http://a/b/c/y'
	   'g?y/./x' 'http://a/b/c/g?y/./x' 'g#s/../x' 'http://a/b/c/g#s/../x' 'http:g' 'http:g' ) pairsDo: [ :reference :expected |
		self assert: (base resolve: reference) equals: expected ]
]

{ #category : 'tests' }
LDTermTest >> testTermsHaveAnOrder [
	"Blank nodes, then IRIs, then literals."

	| terms |
	terms := {
		         (LDBlankNode labeled: 'a').
		         'http://a' asIri.
		         'http://b' asIri.
		         1 asRdfTerm.
		         1.5 asRdfTerm.
		         2 asRdfTerm }.
	self assert: (terms reversed sort: [ :one :other | (one compareTo: other) <= 0 ]) equals: terms
]
