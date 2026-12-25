"
I am one suite of the W3C for the formats of RDF 1.1. LDTestGenerator wrote my test methods from the manifest.
"
Class {
	#name : 'LDRdfXmlW3cTest',
	#superclass : 'LDRdfW3cTest',
	#category : 'RDF-Conformance-Tests-Formats',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Formats'
}

{ #category : 'accessing' }
LDRdfXmlW3cTest class >> manifestPath [

	^ 'rdf-tests/rdf/rdf11/rdf-xml/manifest.ttl'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testAmpInUrlTest001 [

	self runTestNamed: 'amp-in-url-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testDatatypesTest001 [

	self runTestNamed: 'datatypes-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testDatatypesTest002 [

	self runTestNamed: 'datatypes-test002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfCharmodLiteralsTest001 [

	self runTestNamed: 'rdf-charmod-literals-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfCharmodUrisTest001 [

	self runTestNamed: 'rdf-charmod-uris-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfCharmodUrisTest002 [

	self runTestNamed: 'rdf-charmod-uris-test002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfContainersSyntaxVsSchemaError001 [

	self runTestNamed: 'rdf-containers-syntax-vs-schema-error001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfContainersSyntaxVsSchemaError002 [

	self runTestNamed: 'rdf-containers-syntax-vs-schema-error002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfContainersSyntaxVsSchemaTest001 [

	self runTestNamed: 'rdf-containers-syntax-vs-schema-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfContainersSyntaxVsSchemaTest002 [

	self runTestNamed: 'rdf-containers-syntax-vs-schema-test002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfContainersSyntaxVsSchemaTest003 [

	self runTestNamed: 'rdf-containers-syntax-vs-schema-test003'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfContainersSyntaxVsSchemaTest004 [

	self runTestNamed: 'rdf-containers-syntax-vs-schema-test004'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfContainersSyntaxVsSchemaTest006 [

	self runTestNamed: 'rdf-containers-syntax-vs-schema-test006'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfContainersSyntaxVsSchemaTest007 [

	self runTestNamed: 'rdf-containers-syntax-vs-schema-test007'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfContainersSyntaxVsSchemaTest008 [

	self runTestNamed: 'rdf-containers-syntax-vs-schema-test008'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfElementNotMandatoryTest001 [

	self runTestNamed: 'rdf-element-not-mandatory-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfNodeElementTest001 [

	self runTestNamed: 'rdf-node-element-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfNsPrefixConfusionTest0001 [

	self runTestNamed: 'rdf-ns-prefix-confusion-test0001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfNsPrefixConfusionTest0003 [

	self runTestNamed: 'rdf-ns-prefix-confusion-test0003'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfNsPrefixConfusionTest0004 [

	self runTestNamed: 'rdf-ns-prefix-confusion-test0004'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfNsPrefixConfusionTest0005 [

	self runTestNamed: 'rdf-ns-prefix-confusion-test0005'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfNsPrefixConfusionTest0006 [

	self runTestNamed: 'rdf-ns-prefix-confusion-test0006'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfNsPrefixConfusionTest0009 [

	self runTestNamed: 'rdf-ns-prefix-confusion-test0009'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfNsPrefixConfusionTest0010 [

	self runTestNamed: 'rdf-ns-prefix-confusion-test0010'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfNsPrefixConfusionTest0011 [

	self runTestNamed: 'rdf-ns-prefix-confusion-test0011'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfNsPrefixConfusionTest0012 [

	self runTestNamed: 'rdf-ns-prefix-confusion-test0012'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfNsPrefixConfusionTest0013 [

	self runTestNamed: 'rdf-ns-prefix-confusion-test0013'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfNsPrefixConfusionTest0014 [

	self runTestNamed: 'rdf-ns-prefix-confusion-test0014'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsAbouteachError001 [

	self runTestNamed: 'rdfms-abouteach-error001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsAbouteachError002 [

	self runTestNamed: 'rdfms-abouteach-error002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsDifferenceBetweenIDAndAboutError1 [

	self runTestNamed: 'rdfms-difference-between-ID-and-about-error1'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsDifferenceBetweenIDAndAboutTest1 [

	self runTestNamed: 'rdfms-difference-between-ID-and-about-test1'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsDifferenceBetweenIDAndAboutTest2 [

	self runTestNamed: 'rdfms-difference-between-ID-and-about-test2'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsDifferenceBetweenIDAndAboutTest3 [

	self runTestNamed: 'rdfms-difference-between-ID-and-about-test3'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsDuplicateMemberPropsTest001 [

	self runTestNamed: 'rdfms-duplicate-member-props-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsError001 [

	self runTestNamed: 'rdfms-empty-property-elements-error001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsError002 [

	self runTestNamed: 'rdfms-empty-property-elements-error002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest001 [

	self runTestNamed: 'rdfms-empty-property-elements-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest002 [

	self runTestNamed: 'rdfms-empty-property-elements-test002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest004 [

	self runTestNamed: 'rdfms-empty-property-elements-test004'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest005 [

	self runTestNamed: 'rdfms-empty-property-elements-test005'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest006 [

	self runTestNamed: 'rdfms-empty-property-elements-test006'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest007 [

	self runTestNamed: 'rdfms-empty-property-elements-test007'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest008 [

	self runTestNamed: 'rdfms-empty-property-elements-test008'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest010 [

	self runTestNamed: 'rdfms-empty-property-elements-test010'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest011 [

	self runTestNamed: 'rdfms-empty-property-elements-test011'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest012 [

	self runTestNamed: 'rdfms-empty-property-elements-test012'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest013 [

	self runTestNamed: 'rdfms-empty-property-elements-test013'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest014 [

	self runTestNamed: 'rdfms-empty-property-elements-test014'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest015 [

	self runTestNamed: 'rdfms-empty-property-elements-test015'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest016 [

	self runTestNamed: 'rdfms-empty-property-elements-test016'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsEmptyPropertyElementsTest017 [

	self runTestNamed: 'rdfms-empty-property-elements-test017'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsIdentityAnonResourcesTest001 [

	self runTestNamed: 'rdfms-identity-anon-resources-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsIdentityAnonResourcesTest002 [

	self runTestNamed: 'rdfms-identity-anon-resources-test002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsIdentityAnonResourcesTest003 [

	self runTestNamed: 'rdfms-identity-anon-resources-test003'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsIdentityAnonResourcesTest004 [

	self runTestNamed: 'rdfms-identity-anon-resources-test004'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsIdentityAnonResourcesTest005 [

	self runTestNamed: 'rdfms-identity-anon-resources-test005'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsNotIdAndResourceAttrTest001 [

	self runTestNamed: 'rdfms-not-id-and-resource-attr-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsNotIdAndResourceAttrTest002 [

	self runTestNamed: 'rdfms-not-id-and-resource-attr-test002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsNotIdAndResourceAttrTest004 [

	self runTestNamed: 'rdfms-not-id-and-resource-attr-test004'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsNotIdAndResourceAttrTest005 [

	self runTestNamed: 'rdfms-not-id-and-resource-attr-test005'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsPara196Test001 [

	self runTestNamed: 'rdfms-para196-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfIdError001 [

	self runTestNamed: 'rdfms-rdf-id-error001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfIdError002 [

	self runTestNamed: 'rdfms-rdf-id-error002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfIdError003 [

	self runTestNamed: 'rdfms-rdf-id-error003'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfIdError004 [

	self runTestNamed: 'rdfms-rdf-id-error004'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfIdError005 [

	self runTestNamed: 'rdfms-rdf-id-error005'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfIdError006 [

	self runTestNamed: 'rdfms-rdf-id-error006'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfIdError007 [

	self runTestNamed: 'rdfms-rdf-id-error007'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError001 [

	self runTestNamed: 'rdfms-rdf-names-use-error-001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError002 [

	self runTestNamed: 'rdfms-rdf-names-use-error-002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError003 [

	self runTestNamed: 'rdfms-rdf-names-use-error-003'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError004 [

	self runTestNamed: 'rdfms-rdf-names-use-error-004'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError005 [

	self runTestNamed: 'rdfms-rdf-names-use-error-005'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError006 [

	self runTestNamed: 'rdfms-rdf-names-use-error-006'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError007 [

	self runTestNamed: 'rdfms-rdf-names-use-error-007'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError008 [

	self runTestNamed: 'rdfms-rdf-names-use-error-008'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError009 [

	self runTestNamed: 'rdfms-rdf-names-use-error-009'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError010 [

	self runTestNamed: 'rdfms-rdf-names-use-error-010'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError011 [

	self runTestNamed: 'rdfms-rdf-names-use-error-011'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError012 [

	self runTestNamed: 'rdfms-rdf-names-use-error-012'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError013 [

	self runTestNamed: 'rdfms-rdf-names-use-error-013'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError014 [

	self runTestNamed: 'rdfms-rdf-names-use-error-014'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError015 [

	self runTestNamed: 'rdfms-rdf-names-use-error-015'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError016 [

	self runTestNamed: 'rdfms-rdf-names-use-error-016'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError017 [

	self runTestNamed: 'rdfms-rdf-names-use-error-017'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError018 [

	self runTestNamed: 'rdfms-rdf-names-use-error-018'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError019 [

	self runTestNamed: 'rdfms-rdf-names-use-error-019'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseError020 [

	self runTestNamed: 'rdfms-rdf-names-use-error-020'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest001 [

	self runTestNamed: 'rdfms-rdf-names-use-test-001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest002 [

	self runTestNamed: 'rdfms-rdf-names-use-test-002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest003 [

	self runTestNamed: 'rdfms-rdf-names-use-test-003'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest004 [

	self runTestNamed: 'rdfms-rdf-names-use-test-004'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest005 [

	self runTestNamed: 'rdfms-rdf-names-use-test-005'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest006 [

	self runTestNamed: 'rdfms-rdf-names-use-test-006'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest007 [

	self runTestNamed: 'rdfms-rdf-names-use-test-007'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest008 [

	self runTestNamed: 'rdfms-rdf-names-use-test-008'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest009 [

	self runTestNamed: 'rdfms-rdf-names-use-test-009'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest010 [

	self runTestNamed: 'rdfms-rdf-names-use-test-010'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest011 [

	self runTestNamed: 'rdfms-rdf-names-use-test-011'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest012 [

	self runTestNamed: 'rdfms-rdf-names-use-test-012'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest013 [

	self runTestNamed: 'rdfms-rdf-names-use-test-013'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest014 [

	self runTestNamed: 'rdfms-rdf-names-use-test-014'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest015 [

	self runTestNamed: 'rdfms-rdf-names-use-test-015'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest016 [

	self runTestNamed: 'rdfms-rdf-names-use-test-016'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest017 [

	self runTestNamed: 'rdfms-rdf-names-use-test-017'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest018 [

	self runTestNamed: 'rdfms-rdf-names-use-test-018'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest019 [

	self runTestNamed: 'rdfms-rdf-names-use-test-019'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest020 [

	self runTestNamed: 'rdfms-rdf-names-use-test-020'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest021 [

	self runTestNamed: 'rdfms-rdf-names-use-test-021'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest022 [

	self runTestNamed: 'rdfms-rdf-names-use-test-022'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest023 [

	self runTestNamed: 'rdfms-rdf-names-use-test-023'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest024 [

	self runTestNamed: 'rdfms-rdf-names-use-test-024'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest025 [

	self runTestNamed: 'rdfms-rdf-names-use-test-025'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest026 [

	self runTestNamed: 'rdfms-rdf-names-use-test-026'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest027 [

	self runTestNamed: 'rdfms-rdf-names-use-test-027'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest028 [

	self runTestNamed: 'rdfms-rdf-names-use-test-028'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest029 [

	self runTestNamed: 'rdfms-rdf-names-use-test-029'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest030 [

	self runTestNamed: 'rdfms-rdf-names-use-test-030'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest031 [

	self runTestNamed: 'rdfms-rdf-names-use-test-031'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest032 [

	self runTestNamed: 'rdfms-rdf-names-use-test-032'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest033 [

	self runTestNamed: 'rdfms-rdf-names-use-test-033'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest034 [

	self runTestNamed: 'rdfms-rdf-names-use-test-034'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest035 [

	self runTestNamed: 'rdfms-rdf-names-use-test-035'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest036 [

	self runTestNamed: 'rdfms-rdf-names-use-test-036'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseTest037 [

	self runTestNamed: 'rdfms-rdf-names-use-test-037'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseWarn001 [

	self runTestNamed: 'rdfms-rdf-names-use-warn-001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseWarn002 [

	self runTestNamed: 'rdfms-rdf-names-use-warn-002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsRdfNamesUseWarn003 [

	self runTestNamed: 'rdfms-rdf-names-use-warn-003'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsReificationRequiredTest001 [

	self runTestNamed: 'rdfms-reification-required-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsReificationRequiredTest002 [

	self runTestNamed: 'rdfms-reification-required-test002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsSeqRepresentationTest001 [

	self runTestNamed: 'rdfms-seq-representation-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsSeqRepresentationTest002 [

	self runTestNamed: 'rdfms-seq-representation-test002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsSyntaxIncompleteError001 [

	self runTestNamed: 'rdfms-syntax-incomplete-error001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsSyntaxIncompleteError002 [

	self runTestNamed: 'rdfms-syntax-incomplete-error002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsSyntaxIncompleteError003 [

	self runTestNamed: 'rdfms-syntax-incomplete-error003'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsSyntaxIncompleteError004 [

	self runTestNamed: 'rdfms-syntax-incomplete-error004'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsSyntaxIncompleteError005 [

	self runTestNamed: 'rdfms-syntax-incomplete-error005'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsSyntaxIncompleteError006 [

	self runTestNamed: 'rdfms-syntax-incomplete-error006'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsSyntaxIncompleteTest001 [

	self runTestNamed: 'rdfms-syntax-incomplete-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsSyntaxIncompleteTest002 [

	self runTestNamed: 'rdfms-syntax-incomplete-test002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsSyntaxIncompleteTest003 [

	self runTestNamed: 'rdfms-syntax-incomplete-test003'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsSyntaxIncompleteTest004 [

	self runTestNamed: 'rdfms-syntax-incomplete-test004'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsUriSubstructureTest001 [

	self runTestNamed: 'rdfms-uri-substructure-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsXmllangTest003 [

	self runTestNamed: 'rdfms-xmllang-test003'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsXmllangTest004 [

	self runTestNamed: 'rdfms-xmllang-test004'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsXmllangTest005 [

	self runTestNamed: 'rdfms-xmllang-test005'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfmsXmllangTest006 [

	self runTestNamed: 'rdfms-xmllang-test006'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfsDomainAndRangeTest001 [

	self runTestNamed: 'rdfs-domain-and-range-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testRdfsDomainAndRangeTest002 [

	self runTestNamed: 'rdfs-domain-and-range-test002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testUnrecognisedXmlAttributesTest001 [

	self runTestNamed: 'unrecognised-xml-attributes-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testUnrecognisedXmlAttributesTest002 [

	self runTestNamed: 'unrecognised-xml-attributes-test002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testXmlCanonTest001 [

	self runTestNamed: 'xml-canon-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testXmlCanonTest002 [

	self runTestNamed: 'xml-canon-test002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testXmlbaseTest001 [

	self runTestNamed: 'xmlbase-test001'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testXmlbaseTest002 [

	self runTestNamed: 'xmlbase-test002'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testXmlbaseTest003 [

	self runTestNamed: 'xmlbase-test003'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testXmlbaseTest004 [

	self runTestNamed: 'xmlbase-test004'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testXmlbaseTest006 [

	self runTestNamed: 'xmlbase-test006'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testXmlbaseTest007 [

	self runTestNamed: 'xmlbase-test007'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testXmlbaseTest008 [

	self runTestNamed: 'xmlbase-test008'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testXmlbaseTest009 [

	self runTestNamed: 'xmlbase-test009'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testXmlbaseTest010 [

	self runTestNamed: 'xmlbase-test010'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testXmlbaseTest011 [

	self runTestNamed: 'xmlbase-test011'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testXmlbaseTest013 [

	self runTestNamed: 'xmlbase-test013'
]

{ #category : 'generated tests' }
LDRdfXmlW3cTest >> testXmlbaseTest014 [

	self runTestNamed: 'xmlbase-test014'
]
