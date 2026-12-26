"
I am one suite of the W3C for the formats of RDF 1.1. LDTestGenerator wrote my test methods from the manifest.
"
Class {
	#name : 'LDTurtleW3cTest',
	#superclass : 'LDRdfW3cTest',
	#category : 'RDF-Conformance-Tests-Formats',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Formats'
}

{ #category : 'accessing' }
LDTurtleW3cTest class >> manifestPath [

	^ 'rdf-tests/rdf/rdf11/rdf-turtle/manifest.ttl'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testAnonymousBlankNodeObject [

	self runTestNamed: 'anonymous_blank_node_object'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testAnonymousBlankNodeSubject [

	self runTestNamed: 'anonymous_blank_node_subject'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testBarewordAPredicate [

	self runTestNamed: 'bareword_a_predicate'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testBarewordDecimal [

	self runTestNamed: 'bareword_decimal'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testBarewordDouble [

	self runTestNamed: 'bareword_double'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testBarewordInteger [

	self runTestNamed: 'bareword_integer'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testBlankNodePropertyListAsObject [

	self runTestNamed: 'blankNodePropertyList_as_object'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testBlankNodePropertyListAsObjectContainingObjectList [

	self runTestNamed: 'blankNodePropertyList_as_object_containing_objectList'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testBlankNodePropertyListAsObjectContainingObjectListOfTwoObjects [

	self runTestNamed: 'blankNodePropertyList_as_object_containing_objectList_of_two_objects'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testBlankNodePropertyListAsSubject [

	self runTestNamed: 'blankNodePropertyList_as_subject'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testBlankNodePropertyListContainingCollection [

	self runTestNamed: 'blankNodePropertyList_containing_collection'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testBlankNodePropertyListWithMultipleTriples [

	self runTestNamed: 'blankNodePropertyList_with_multiple_triples'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testCollectionObject [

	self runTestNamed: 'collection_object'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testCollectionSubject [

	self runTestNamed: 'collection_subject'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testCommentFollowingLocalName [

	self runTestNamed: 'comment_following_localName'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testCommentFollowingPNAMENS [

	self runTestNamed: 'comment_following_PNAME_NS'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testDefaultNamespaceIRI [

	self runTestNamed: 'default_namespace_IRI'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testDoubleLowerCaseE [

	self runTestNamed: 'double_lower_case_e'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testEmptyCollection [

	self runTestNamed: 'empty_collection'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testFirst [

	self runTestNamed: 'first'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testHYPHENMINUSInLocalName [

	self runTestNamed: 'HYPHEN_MINUS_in_localName'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testIRIREFDatatype [

	self runTestNamed: 'IRIREF_datatype'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testIRIResolution01 [

	self runTestNamed: 'IRI-resolution-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testIRIResolution02 [

	self runTestNamed: 'IRI-resolution-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testIRIResolution07 [

	self runTestNamed: 'IRI-resolution-07'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testIRIResolution08 [

	self runTestNamed: 'IRI-resolution-08'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testIRISubject [

	self runTestNamed: 'IRI_subject'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testIRIWithAllPunctuation [

	self runTestNamed: 'IRI_with_all_punctuation'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testIRIWithEightDigitNumericEscape [

	self runTestNamed: 'IRI_with_eight_digit_numeric_escape'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testIRIWithFourDigitNumericEscape [

	self runTestNamed: 'IRI_with_four_digit_numeric_escape'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERAL1 [

	self runTestNamed: 'LITERAL1'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERAL1AllControls [

	self runTestNamed: 'LITERAL1_all_controls'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERAL1AllPunctuation [

	self runTestNamed: 'LITERAL1_all_punctuation'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERAL1AsciiBoundaries [

	self runTestNamed: 'LITERAL1_ascii_boundaries'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERAL1WithUTF8Boundaries [

	self runTestNamed: 'LITERAL1_with_UTF8_boundaries'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERAL2 [

	self runTestNamed: 'LITERAL2'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERAL2AsciiBoundaries [

	self runTestNamed: 'LITERAL2_ascii_boundaries'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERAL2WithUTF8Boundaries [

	self runTestNamed: 'LITERAL2_with_UTF8_boundaries'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERALLONG1 [

	self runTestNamed: 'LITERAL_LONG1'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERALLONG1AsciiBoundaries [

	self runTestNamed: 'LITERAL_LONG1_ascii_boundaries'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERALLONG1With1Squote [

	self runTestNamed: 'LITERAL_LONG1_with_1_squote'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERALLONG1With2Squotes [

	self runTestNamed: 'LITERAL_LONG1_with_2_squotes'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERALLONG1WithUTF8Boundaries [

	self runTestNamed: 'LITERAL_LONG1_with_UTF8_boundaries'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERALLONG2 [

	self runTestNamed: 'LITERAL_LONG2'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERALLONG2AsciiBoundaries [

	self runTestNamed: 'LITERAL_LONG2_ascii_boundaries'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERALLONG2With1Squote [

	self runTestNamed: 'LITERAL_LONG2_with_1_squote'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERALLONG2With2Squotes [

	self runTestNamed: 'LITERAL_LONG2_with_2_squotes'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERALLONG2WithREVERSESOLIDUS [

	self runTestNamed: 'LITERAL_LONG2_with_REVERSE_SOLIDUS'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLITERALLONG2WithUTF8Boundaries [

	self runTestNamed: 'LITERAL_LONG2_with_UTF8_boundaries'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLabeledBlankNodeObject [

	self runTestNamed: 'labeled_blank_node_object'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLabeledBlankNodeSubject [

	self runTestNamed: 'labeled_blank_node_subject'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLabeledBlankNodeWithLeadingDigit [

	self runTestNamed: 'labeled_blank_node_with_leading_digit'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLabeledBlankNodeWithLeadingUnderscore [

	self runTestNamed: 'labeled_blank_node_with_leading_underscore'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLabeledBlankNodeWithNonLeadingExtras [

	self runTestNamed: 'labeled_blank_node_with_non_leading_extras'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLabeledBlankNodeWithPNCHARSBASECharacterBoundaries [

	self runTestNamed: 'labeled_blank_node_with_PN_CHARS_BASE_character_boundaries'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLangtaggedLONG [

	self runTestNamed: 'langtagged_LONG'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLangtaggedLONGWithSubtag [

	self runTestNamed: 'langtagged_LONG_with_subtag'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLangtaggedNonLONG [

	self runTestNamed: 'langtagged_non_LONG'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLantagWithSubtag [

	self runTestNamed: 'lantag_with_subtag'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLast [

	self runTestNamed: 'last'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralFalse [

	self runTestNamed: 'literal_false'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralTrue [

	self runTestNamed: 'literal_true'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralWithBACKSPACE [

	self runTestNamed: 'literal_with_BACKSPACE'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralWithCARRIAGERETURN [

	self runTestNamed: 'literal_with_CARRIAGE_RETURN'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralWithCHARACTERTABULATION [

	self runTestNamed: 'literal_with_CHARACTER_TABULATION'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralWithEscapedBACKSPACE [

	self runTestNamed: 'literal_with_escaped_BACKSPACE'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralWithEscapedCARRIAGERETURN [

	self runTestNamed: 'literal_with_escaped_CARRIAGE_RETURN'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralWithEscapedCHARACTERTABULATION [

	self runTestNamed: 'literal_with_escaped_CHARACTER_TABULATION'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralWithEscapedFORMFEED [

	self runTestNamed: 'literal_with_escaped_FORM_FEED'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralWithEscapedLINEFEED [

	self runTestNamed: 'literal_with_escaped_LINE_FEED'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralWithFORMFEED [

	self runTestNamed: 'literal_with_FORM_FEED'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralWithLINEFEED [

	self runTestNamed: 'literal_with_LINE_FEED'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralWithNumericEscape4 [

	self runTestNamed: 'literal_with_numeric_escape4'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralWithNumericEscape8 [

	self runTestNamed: 'literal_with_numeric_escape8'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLiteralWithREVERSESOLIDUS [

	self runTestNamed: 'literal_with_REVERSE_SOLIDUS'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLocalNameWithAssignedNfcBmpPNCHARSBASECharacterBoundaries [

	self runTestNamed: 'localName_with_assigned_nfc_bmp_PN_CHARS_BASE_character_boundaries'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLocalNameWithAssignedNfcPNCHARSBASECharacterBoundaries [

	self runTestNamed: 'localName_with_assigned_nfc_PN_CHARS_BASE_character_boundaries'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLocalNameWithLeadingDigit [

	self runTestNamed: 'localName_with_leading_digit'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLocalNameWithLeadingUnderscore [

	self runTestNamed: 'localName_with_leading_underscore'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLocalNameWithNfcPNCHARSBASECharacterBoundaries [

	self runTestNamed: 'localName_with_nfc_PN_CHARS_BASE_character_boundaries'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLocalNameWithNonLeadingExtras [

	self runTestNamed: 'localName_with_non_leading_extras'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testLocalnameWithCOLON [

	self runTestNamed: 'localname_with_COLON'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testNegativeNumeric [

	self runTestNamed: 'negative_numeric'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testNestedBlankNodePropertyLists [

	self runTestNamed: 'nested_blankNodePropertyLists'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testNestedCollection [

	self runTestNamed: 'nested_collection'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testNumberSignFollowingLocalName [

	self runTestNamed: 'number_sign_following_localName'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testNumberSignFollowingPNAMENS [

	self runTestNamed: 'number_sign_following_PNAME_NS'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testNumericWithLeading0 [

	self runTestNamed: 'numeric_with_leading_0'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testObjectListWithTwoObjects [

	self runTestNamed: 'objectList_with_two_objects'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testOldStyleBase [

	self runTestNamed: 'old_style_base'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testOldStylePrefix [

	self runTestNamed: 'old_style_prefix'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testPercentEscapedLocalName [

	self runTestNamed: 'percent_escaped_localName'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testPositiveNumeric [

	self runTestNamed: 'positive_numeric'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testPredicateObjectListWithBlankNodePropertyListAsObject [

	self runTestNamed: 'predicateObjectList_with_blankNodePropertyList_as_object'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testPredicateObjectListWithTwoObjectLists [

	self runTestNamed: 'predicateObjectList_with_two_objectLists'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testPrefixOnlyIRI [

	self runTestNamed: 'prefix_only_IRI'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testPrefixReassignedAndUsed [

	self runTestNamed: 'prefix_reassigned_and_used'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testPrefixWithNonLeadingExtras [

	self runTestNamed: 'prefix_with_non_leading_extras'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testPrefixWithPNCHARSBASECharacterBoundaries [

	self runTestNamed: 'prefix_with_PN_CHARS_BASE_character_boundaries'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testPrefixedIRIObject [

	self runTestNamed: 'prefixed_IRI_object'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testPrefixedIRIPredicate [

	self runTestNamed: 'prefixed_IRI_predicate'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testPrefixedNameDatatype [

	self runTestNamed: 'prefixed_name_datatype'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testRepeatedSemisAtEnd [

	self runTestNamed: 'repeated_semis_at_end'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testRepeatedSemisNotAtEnd [

	self runTestNamed: 'repeated_semis_not_at_end'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testReservedEscapedLocalName [

	self runTestNamed: 'reserved_escaped_localName'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testSPARQLStyleBase [

	self runTestNamed: 'SPARQL_style_base'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testSPARQLStylePrefix [

	self runTestNamed: 'SPARQL_style_prefix'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testSoleBlankNodePropertyList [

	self runTestNamed: 'sole_blankNodePropertyList'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleEvalLists01 [

	self runTestNamed: 'turtle-eval-lists-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleEvalLists02 [

	self runTestNamed: 'turtle-eval-lists-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleEvalLists03 [

	self runTestNamed: 'turtle-eval-lists-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleEvalLists04 [

	self runTestNamed: 'turtle-eval-lists-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleEvalLists05 [

	self runTestNamed: 'turtle-eval-lists-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleEvalLists06 [

	self runTestNamed: 'turtle-eval-lists-06'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleEvalStruct01 [

	self runTestNamed: 'turtle-eval-struct-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleEvalStruct02 [

	self runTestNamed: 'turtle-eval-struct-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm01 [

	self runTestNamed: 'turtle-subm-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm02 [

	self runTestNamed: 'turtle-subm-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm03 [

	self runTestNamed: 'turtle-subm-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm04 [

	self runTestNamed: 'turtle-subm-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm05 [

	self runTestNamed: 'turtle-subm-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm06 [

	self runTestNamed: 'turtle-subm-06'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm07 [

	self runTestNamed: 'turtle-subm-07'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm08 [

	self runTestNamed: 'turtle-subm-08'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm09 [

	self runTestNamed: 'turtle-subm-09'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm10 [

	self runTestNamed: 'turtle-subm-10'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm11 [

	self runTestNamed: 'turtle-subm-11'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm12 [

	self runTestNamed: 'turtle-subm-12'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm13 [

	self runTestNamed: 'turtle-subm-13'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm14 [

	self runTestNamed: 'turtle-subm-14'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm15 [

	self runTestNamed: 'turtle-subm-15'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm16 [

	self runTestNamed: 'turtle-subm-16'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm17 [

	self runTestNamed: 'turtle-subm-17'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm18 [

	self runTestNamed: 'turtle-subm-18'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm19 [

	self runTestNamed: 'turtle-subm-19'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm20 [

	self runTestNamed: 'turtle-subm-20'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm21 [

	self runTestNamed: 'turtle-subm-21'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm22 [

	self runTestNamed: 'turtle-subm-22'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm23 [

	self runTestNamed: 'turtle-subm-23'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm24 [

	self runTestNamed: 'turtle-subm-24'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm25 [

	self runTestNamed: 'turtle-subm-25'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm26 [

	self runTestNamed: 'turtle-subm-26'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSubm27 [

	self runTestNamed: 'turtle-subm-27'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadBase01 [

	self runTestNamed: 'turtle-syntax-bad-base-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadBase02 [

	self runTestNamed: 'turtle-syntax-bad-base-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadBase03 [

	self runTestNamed: 'turtle-syntax-bad-base-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadBlankLabelDotEnd [

	self runTestNamed: 'turtle-syntax-bad-blank-label-dot-end'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadBnode01 [

	self runTestNamed: 'turtle-syntax-bad-bnode-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadBnode02 [

	self runTestNamed: 'turtle-syntax-bad-bnode-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadEsc01 [

	self runTestNamed: 'turtle-syntax-bad-esc-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadEsc02 [

	self runTestNamed: 'turtle-syntax-bad-esc-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadEsc03 [

	self runTestNamed: 'turtle-syntax-bad-esc-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadEsc04 [

	self runTestNamed: 'turtle-syntax-bad-esc-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadKw01 [

	self runTestNamed: 'turtle-syntax-bad-kw-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadKw02 [

	self runTestNamed: 'turtle-syntax-bad-kw-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadKw03 [

	self runTestNamed: 'turtle-syntax-bad-kw-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadKw04 [

	self runTestNamed: 'turtle-syntax-bad-kw-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadKw05 [

	self runTestNamed: 'turtle-syntax-bad-kw-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadLITERAL2WithLangtagAndDatatype [

	self runTestNamed: 'turtle-syntax-bad-LITERAL2_with_langtag_and_datatype'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadLang01 [

	self runTestNamed: 'turtle-syntax-bad-lang-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadLnDashStart [

	self runTestNamed: 'turtle-syntax-bad-ln-dash-start'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadLnEscape [

	self runTestNamed: 'turtle-syntax-bad-ln-escape'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadLnEscapeStart [

	self runTestNamed: 'turtle-syntax-bad-ln-escape-start'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadMissingNsDotEnd [

	self runTestNamed: 'turtle-syntax-bad-missing-ns-dot-end'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadMissingNsDotStart [

	self runTestNamed: 'turtle-syntax-bad-missing-ns-dot-start'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadN3Extras01 [

	self runTestNamed: 'turtle-syntax-bad-n3-extras-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadN3Extras02 [

	self runTestNamed: 'turtle-syntax-bad-n3-extras-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadN3Extras03 [

	self runTestNamed: 'turtle-syntax-bad-n3-extras-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadN3Extras04 [

	self runTestNamed: 'turtle-syntax-bad-n3-extras-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadN3Extras05 [

	self runTestNamed: 'turtle-syntax-bad-n3-extras-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadN3Extras06 [

	self runTestNamed: 'turtle-syntax-bad-n3-extras-06'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadN3Extras07 [

	self runTestNamed: 'turtle-syntax-bad-n3-extras-07'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadN3Extras08 [

	self runTestNamed: 'turtle-syntax-bad-n3-extras-08'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadN3Extras09 [

	self runTestNamed: 'turtle-syntax-bad-n3-extras-09'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadN3Extras10 [

	self runTestNamed: 'turtle-syntax-bad-n3-extras-10'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadN3Extras11 [

	self runTestNamed: 'turtle-syntax-bad-n3-extras-11'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadN3Extras12 [

	self runTestNamed: 'turtle-syntax-bad-n3-extras-12'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadN3Extras13 [

	self runTestNamed: 'turtle-syntax-bad-n3-extras-13'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNsDotEnd [

	self runTestNamed: 'turtle-syntax-bad-ns-dot-end'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNsDotStart [

	self runTestNamed: 'turtle-syntax-bad-ns-dot-start'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNum01 [

	self runTestNamed: 'turtle-syntax-bad-num-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNum02 [

	self runTestNamed: 'turtle-syntax-bad-num-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNum03 [

	self runTestNamed: 'turtle-syntax-bad-num-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNum04 [

	self runTestNamed: 'turtle-syntax-bad-num-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNum05 [

	self runTestNamed: 'turtle-syntax-bad-num-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNumberDotInAnon [

	self runTestNamed: 'turtle-syntax-bad-number-dot-in-anon'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNumericEscape01 [

	self runTestNamed: 'turtle-syntax-bad-numeric-escape-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNumericEscape02 [

	self runTestNamed: 'turtle-syntax-bad-numeric-escape-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNumericEscape03 [

	self runTestNamed: 'turtle-syntax-bad-numeric-escape-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNumericEscape04 [

	self runTestNamed: 'turtle-syntax-bad-numeric-escape-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNumericEscape05 [

	self runTestNamed: 'turtle-syntax-bad-numeric-escape-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNumericEscape06 [

	self runTestNamed: 'turtle-syntax-bad-numeric-escape-06'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNumericEscape07 [

	self runTestNamed: 'turtle-syntax-bad-numeric-escape-07'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNumericEscape08 [

	self runTestNamed: 'turtle-syntax-bad-numeric-escape-08'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNumericEscape09 [

	self runTestNamed: 'turtle-syntax-bad-numeric-escape-09'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadNumericEscape10 [

	self runTestNamed: 'turtle-syntax-bad-numeric-escape-10'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadPname01 [

	self runTestNamed: 'turtle-syntax-bad-pname-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadPname02 [

	self runTestNamed: 'turtle-syntax-bad-pname-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadPname03 [

	self runTestNamed: 'turtle-syntax-bad-pname-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadPrefix01 [

	self runTestNamed: 'turtle-syntax-bad-prefix-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadPrefix02 [

	self runTestNamed: 'turtle-syntax-bad-prefix-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadPrefix03 [

	self runTestNamed: 'turtle-syntax-bad-prefix-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadPrefix04 [

	self runTestNamed: 'turtle-syntax-bad-prefix-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadPrefix05 [

	self runTestNamed: 'turtle-syntax-bad-prefix-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadString01 [

	self runTestNamed: 'turtle-syntax-bad-string-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadString02 [

	self runTestNamed: 'turtle-syntax-bad-string-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadString03 [

	self runTestNamed: 'turtle-syntax-bad-string-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadString04 [

	self runTestNamed: 'turtle-syntax-bad-string-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadString05 [

	self runTestNamed: 'turtle-syntax-bad-string-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadString06 [

	self runTestNamed: 'turtle-syntax-bad-string-06'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadString07 [

	self runTestNamed: 'turtle-syntax-bad-string-07'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct01 [

	self runTestNamed: 'turtle-syntax-bad-struct-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct02 [

	self runTestNamed: 'turtle-syntax-bad-struct-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct03 [

	self runTestNamed: 'turtle-syntax-bad-struct-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct04 [

	self runTestNamed: 'turtle-syntax-bad-struct-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct05 [

	self runTestNamed: 'turtle-syntax-bad-struct-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct06 [

	self runTestNamed: 'turtle-syntax-bad-struct-06'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct07 [

	self runTestNamed: 'turtle-syntax-bad-struct-07'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct08 [

	self runTestNamed: 'turtle-syntax-bad-struct-08'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct09 [

	self runTestNamed: 'turtle-syntax-bad-struct-09'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct10 [

	self runTestNamed: 'turtle-syntax-bad-struct-10'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct11 [

	self runTestNamed: 'turtle-syntax-bad-struct-11'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct12 [

	self runTestNamed: 'turtle-syntax-bad-struct-12'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct13 [

	self runTestNamed: 'turtle-syntax-bad-struct-13'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct14 [

	self runTestNamed: 'turtle-syntax-bad-struct-14'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct15 [

	self runTestNamed: 'turtle-syntax-bad-struct-15'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct16 [

	self runTestNamed: 'turtle-syntax-bad-struct-16'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadStruct17 [

	self runTestNamed: 'turtle-syntax-bad-struct-17'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadUri01 [

	self runTestNamed: 'turtle-syntax-bad-uri-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadUri02 [

	self runTestNamed: 'turtle-syntax-bad-uri-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadUri03 [

	self runTestNamed: 'turtle-syntax-bad-uri-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadUri04 [

	self runTestNamed: 'turtle-syntax-bad-uri-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadUri05 [

	self runTestNamed: 'turtle-syntax-bad-uri-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadUriEscape01 [

	self runTestNamed: 'turtle-syntax-bad-uri-escape-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadUriEscape02 [

	self runTestNamed: 'turtle-syntax-bad-uri-escape-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadUriEscape03 [

	self runTestNamed: 'turtle-syntax-bad-uri-escape-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBadUriEscape04 [

	self runTestNamed: 'turtle-syntax-bad-uri-escape-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBase01 [

	self runTestNamed: 'turtle-syntax-base-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBase02 [

	self runTestNamed: 'turtle-syntax-base-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBase03 [

	self runTestNamed: 'turtle-syntax-base-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBase04 [

	self runTestNamed: 'turtle-syntax-base-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBlankLabel [

	self runTestNamed: 'turtle-syntax-blank-label'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBnode01 [

	self runTestNamed: 'turtle-syntax-bnode-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBnode02 [

	self runTestNamed: 'turtle-syntax-bnode-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBnode03 [

	self runTestNamed: 'turtle-syntax-bnode-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBnode04 [

	self runTestNamed: 'turtle-syntax-bnode-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBnode05 [

	self runTestNamed: 'turtle-syntax-bnode-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBnode06 [

	self runTestNamed: 'turtle-syntax-bnode-06'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBnode07 [

	self runTestNamed: 'turtle-syntax-bnode-07'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBnode08 [

	self runTestNamed: 'turtle-syntax-bnode-08'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBnode09 [

	self runTestNamed: 'turtle-syntax-bnode-09'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxBnode10 [

	self runTestNamed: 'turtle-syntax-bnode-10'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxDatatypes01 [

	self runTestNamed: 'turtle-syntax-datatypes-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxDatatypes02 [

	self runTestNamed: 'turtle-syntax-datatypes-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxFile01 [

	self runTestNamed: 'turtle-syntax-file-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxFile02 [

	self runTestNamed: 'turtle-syntax-file-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxFile03 [

	self runTestNamed: 'turtle-syntax-file-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxKw01 [

	self runTestNamed: 'turtle-syntax-kw-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxKw02 [

	self runTestNamed: 'turtle-syntax-kw-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxKw03 [

	self runTestNamed: 'turtle-syntax-kw-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxLnColons [

	self runTestNamed: 'turtle-syntax-ln-colons'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxLnDots [

	self runTestNamed: 'turtle-syntax-ln-dots'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxNsDots [

	self runTestNamed: 'turtle-syntax-ns-dots'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxNumber01 [

	self runTestNamed: 'turtle-syntax-number-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxNumber02 [

	self runTestNamed: 'turtle-syntax-number-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxNumber03 [

	self runTestNamed: 'turtle-syntax-number-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxNumber04 [

	self runTestNamed: 'turtle-syntax-number-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxNumber05 [

	self runTestNamed: 'turtle-syntax-number-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxNumber06 [

	self runTestNamed: 'turtle-syntax-number-06'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxNumber07 [

	self runTestNamed: 'turtle-syntax-number-07'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxNumber08 [

	self runTestNamed: 'turtle-syntax-number-08'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxNumber09 [

	self runTestNamed: 'turtle-syntax-number-09'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxNumber10 [

	self runTestNamed: 'turtle-syntax-number-10'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxNumber11 [

	self runTestNamed: 'turtle-syntax-number-11'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxNumber12 [

	self runTestNamed: 'turtle-syntax-number-12'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxNumber13 [

	self runTestNamed: 'turtle-syntax-number-13'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxPnameEsc01 [

	self runTestNamed: 'turtle-syntax-pname-esc-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxPnameEsc02 [

	self runTestNamed: 'turtle-syntax-pname-esc-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxPnameEsc03 [

	self runTestNamed: 'turtle-syntax-pname-esc-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxPrefix01 [

	self runTestNamed: 'turtle-syntax-prefix-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxPrefix02 [

	self runTestNamed: 'turtle-syntax-prefix-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxPrefix03 [

	self runTestNamed: 'turtle-syntax-prefix-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxPrefix04 [

	self runTestNamed: 'turtle-syntax-prefix-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxPrefix05 [

	self runTestNamed: 'turtle-syntax-prefix-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxPrefix06 [

	self runTestNamed: 'turtle-syntax-prefix-06'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxPrefix07 [

	self runTestNamed: 'turtle-syntax-prefix-07'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxPrefix08 [

	self runTestNamed: 'turtle-syntax-prefix-08'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxPrefix09 [

	self runTestNamed: 'turtle-syntax-prefix-09'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxStrEsc01 [

	self runTestNamed: 'turtle-syntax-str-esc-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxStrEsc02 [

	self runTestNamed: 'turtle-syntax-str-esc-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxStrEsc03 [

	self runTestNamed: 'turtle-syntax-str-esc-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxString01 [

	self runTestNamed: 'turtle-syntax-string-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxString02 [

	self runTestNamed: 'turtle-syntax-string-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxString03 [

	self runTestNamed: 'turtle-syntax-string-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxString04 [

	self runTestNamed: 'turtle-syntax-string-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxString05 [

	self runTestNamed: 'turtle-syntax-string-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxString06 [

	self runTestNamed: 'turtle-syntax-string-06'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxString07 [

	self runTestNamed: 'turtle-syntax-string-07'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxString08 [

	self runTestNamed: 'turtle-syntax-string-08'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxString09 [

	self runTestNamed: 'turtle-syntax-string-09'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxString10 [

	self runTestNamed: 'turtle-syntax-string-10'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxString11 [

	self runTestNamed: 'turtle-syntax-string-11'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxStruct01 [

	self runTestNamed: 'turtle-syntax-struct-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxStruct02 [

	self runTestNamed: 'turtle-syntax-struct-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxStruct03 [

	self runTestNamed: 'turtle-syntax-struct-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxStruct04 [

	self runTestNamed: 'turtle-syntax-struct-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxStruct05 [

	self runTestNamed: 'turtle-syntax-struct-05'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxUri01 [

	self runTestNamed: 'turtle-syntax-uri-01'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxUri02 [

	self runTestNamed: 'turtle-syntax-uri-02'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxUri03 [

	self runTestNamed: 'turtle-syntax-uri-03'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTurtleSyntaxUri04 [

	self runTestNamed: 'turtle-syntax-uri-04'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testTwoLITERALLONG2s [

	self runTestNamed: 'two_LITERAL_LONG2s'
]

{ #category : 'generated tests' }
LDTurtleW3cTest >> testUnderscoreInLocalName [

	self runTestNamed: 'underscore_in_localName'
]
