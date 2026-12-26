"
I am one suite of the W3C for the formats of RDF 1.1. LDTestGenerator wrote my test methods from the manifest.
"
Class {
	#name : 'LDTriGW3cTest',
	#superclass : 'LDRdfW3cTest',
	#category : 'RDF-Conformance-Tests-Formats',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Formats'
}

{ #category : 'accessing' }
LDTriGW3cTest class >> manifestPath [

	^ 'rdf-tests/rdf/rdf11/rdf-trig/manifest.ttl'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testAlternatingBnodeGraphs [

	self runTestNamed: 'alternating_bnode_graphs'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testAlternatingIriGraphs [

	self runTestNamed: 'alternating_iri_graphs'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testAnonymousBlankNodeGraph [

	self runTestNamed: 'anonymous_blank_node_graph'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testAnonymousBlankNodeObject [

	self runTestNamed: 'anonymous_blank_node_object'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testAnonymousBlankNodeSubject [

	self runTestNamed: 'anonymous_blank_node_subject'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testBarewordAPredicate [

	self runTestNamed: 'bareword_a_predicate'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testBarewordDecimal [

	self runTestNamed: 'bareword_decimal'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testBarewordDouble [

	self runTestNamed: 'bareword_double'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testBarewordInteger [

	self runTestNamed: 'bareword_integer'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testBlankNodePropertyListAsObject [

	self runTestNamed: 'blankNodePropertyList_as_object'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testBlankNodePropertyListAsObjectContainingObjectList [

	self runTestNamed: 'blankNodePropertyList_as_object_containing_objectList'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testBlankNodePropertyListAsObjectContainingObjectListOfTwoObjects [

	self runTestNamed: 'blankNodePropertyList_as_object_containing_objectList_of_two_objects'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testBlankNodePropertyListAsSubject [

	self runTestNamed: 'blankNodePropertyList_as_subject'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testBlankNodePropertyListContainingCollection [

	self runTestNamed: 'blankNodePropertyList_containing_collection'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testBlankNodePropertyListWithMultipleTriples [

	self runTestNamed: 'blankNodePropertyList_with_multiple_triples'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testCollectionObject [

	self runTestNamed: 'collection_object'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testCollectionSubject [

	self runTestNamed: 'collection_subject'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testCommentFollowingLocalName [

	self runTestNamed: 'comment_following_localName'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testCommentFollowingPNAMENS [

	self runTestNamed: 'comment_following_PNAME_NS'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testDefaultNamespaceIRI [

	self runTestNamed: 'default_namespace_IRI'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testDoubleLowerCaseE [

	self runTestNamed: 'double_lower_case_e'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testEmptyCollection [

	self runTestNamed: 'empty_collection'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testFirst [

	self runTestNamed: 'first'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testHYPHENMINUSInLocalName [

	self runTestNamed: 'HYPHEN_MINUS_in_localName'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testIRIREFDatatype [

	self runTestNamed: 'IRIREF_datatype'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testIRIResolution01 [

	self runTestNamed: 'IRI-resolution-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testIRIResolution02 [

	self runTestNamed: 'IRI-resolution-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testIRIResolution07 [

	self runTestNamed: 'IRI-resolution-07'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testIRIResolution08 [

	self runTestNamed: 'IRI-resolution-08'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testIRISubject [

	self runTestNamed: 'IRI_subject'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testIRIWithAllPunctuation [

	self runTestNamed: 'IRI_with_all_punctuation'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testIRIWithEightDigitNumericEscape [

	self runTestNamed: 'IRI_with_eight_digit_numeric_escape'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testIRIWithFourDigitNumericEscape [

	self runTestNamed: 'IRI_with_four_digit_numeric_escape'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERAL1 [

	self runTestNamed: 'LITERAL1'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERAL1AllControls [

	self runTestNamed: 'LITERAL1_all_controls'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERAL1AllPunctuation [

	self runTestNamed: 'LITERAL1_all_punctuation'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERAL1AsciiBoundaries [

	self runTestNamed: 'LITERAL1_ascii_boundaries'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERAL1WithUTF8Boundaries [

	self runTestNamed: 'LITERAL1_with_UTF8_boundaries'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERAL2 [

	self runTestNamed: 'LITERAL2'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERAL2AsciiBoundaries [

	self runTestNamed: 'LITERAL2_ascii_boundaries'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERAL2WithUTF8Boundaries [

	self runTestNamed: 'LITERAL2_with_UTF8_boundaries'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERALLONG1 [

	self runTestNamed: 'LITERAL_LONG1'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERALLONG1AsciiBoundaries [

	self runTestNamed: 'LITERAL_LONG1_ascii_boundaries'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERALLONG1With1Squote [

	self runTestNamed: 'LITERAL_LONG1_with_1_squote'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERALLONG1With2Squotes [

	self runTestNamed: 'LITERAL_LONG1_with_2_squotes'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERALLONG1WithUTF8Boundaries [

	self runTestNamed: 'LITERAL_LONG1_with_UTF8_boundaries'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERALLONG2 [

	self runTestNamed: 'LITERAL_LONG2'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERALLONG2AsciiBoundaries [

	self runTestNamed: 'LITERAL_LONG2_ascii_boundaries'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERALLONG2With1Squote [

	self runTestNamed: 'LITERAL_LONG2_with_1_squote'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERALLONG2With2Squotes [

	self runTestNamed: 'LITERAL_LONG2_with_2_squotes'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERALLONG2WithREVERSESOLIDUS [

	self runTestNamed: 'LITERAL_LONG2_with_REVERSE_SOLIDUS'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLITERALLONG2WithUTF8Boundaries [

	self runTestNamed: 'LITERAL_LONG2_with_UTF8_boundaries'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLabeledBlankNodeGraph [

	self runTestNamed: 'labeled_blank_node_graph'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLabeledBlankNodeObject [

	self runTestNamed: 'labeled_blank_node_object'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLabeledBlankNodeSubject [

	self runTestNamed: 'labeled_blank_node_subject'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLabeledBlankNodeWithLeadingDigit [

	self runTestNamed: 'labeled_blank_node_with_leading_digit'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLabeledBlankNodeWithLeadingUnderscore [

	self runTestNamed: 'labeled_blank_node_with_leading_underscore'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLabeledBlankNodeWithNonLeadingExtras [

	self runTestNamed: 'labeled_blank_node_with_non_leading_extras'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLabeledBlankNodeWithPNCHARSBASECharacterBoundaries [

	self runTestNamed: 'labeled_blank_node_with_PN_CHARS_BASE_character_boundaries'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLangtaggedLONG [

	self runTestNamed: 'langtagged_LONG'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLangtaggedLONGWithSubtag [

	self runTestNamed: 'langtagged_LONG_with_subtag'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLangtaggedNonLONG [

	self runTestNamed: 'langtagged_non_LONG'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLantagWithSubtag [

	self runTestNamed: 'lantag_with_subtag'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLast [

	self runTestNamed: 'last'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralFalse [

	self runTestNamed: 'literal_false'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralTrue [

	self runTestNamed: 'literal_true'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralWithBACKSPACE [

	self runTestNamed: 'literal_with_BACKSPACE'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralWithCARRIAGERETURN [

	self runTestNamed: 'literal_with_CARRIAGE_RETURN'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralWithCHARACTERTABULATION [

	self runTestNamed: 'literal_with_CHARACTER_TABULATION'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralWithEscapedBACKSPACE [

	self runTestNamed: 'literal_with_escaped_BACKSPACE'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralWithEscapedCARRIAGERETURN [

	self runTestNamed: 'literal_with_escaped_CARRIAGE_RETURN'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralWithEscapedCHARACTERTABULATION [

	self runTestNamed: 'literal_with_escaped_CHARACTER_TABULATION'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralWithEscapedFORMFEED [

	self runTestNamed: 'literal_with_escaped_FORM_FEED'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralWithEscapedLINEFEED [

	self runTestNamed: 'literal_with_escaped_LINE_FEED'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralWithFORMFEED [

	self runTestNamed: 'literal_with_FORM_FEED'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralWithLINEFEED [

	self runTestNamed: 'literal_with_LINE_FEED'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralWithNumericEscape4 [

	self runTestNamed: 'literal_with_numeric_escape4'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralWithNumericEscape8 [

	self runTestNamed: 'literal_with_numeric_escape8'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLiteralWithREVERSESOLIDUS [

	self runTestNamed: 'literal_with_REVERSE_SOLIDUS'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLocalNameWithAssignedNfcBmpPNCHARSBASECharacterBoundaries [

	self runTestNamed: 'localName_with_assigned_nfc_bmp_PN_CHARS_BASE_character_boundaries'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLocalNameWithAssignedNfcPNCHARSBASECharacterBoundaries [

	self runTestNamed: 'localName_with_assigned_nfc_PN_CHARS_BASE_character_boundaries'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLocalNameWithLeadingDigit [

	self runTestNamed: 'localName_with_leading_digit'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLocalNameWithLeadingUnderscore [

	self runTestNamed: 'localName_with_leading_underscore'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLocalNameWithNfcPNCHARSBASECharacterBoundaries [

	self runTestNamed: 'localName_with_nfc_PN_CHARS_BASE_character_boundaries'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLocalNameWithNonLeadingExtras [

	self runTestNamed: 'localName_with_non_leading_extras'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testLocalnameWithCOLON [

	self runTestNamed: 'localname_with_COLON'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testNegativeNumeric [

	self runTestNamed: 'negative_numeric'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testNestedBlankNodePropertyLists [

	self runTestNamed: 'nested_blankNodePropertyLists'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testNestedCollection [

	self runTestNamed: 'nested_collection'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testNumberSignFollowingLocalName [

	self runTestNamed: 'number_sign_following_localName'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testNumberSignFollowingPNAMENS [

	self runTestNamed: 'number_sign_following_PNAME_NS'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testNumericWithLeading0 [

	self runTestNamed: 'numeric_with_leading_0'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testObjectListWithTwoObjects [

	self runTestNamed: 'objectList_with_two_objects'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testOldStyleBase [

	self runTestNamed: 'old_style_base'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testOldStylePrefix [

	self runTestNamed: 'old_style_prefix'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testPercentEscapedLocalName [

	self runTestNamed: 'percent_escaped_localName'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testPositiveNumeric [

	self runTestNamed: 'positive_numeric'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testPredicateObjectListWithBlankNodePropertyListAsObject [

	self runTestNamed: 'predicateObjectList_with_blankNodePropertyList_as_object'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testPredicateObjectListWithTwoObjectLists [

	self runTestNamed: 'predicateObjectList_with_two_objectLists'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testPrefixOnlyIRI [

	self runTestNamed: 'prefix_only_IRI'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testPrefixReassignedAndUsed [

	self runTestNamed: 'prefix_reassigned_and_used'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testPrefixWithNonLeadingExtras [

	self runTestNamed: 'prefix_with_non_leading_extras'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testPrefixWithPNCHARSBASECharacterBoundaries [

	self runTestNamed: 'prefix_with_PN_CHARS_BASE_character_boundaries'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testPrefixedIRIObject [

	self runTestNamed: 'prefixed_IRI_object'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testPrefixedIRIPredicate [

	self runTestNamed: 'prefixed_IRI_predicate'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testPrefixedNameDatatype [

	self runTestNamed: 'prefixed_name_datatype'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testRepeatedSemisAtEnd [

	self runTestNamed: 'repeated_semis_at_end'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testRepeatedSemisNotAtEnd [

	self runTestNamed: 'repeated_semis_not_at_end'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testReservedEscapedLocalName [

	self runTestNamed: 'reserved_escaped_localName'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testSPARQLStyleBase [

	self runTestNamed: 'SPARQL_style_base'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testSPARQLStylePrefix [

	self runTestNamed: 'SPARQL_style_prefix'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testSoleBlankNodePropertyList [

	self runTestNamed: 'sole_blankNodePropertyList'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigBnodeplistGraph01 [

	self runTestNamed: 'trig-bnodeplist-graph-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigCollectionGraph01 [

	self runTestNamed: 'trig-collection-graph-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigCollectionGraph02 [

	self runTestNamed: 'trig-collection-graph-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigEvalStruct01 [

	self runTestNamed: 'trig-eval-struct-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigEvalStruct02 [

	self runTestNamed: 'trig-eval-struct-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigGraphBad01 [

	self runTestNamed: 'trig-graph-bad-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigGraphBad02 [

	self runTestNamed: 'trig-graph-bad-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigGraphBad03 [

	self runTestNamed: 'trig-graph-bad-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigGraphBad04 [

	self runTestNamed: 'trig-graph-bad-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigGraphBad05 [

	self runTestNamed: 'trig-graph-bad-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigGraphBad06 [

	self runTestNamed: 'trig-graph-bad-06'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigGraphBad07 [

	self runTestNamed: 'trig-graph-bad-07'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigGraphBad08 [

	self runTestNamed: 'trig-graph-bad-08'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigGraphBad09 [

	self runTestNamed: 'trig-graph-bad-09'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigGraphBad10 [

	self runTestNamed: 'trig-graph-bad-10'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigGraphBad11 [

	self runTestNamed: 'trig-graph-bad-11'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigKwGraph01 [

	self runTestNamed: 'trig-kw-graph-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigKwGraph02 [

	self runTestNamed: 'trig-kw-graph-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigKwGraph03 [

	self runTestNamed: 'trig-kw-graph-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigKwGraph04 [

	self runTestNamed: 'trig-kw-graph-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigKwGraph05 [

	self runTestNamed: 'trig-kw-graph-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigKwGraph06 [

	self runTestNamed: 'trig-kw-graph-06'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigKwGraph07 [

	self runTestNamed: 'trig-kw-graph-07'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigKwGraph08 [

	self runTestNamed: 'trig-kw-graph-08'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigKwGraph09 [

	self runTestNamed: 'trig-kw-graph-09'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigKwGraph10 [

	self runTestNamed: 'trig-kw-graph-10'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigKwGraph11 [

	self runTestNamed: 'trig-kw-graph-11'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm01 [

	self runTestNamed: 'trig-subm-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm02 [

	self runTestNamed: 'trig-subm-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm03 [

	self runTestNamed: 'trig-subm-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm04 [

	self runTestNamed: 'trig-subm-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm05 [

	self runTestNamed: 'trig-subm-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm06 [

	self runTestNamed: 'trig-subm-06'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm07 [

	self runTestNamed: 'trig-subm-07'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm08 [

	self runTestNamed: 'trig-subm-08'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm09 [

	self runTestNamed: 'trig-subm-09'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm10 [

	self runTestNamed: 'trig-subm-10'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm11 [

	self runTestNamed: 'trig-subm-11'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm12 [

	self runTestNamed: 'trig-subm-12'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm13 [

	self runTestNamed: 'trig-subm-13'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm14 [

	self runTestNamed: 'trig-subm-14'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm15 [

	self runTestNamed: 'trig-subm-15'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm16 [

	self runTestNamed: 'trig-subm-16'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm17 [

	self runTestNamed: 'trig-subm-17'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm18 [

	self runTestNamed: 'trig-subm-18'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm19 [

	self runTestNamed: 'trig-subm-19'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm20 [

	self runTestNamed: 'trig-subm-20'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm21 [

	self runTestNamed: 'trig-subm-21'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm22 [

	self runTestNamed: 'trig-subm-22'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm23 [

	self runTestNamed: 'trig-subm-23'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm24 [

	self runTestNamed: 'trig-subm-24'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm25 [

	self runTestNamed: 'trig-subm-25'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm26 [

	self runTestNamed: 'trig-subm-26'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSubm27 [

	self runTestNamed: 'trig-subm-27'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadBase01 [

	self runTestNamed: 'trig-syntax-bad-base-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadBase02 [

	self runTestNamed: 'trig-syntax-bad-base-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadBase03 [

	self runTestNamed: 'trig-syntax-bad-base-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadBase04 [

	self runTestNamed: 'trig-syntax-bad-base-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadBase05 [

	self runTestNamed: 'trig-syntax-bad-base-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadBlankLabelDotEnd [

	self runTestNamed: 'trig-syntax-bad-blank-label-dot-end'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadBnode01 [

	self runTestNamed: 'trig-syntax-bad-bnode-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadBnode02 [

	self runTestNamed: 'trig-syntax-bad-bnode-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadEsc01 [

	self runTestNamed: 'trig-syntax-bad-esc-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadEsc02 [

	self runTestNamed: 'trig-syntax-bad-esc-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadEsc03 [

	self runTestNamed: 'trig-syntax-bad-esc-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadEsc04 [

	self runTestNamed: 'trig-syntax-bad-esc-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadKw01 [

	self runTestNamed: 'trig-syntax-bad-kw-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadKw02 [

	self runTestNamed: 'trig-syntax-bad-kw-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadKw03 [

	self runTestNamed: 'trig-syntax-bad-kw-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadKw04 [

	self runTestNamed: 'trig-syntax-bad-kw-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadKw05 [

	self runTestNamed: 'trig-syntax-bad-kw-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadLITERAL2WithLangtagAndDatatype [

	self runTestNamed: 'trig-syntax-bad-LITERAL2_with_langtag_and_datatype'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadLang01 [

	self runTestNamed: 'trig-syntax-bad-lang-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadList01 [

	self runTestNamed: 'trig-syntax-bad-list-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadList02 [

	self runTestNamed: 'trig-syntax-bad-list-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadList03 [

	self runTestNamed: 'trig-syntax-bad-list-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadList04 [

	self runTestNamed: 'trig-syntax-bad-list-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadLnDashStart [

	self runTestNamed: 'trig-syntax-bad-ln-dash-start'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadLnEscape [

	self runTestNamed: 'trig-syntax-bad-ln-escape'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadLnEscapeStart [

	self runTestNamed: 'trig-syntax-bad-ln-escape-start'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadMissingNsDotEnd [

	self runTestNamed: 'trig-syntax-bad-missing-ns-dot-end'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadMissingNsDotStart [

	self runTestNamed: 'trig-syntax-bad-missing-ns-dot-start'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadN3Extras01 [

	self runTestNamed: 'trig-syntax-bad-n3-extras-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadN3Extras02 [

	self runTestNamed: 'trig-syntax-bad-n3-extras-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadN3Extras03 [

	self runTestNamed: 'trig-syntax-bad-n3-extras-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadN3Extras04 [

	self runTestNamed: 'trig-syntax-bad-n3-extras-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadN3Extras05 [

	self runTestNamed: 'trig-syntax-bad-n3-extras-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadN3Extras06 [

	self runTestNamed: 'trig-syntax-bad-n3-extras-06'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadN3Extras07 [

	self runTestNamed: 'trig-syntax-bad-n3-extras-07'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadN3Extras08 [

	self runTestNamed: 'trig-syntax-bad-n3-extras-08'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadN3Extras09 [

	self runTestNamed: 'trig-syntax-bad-n3-extras-09'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadN3Extras10 [

	self runTestNamed: 'trig-syntax-bad-n3-extras-10'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadN3Extras11 [

	self runTestNamed: 'trig-syntax-bad-n3-extras-11'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadN3Extras12 [

	self runTestNamed: 'trig-syntax-bad-n3-extras-12'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadN3Extras13 [

	self runTestNamed: 'trig-syntax-bad-n3-extras-13'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNsDotEnd [

	self runTestNamed: 'trig-syntax-bad-ns-dot-end'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNsDotStart [

	self runTestNamed: 'trig-syntax-bad-ns-dot-start'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNum01 [

	self runTestNamed: 'trig-syntax-bad-num-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNum02 [

	self runTestNamed: 'trig-syntax-bad-num-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNum03 [

	self runTestNamed: 'trig-syntax-bad-num-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNum04 [

	self runTestNamed: 'trig-syntax-bad-num-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNum05 [

	self runTestNamed: 'trig-syntax-bad-num-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNumberDotInAnon [

	self runTestNamed: 'trig-syntax-bad-number-dot-in-anon'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNumericEscape01 [

	self runTestNamed: 'trig-syntax-bad-numeric-escape-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNumericEscape02 [

	self runTestNamed: 'trig-syntax-bad-numeric-escape-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNumericEscape03 [

	self runTestNamed: 'trig-syntax-bad-numeric-escape-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNumericEscape04 [

	self runTestNamed: 'trig-syntax-bad-numeric-escape-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNumericEscape05 [

	self runTestNamed: 'trig-syntax-bad-numeric-escape-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNumericEscape06 [

	self runTestNamed: 'trig-syntax-bad-numeric-escape-06'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNumericEscape07 [

	self runTestNamed: 'trig-syntax-bad-numeric-escape-07'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNumericEscape08 [

	self runTestNamed: 'trig-syntax-bad-numeric-escape-08'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNumericEscape09 [

	self runTestNamed: 'trig-syntax-bad-numeric-escape-09'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadNumericEscape10 [

	self runTestNamed: 'trig-syntax-bad-numeric-escape-10'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadPname01 [

	self runTestNamed: 'trig-syntax-bad-pname-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadPname02 [

	self runTestNamed: 'trig-syntax-bad-pname-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadPname03 [

	self runTestNamed: 'trig-syntax-bad-pname-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadPrefix01 [

	self runTestNamed: 'trig-syntax-bad-prefix-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadPrefix02 [

	self runTestNamed: 'trig-syntax-bad-prefix-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadPrefix03 [

	self runTestNamed: 'trig-syntax-bad-prefix-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadPrefix04 [

	self runTestNamed: 'trig-syntax-bad-prefix-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadPrefix05 [

	self runTestNamed: 'trig-syntax-bad-prefix-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadPrefix06 [

	self runTestNamed: 'trig-syntax-bad-prefix-06'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadPrefix07 [

	self runTestNamed: 'trig-syntax-bad-prefix-07'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadString01 [

	self runTestNamed: 'trig-syntax-bad-string-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadString02 [

	self runTestNamed: 'trig-syntax-bad-string-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadString03 [

	self runTestNamed: 'trig-syntax-bad-string-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadString04 [

	self runTestNamed: 'trig-syntax-bad-string-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadString05 [

	self runTestNamed: 'trig-syntax-bad-string-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadString06 [

	self runTestNamed: 'trig-syntax-bad-string-06'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadString07 [

	self runTestNamed: 'trig-syntax-bad-string-07'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadStruct02 [

	self runTestNamed: 'trig-syntax-bad-struct-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadStruct03 [

	self runTestNamed: 'trig-syntax-bad-struct-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadStruct04 [

	self runTestNamed: 'trig-syntax-bad-struct-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadStruct05 [

	self runTestNamed: 'trig-syntax-bad-struct-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadStruct06 [

	self runTestNamed: 'trig-syntax-bad-struct-06'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadStruct07 [

	self runTestNamed: 'trig-syntax-bad-struct-07'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadStruct09 [

	self runTestNamed: 'trig-syntax-bad-struct-09'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadStruct10 [

	self runTestNamed: 'trig-syntax-bad-struct-10'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadStruct12 [

	self runTestNamed: 'trig-syntax-bad-struct-12'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadStruct13 [

	self runTestNamed: 'trig-syntax-bad-struct-13'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadStruct14 [

	self runTestNamed: 'trig-syntax-bad-struct-14'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadStruct15 [

	self runTestNamed: 'trig-syntax-bad-struct-15'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadStruct16 [

	self runTestNamed: 'trig-syntax-bad-struct-16'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadStruct17 [

	self runTestNamed: 'trig-syntax-bad-struct-17'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadUri01 [

	self runTestNamed: 'trig-syntax-bad-uri-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadUri02 [

	self runTestNamed: 'trig-syntax-bad-uri-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadUri03 [

	self runTestNamed: 'trig-syntax-bad-uri-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadUri04 [

	self runTestNamed: 'trig-syntax-bad-uri-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadUri05 [

	self runTestNamed: 'trig-syntax-bad-uri-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadUriEscape01 [

	self runTestNamed: 'trig-syntax-bad-uri-escape-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadUriEscape02 [

	self runTestNamed: 'trig-syntax-bad-uri-escape-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadUriEscape03 [

	self runTestNamed: 'trig-syntax-bad-uri-escape-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBadUriEscape04 [

	self runTestNamed: 'trig-syntax-bad-uri-escape-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBase01 [

	self runTestNamed: 'trig-syntax-base-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBase02 [

	self runTestNamed: 'trig-syntax-base-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBase03 [

	self runTestNamed: 'trig-syntax-base-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBase04 [

	self runTestNamed: 'trig-syntax-base-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBlankLabel [

	self runTestNamed: 'trig-syntax-blank-label'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBnode01 [

	self runTestNamed: 'trig-syntax-bnode-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBnode02 [

	self runTestNamed: 'trig-syntax-bnode-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBnode03 [

	self runTestNamed: 'trig-syntax-bnode-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBnode04 [

	self runTestNamed: 'trig-syntax-bnode-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBnode05 [

	self runTestNamed: 'trig-syntax-bnode-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBnode06 [

	self runTestNamed: 'trig-syntax-bnode-06'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBnode07 [

	self runTestNamed: 'trig-syntax-bnode-07'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBnode08 [

	self runTestNamed: 'trig-syntax-bnode-08'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBnode09 [

	self runTestNamed: 'trig-syntax-bnode-09'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxBnode10 [

	self runTestNamed: 'trig-syntax-bnode-10'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxDatatypes01 [

	self runTestNamed: 'trig-syntax-datatypes-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxDatatypes02 [

	self runTestNamed: 'trig-syntax-datatypes-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxFile01 [

	self runTestNamed: 'trig-syntax-file-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxFile02 [

	self runTestNamed: 'trig-syntax-file-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxFile03 [

	self runTestNamed: 'trig-syntax-file-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxKw01 [

	self runTestNamed: 'trig-syntax-kw-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxKw02 [

	self runTestNamed: 'trig-syntax-kw-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxKw03 [

	self runTestNamed: 'trig-syntax-kw-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxLists01 [

	self runTestNamed: 'trig-syntax-lists-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxLists02 [

	self runTestNamed: 'trig-syntax-lists-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxLists03 [

	self runTestNamed: 'trig-syntax-lists-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxLists04 [

	self runTestNamed: 'trig-syntax-lists-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxLists05 [

	self runTestNamed: 'trig-syntax-lists-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxLnColons [

	self runTestNamed: 'trig-syntax-ln-colons'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxLnDots [

	self runTestNamed: 'trig-syntax-ln-dots'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxMinimalWhitespace01 [

	self runTestNamed: 'trig-syntax-minimal-whitespace-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxNsDots [

	self runTestNamed: 'trig-syntax-ns-dots'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxNumber01 [

	self runTestNamed: 'trig-syntax-number-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxNumber02 [

	self runTestNamed: 'trig-syntax-number-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxNumber03 [

	self runTestNamed: 'trig-syntax-number-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxNumber04 [

	self runTestNamed: 'trig-syntax-number-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxNumber05 [

	self runTestNamed: 'trig-syntax-number-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxNumber06 [

	self runTestNamed: 'trig-syntax-number-06'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxNumber07 [

	self runTestNamed: 'trig-syntax-number-07'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxNumber08 [

	self runTestNamed: 'trig-syntax-number-08'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxNumber09 [

	self runTestNamed: 'trig-syntax-number-09'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxNumber10 [

	self runTestNamed: 'trig-syntax-number-10'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxNumber11 [

	self runTestNamed: 'trig-syntax-number-11'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxNumber12 [

	self runTestNamed: 'trig-syntax-number-12'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxNumber13 [

	self runTestNamed: 'trig-syntax-number-13'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxPnameEsc01 [

	self runTestNamed: 'trig-syntax-pname-esc-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxPnameEsc02 [

	self runTestNamed: 'trig-syntax-pname-esc-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxPnameEsc03 [

	self runTestNamed: 'trig-syntax-pname-esc-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxPrefix01 [

	self runTestNamed: 'trig-syntax-prefix-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxPrefix02 [

	self runTestNamed: 'trig-syntax-prefix-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxPrefix03 [

	self runTestNamed: 'trig-syntax-prefix-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxPrefix04 [

	self runTestNamed: 'trig-syntax-prefix-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxPrefix05 [

	self runTestNamed: 'trig-syntax-prefix-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxPrefix06 [

	self runTestNamed: 'trig-syntax-prefix-06'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxPrefix07 [

	self runTestNamed: 'trig-syntax-prefix-07'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxPrefix08 [

	self runTestNamed: 'trig-syntax-prefix-08'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxPrefix09 [

	self runTestNamed: 'trig-syntax-prefix-09'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxStrEsc01 [

	self runTestNamed: 'trig-syntax-str-esc-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxStrEsc02 [

	self runTestNamed: 'trig-syntax-str-esc-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxStrEsc03 [

	self runTestNamed: 'trig-syntax-str-esc-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxString01 [

	self runTestNamed: 'trig-syntax-string-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxString02 [

	self runTestNamed: 'trig-syntax-string-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxString03 [

	self runTestNamed: 'trig-syntax-string-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxString04 [

	self runTestNamed: 'trig-syntax-string-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxString05 [

	self runTestNamed: 'trig-syntax-string-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxString06 [

	self runTestNamed: 'trig-syntax-string-06'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxString07 [

	self runTestNamed: 'trig-syntax-string-07'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxString08 [

	self runTestNamed: 'trig-syntax-string-08'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxString09 [

	self runTestNamed: 'trig-syntax-string-09'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxString10 [

	self runTestNamed: 'trig-syntax-string-10'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxString11 [

	self runTestNamed: 'trig-syntax-string-11'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxStruct01 [

	self runTestNamed: 'trig-syntax-struct-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxStruct02 [

	self runTestNamed: 'trig-syntax-struct-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxStruct03 [

	self runTestNamed: 'trig-syntax-struct-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxStruct04 [

	self runTestNamed: 'trig-syntax-struct-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxStruct05 [

	self runTestNamed: 'trig-syntax-struct-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxStruct06 [

	self runTestNamed: 'trig-syntax-struct-06'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxStruct07 [

	self runTestNamed: 'trig-syntax-struct-07'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxUri01 [

	self runTestNamed: 'trig-syntax-uri-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxUri02 [

	self runTestNamed: 'trig-syntax-uri-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxUri03 [

	self runTestNamed: 'trig-syntax-uri-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigSyntaxUri04 [

	self runTestNamed: 'trig-syntax-uri-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigTurtle01 [

	self runTestNamed: 'trig-turtle-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigTurtle02 [

	self runTestNamed: 'trig-turtle-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigTurtle03 [

	self runTestNamed: 'trig-turtle-03'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigTurtle04 [

	self runTestNamed: 'trig-turtle-04'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigTurtle05 [

	self runTestNamed: 'trig-turtle-05'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigTurtle06 [

	self runTestNamed: 'trig-turtle-06'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigTurtleBad01 [

	self runTestNamed: 'trig-turtle-bad-01'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTrigTurtleBad02 [

	self runTestNamed: 'trig-turtle-bad-02'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testTwoLITERALLONG2s [

	self runTestNamed: 'two_LITERAL_LONG2s'
]

{ #category : 'generated tests' }
LDTriGW3cTest >> testUnderscoreInLocalName [

	self runTestNamed: 'underscore_in_localName'
]
