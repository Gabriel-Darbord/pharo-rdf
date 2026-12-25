"
I am one suite of the W3C for the formats of RDF 1.1. LDTestGenerator wrote my test methods from the manifest.
"
Class {
	#name : 'LDNTriplesW3cTest',
	#superclass : 'LDRdfW3cTest',
	#category : 'RDF-Conformance-Tests-Formats',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Formats'
}

{ #category : 'accessing' }
LDNTriplesW3cTest class >> manifestPath [

	^ 'rdf-tests/rdf/rdf11/rdf-n-triples/manifest.ttl'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testCommentFollowingTriple [

	self runTestNamed: 'comment_following_triple'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLangtaggedString [

	self runTestNamed: 'langtagged_string'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLantagWithSubtag [

	self runTestNamed: 'lantag_with_subtag'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteral [

	self runTestNamed: 'literal'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralAllControls [

	self runTestNamed: 'literal_all_controls'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralAllPunctuation [

	self runTestNamed: 'literal_all_punctuation'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralAsciiBoundaries [

	self runTestNamed: 'literal_ascii_boundaries'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralWith2Dquotes [

	self runTestNamed: 'literal_with_2_dquotes'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralWith2Squotes [

	self runTestNamed: 'literal_with_2_squotes'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralWithBACKSPACE [

	self runTestNamed: 'literal_with_BACKSPACE'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralWithCARRIAGERETURN [

	self runTestNamed: 'literal_with_CARRIAGE_RETURN'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralWithCHARACTERTABULATION [

	self runTestNamed: 'literal_with_CHARACTER_TABULATION'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralWithDquote [

	self runTestNamed: 'literal_with_dquote'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralWithFORMFEED [

	self runTestNamed: 'literal_with_FORM_FEED'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralWithLINEFEED [

	self runTestNamed: 'literal_with_LINE_FEED'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralWithNumericEscape4 [

	self runTestNamed: 'literal_with_numeric_escape4'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralWithNumericEscape8 [

	self runTestNamed: 'literal_with_numeric_escape8'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralWithREVERSESOLIDUS [

	self runTestNamed: 'literal_with_REVERSE_SOLIDUS'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralWithREVERSESOLIDUS2 [

	self runTestNamed: 'literal_with_REVERSE_SOLIDUS2'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralWithSquote [

	self runTestNamed: 'literal_with_squote'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testLiteralWithUTF8Boundaries [

	self runTestNamed: 'literal_with_UTF8_boundaries'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testMinimalWhitespace [

	self runTestNamed: 'minimal_whitespace'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadBase01 [

	self runTestNamed: 'nt-syntax-bad-base-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadBnode01 [

	self runTestNamed: 'nt-syntax-bad-bnode-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadBnode02 [

	self runTestNamed: 'nt-syntax-bad-bnode-02'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadEsc01 [

	self runTestNamed: 'nt-syntax-bad-esc-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadEsc02 [

	self runTestNamed: 'nt-syntax-bad-esc-02'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadEsc03 [

	self runTestNamed: 'nt-syntax-bad-esc-03'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadLang01 [

	self runTestNamed: 'nt-syntax-bad-lang-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadNum01 [

	self runTestNamed: 'nt-syntax-bad-num-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadNum02 [

	self runTestNamed: 'nt-syntax-bad-num-02'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadNum03 [

	self runTestNamed: 'nt-syntax-bad-num-03'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadPrefix01 [

	self runTestNamed: 'nt-syntax-bad-prefix-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadString01 [

	self runTestNamed: 'nt-syntax-bad-string-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadString02 [

	self runTestNamed: 'nt-syntax-bad-string-02'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadString03 [

	self runTestNamed: 'nt-syntax-bad-string-03'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadString04 [

	self runTestNamed: 'nt-syntax-bad-string-04'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadString05 [

	self runTestNamed: 'nt-syntax-bad-string-05'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadString06 [

	self runTestNamed: 'nt-syntax-bad-string-06'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadString07 [

	self runTestNamed: 'nt-syntax-bad-string-07'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadStruct01 [

	self runTestNamed: 'nt-syntax-bad-struct-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadStruct02 [

	self runTestNamed: 'nt-syntax-bad-struct-02'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadUri01 [

	self runTestNamed: 'nt-syntax-bad-uri-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadUri02 [

	self runTestNamed: 'nt-syntax-bad-uri-02'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadUri03 [

	self runTestNamed: 'nt-syntax-bad-uri-03'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadUri04 [

	self runTestNamed: 'nt-syntax-bad-uri-04'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadUri05 [

	self runTestNamed: 'nt-syntax-bad-uri-05'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadUri06 [

	self runTestNamed: 'nt-syntax-bad-uri-06'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadUri07 [

	self runTestNamed: 'nt-syntax-bad-uri-07'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadUri08 [

	self runTestNamed: 'nt-syntax-bad-uri-08'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBadUri09 [

	self runTestNamed: 'nt-syntax-bad-uri-09'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBnode01 [

	self runTestNamed: 'nt-syntax-bnode-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBnode02 [

	self runTestNamed: 'nt-syntax-bnode-02'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxBnode03 [

	self runTestNamed: 'nt-syntax-bnode-03'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxDatatypes01 [

	self runTestNamed: 'nt-syntax-datatypes-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxDatatypes02 [

	self runTestNamed: 'nt-syntax-datatypes-02'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxFile01 [

	self runTestNamed: 'nt-syntax-file-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxFile02 [

	self runTestNamed: 'nt-syntax-file-02'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxFile03 [

	self runTestNamed: 'nt-syntax-file-03'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxStrEsc01 [

	self runTestNamed: 'nt-syntax-str-esc-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxStrEsc02 [

	self runTestNamed: 'nt-syntax-str-esc-02'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxStrEsc03 [

	self runTestNamed: 'nt-syntax-str-esc-03'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxString01 [

	self runTestNamed: 'nt-syntax-string-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxString02 [

	self runTestNamed: 'nt-syntax-string-02'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxString03 [

	self runTestNamed: 'nt-syntax-string-03'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxSubm01 [

	self runTestNamed: 'nt-syntax-subm-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxUri01 [

	self runTestNamed: 'nt-syntax-uri-01'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxUri02 [

	self runTestNamed: 'nt-syntax-uri-02'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxUri03 [

	self runTestNamed: 'nt-syntax-uri-03'
]

{ #category : 'generated tests' }
LDNTriplesW3cTest >> testNtSyntaxUri04 [

	self runTestNamed: 'nt-syntax-uri-04'
]
