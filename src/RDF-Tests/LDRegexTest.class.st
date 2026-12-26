"
I test regular expressions with the rules of XPath.
"
Class {
	#name : 'LDRegexTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-SPARQL',
	#package : 'RDF-Tests',
	#tag : 'SPARQL'
}

{ #category : 'asserting' }
LDRegexTest >> assert: aPattern flags: flags matches: texts not: others [

	| regex |
	regex := LDRegex pattern: aPattern flags: flags.
	texts do: [ :each | self assert: (regex matches: each) description: [ aPattern , ' must match ' , each ] ].
	others do: [ :each | self deny: (regex matches: each) description: [ aPattern , ' must not match ' , each ] ]
]

{ #category : 'asserting' }
LDRegexTest >> assert: aPattern matches: texts not: others [

	self
		assert: aPattern
		flags: ''
		matches: texts
		not: others
]

{ #category : 'tests' }
LDRegexTest >> testClasses [

	self assert: '^[a-c]+$' matches: #( 'abc' ) not: #( 'abd' ).
	self assert: '^[^a-c]$' matches: #( 'd' ) not: #( 'a' ).
	self assert: '^[a-z-[aeiou]]+$' matches: #( 'xyz' ) not: #( 'xaz' ).
	self assert: '^\p{Lu}\P{Lu}$' matches: #( 'Aa' 'Éa' ) not: #( 'aa' 'AA' ).
	self assert: '^\d\s\w$' matches: #( '1 a' ) not: #( 'a 1' ).
	self assert: '^\i\c*$' matches: #( '_a-1' ) not: #( '1a' )
]

{ #category : 'tests' }
LDRegexTest >> testErrors [

	#( '(' 'a)' '[' '[b-a]' '*' 'a{3,2}' '\y' '\1' '(?=a)' '\p{Xx}' 'a**' ) do: [ :each |
		self should: [ LDRegex pattern: each flags: '' ] raise: LDError ].
	self should: [ LDRegex pattern: 'a' flags: 'z' ] raise: LDError
]

{ #category : 'tests' }
LDRegexTest >> testFlags [

	self
		assert: 'ABC'
		flags: 'i'
		matches: #( 'xabcx' )
		not: #( 'ab' ).
	self
		assert: '^b$'
		flags: 'm'
		matches: { ('a' , String lf , 'b') }
		not: #( 'ab' ).
	self
		assert: 'a.b'
		flags: 's'
		matches: { ('a' , String lf , 'b') }
		not: #( 'ab' ).
	self
		assert: 'a b # x'
		flags: 'x'
		matches: #( 'ab#x' )
		not: #( 'a b' ).
	self
		assert: 'a.b'
		flags: 'q'
		matches: #( 'xa.b' )
		not: #( 'axb' )
]

{ #category : 'tests' }
LDRegexTest >> testParts [

	self assert: 'b' matches: #( 'abc' ) not: #( 'ac' ).
	self assert: '^b' matches: #( 'bc' ) not: #( 'abc' ).
	self assert: '^(ab|cd)$' matches: #( 'ab' 'cd' ) not: #( 'abcd' '' ).
	self assert: '^a.c$' matches: #( 'abc' 'a😀c' ) not: {
			'ac'.
			('a' , String lf , 'c') }
]

{ #category : 'tests' }
LDRegexTest >> testReferences [

	self assert: '^(a+)-\1$' matches: #( 'aa-aa' ) not: #( 'aa-a' )
]

{ #category : 'tests' }
LDRegexTest >> testRepeats [

	self assert: '^a{2,3}$' matches: #( 'aa' 'aaa' ) not: #( 'a' 'aaaa' ).
	self assert: '^a{2,}$' matches: #( 'aa' 'aaaaa' ) not: #( 'a' ).
	self assert: '^(ab)*c?$' matches: #( '' 'abab' 'abc' ) not: #( 'aba' ).
	self assert: '^(a*)*$' matches: #( '' 'aaa' ) not: #( 'b' )
]

{ #category : 'tests' }
LDRegexTest >> testReplace [

	| regex |
	regex := LDRegex pattern: '(a)(b)?' flags: ''.
	self assert: (regex replace: 'xabya' with: '[$2$1]') equals: 'x[ba]y[a]'.
	self assert: ((LDRegex pattern: 'a+?' flags: '') replace: 'aa' with: '\$') equals: '$$'
]

{ #category : 'tests' }
LDRegexTest >> testTimeDoesNotExplode [
	"This pattern takes more steps than there are atoms on Earth, for a program that tries all ways."

	self assert: '^(a|a)*(a|a)*(a+)+$' matches: {  } not: { ((String new: 2000 withAll: $a) , 'b') }
]
