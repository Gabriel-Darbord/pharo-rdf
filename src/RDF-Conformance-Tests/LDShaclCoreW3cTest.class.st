"
I am the suite of the W3C for the core rules of SHACL. LDTestGenerator wrote my test methods from the manifest.
"
Class {
	#name : 'LDShaclCoreW3cTest',
	#superclass : 'LDShaclW3cTest',
	#category : 'RDF-Conformance-Tests-SHACL',
	#package : 'RDF-Conformance-Tests',
	#tag : 'SHACL'
}

{ #category : 'accessing' }
LDShaclCoreW3cTest class >> manifestPath [

	^ 'data-shapes/tests/core/manifest.ttl'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testComplexPersonexample [

	self runTestNamed: 'complex/personexample'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testComplexShaclShacl [

	self runTestNamed: 'complex/shacl-shacl'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testMiscDeactivated001 [

	self runTestNamed: 'misc/deactivated-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testMiscDeactivated002 [

	self runTestNamed: 'misc/deactivated-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testMiscMessage001 [

	self runTestNamed: 'misc/message-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testMiscSeverity001 [

	self runTestNamed: 'misc/severity-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testMiscSeverity002 [

	self runTestNamed: 'misc/severity-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeAnd001 [

	self runTestNamed: 'node/and-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeAnd002 [

	self runTestNamed: 'node/and-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeClass001 [

	self runTestNamed: 'node/class-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeClass002 [

	self runTestNamed: 'node/class-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeClass003 [

	self runTestNamed: 'node/class-003'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeClosed001 [

	self runTestNamed: 'node/closed-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeClosed002 [

	self runTestNamed: 'node/closed-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeDatatype001 [

	self runTestNamed: 'node/datatype-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeDatatype002 [

	self runTestNamed: 'node/datatype-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeDisjoint001 [

	self runTestNamed: 'node/disjoint-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeEquals001 [

	self runTestNamed: 'node/equals-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeHasValue001 [

	self runTestNamed: 'node/hasValue-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeIn001 [

	self runTestNamed: 'node/in-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeLanguageIn001 [

	self runTestNamed: 'node/languageIn-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeMaxExclusive001 [

	self runTestNamed: 'node/maxExclusive-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeMaxInclusive001 [

	self runTestNamed: 'node/maxInclusive-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeMaxLength001 [

	self runTestNamed: 'node/maxLength-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeMinExclusive001 [

	self runTestNamed: 'node/minExclusive-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeMinInclusive001 [

	self runTestNamed: 'node/minInclusive-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeMinInclusive002 [

	self runTestNamed: 'node/minInclusive-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeMinInclusive003 [

	self runTestNamed: 'node/minInclusive-003'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeMinLength001 [

	self runTestNamed: 'node/minLength-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeNode001 [

	self runTestNamed: 'node/node-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeNodeKind001 [

	self runTestNamed: 'node/nodeKind-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeNot001 [

	self runTestNamed: 'node/not-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeNot002 [

	self runTestNamed: 'node/not-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeOr001 [

	self runTestNamed: 'node/or-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodePattern001 [

	self runTestNamed: 'node/pattern-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodePattern002 [

	self runTestNamed: 'node/pattern-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeQualified001 [

	self runTestNamed: 'node/qualified-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeXone001 [

	self runTestNamed: 'node/xone-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testNodeXoneDuplicate [

	self runTestNamed: 'node/xone-duplicate'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPathPathAlternative001 [

	self runTestNamed: 'path/path-alternative-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPathPathComplex001 [

	self runTestNamed: 'path/path-complex-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPathPathComplex002 [

	self runTestNamed: 'path/path-complex-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPathPathInverse001 [

	self runTestNamed: 'path/path-inverse-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPathPathOneOrMore001 [

	self runTestNamed: 'path/path-oneOrMore-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPathPathSequence001 [

	self runTestNamed: 'path/path-sequence-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPathPathSequence002 [

	self runTestNamed: 'path/path-sequence-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPathPathSequenceDuplicate001 [

	self runTestNamed: 'path/path-sequence-duplicate-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPathPathStrange001 [

	self runTestNamed: 'path/path-strange-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPathPathStrange002 [

	self runTestNamed: 'path/path-strange-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPathPathUnused001 [

	self runTestNamed: 'path/path-unused-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPathPathZeroOrMore001 [

	self runTestNamed: 'path/path-zeroOrMore-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPathPathZeroOrOne001 [

	self runTestNamed: 'path/path-zeroOrOne-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyAnd001 [

	self runTestNamed: 'property/and-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyClass001 [

	self runTestNamed: 'property/class-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyDatatype001 [

	self runTestNamed: 'property/datatype-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyDatatype002 [

	self runTestNamed: 'property/datatype-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyDatatype003 [

	self runTestNamed: 'property/datatype-003'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyDatatypeIllFormed [

	self runTestNamed: 'property/datatype-ill-formed'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyDisjoint001 [

	self runTestNamed: 'property/disjoint-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyEquals001 [

	self runTestNamed: 'property/equals-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyHasValue001 [

	self runTestNamed: 'property/hasValue-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyIn001 [

	self runTestNamed: 'property/in-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyLanguageIn001 [

	self runTestNamed: 'property/languageIn-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyLessThan001 [

	self runTestNamed: 'property/lessThan-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyLessThan002 [

	self runTestNamed: 'property/lessThan-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyLessThanOrEquals001 [

	self runTestNamed: 'property/lessThanOrEquals-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyMaxCount001 [

	self runTestNamed: 'property/maxCount-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyMaxCount002 [

	self runTestNamed: 'property/maxCount-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyMaxExclusive001 [

	self runTestNamed: 'property/maxExclusive-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyMaxInclusive001 [

	self runTestNamed: 'property/maxInclusive-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyMaxLength001 [

	self runTestNamed: 'property/maxLength-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyMinCount001 [

	self runTestNamed: 'property/minCount-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyMinCount002 [

	self runTestNamed: 'property/minCount-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyMinExclusive001 [

	self runTestNamed: 'property/minExclusive-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyMinExclusive002 [

	self runTestNamed: 'property/minExclusive-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyMinLength001 [

	self runTestNamed: 'property/minLength-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyNode001 [

	self runTestNamed: 'property/node-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyNode002 [

	self runTestNamed: 'property/node-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyNodeKind001 [

	self runTestNamed: 'property/nodeKind-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyNot001 [

	self runTestNamed: 'property/not-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyOr001 [

	self runTestNamed: 'property/or-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyOrDatatypes001 [

	self runTestNamed: 'property/or-datatypes-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyPattern001 [

	self runTestNamed: 'property/pattern-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyPattern002 [

	self runTestNamed: 'property/pattern-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyProperty001 [

	self runTestNamed: 'property/property-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyQualifiedMinCountDisjoint001 [

	self runTestNamed: 'property/qualifiedMinCountDisjoint-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyQualifiedValueShape001 [

	self runTestNamed: 'property/qualifiedValueShape-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyQualifiedValueShapesDisjoint001 [

	self runTestNamed: 'property/qualifiedValueShapesDisjoint-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyUniqueLang001 [

	self runTestNamed: 'property/uniqueLang-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testPropertyUniqueLang002 [

	self runTestNamed: 'property/uniqueLang-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testTargetsMultipleTargets001 [

	self runTestNamed: 'targets/multipleTargets-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testTargetsTargetClass001 [

	self runTestNamed: 'targets/targetClass-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testTargetsTargetClassImplicit001 [

	self runTestNamed: 'targets/targetClassImplicit-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testTargetsTargetNode001 [

	self runTestNamed: 'targets/targetNode-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testTargetsTargetObjectsOf001 [

	self runTestNamed: 'targets/targetObjectsOf-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testTargetsTargetSubjectsOf001 [

	self runTestNamed: 'targets/targetSubjectsOf-001'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testTargetsTargetSubjectsOf002 [

	self runTestNamed: 'targets/targetSubjectsOf-002'
]

{ #category : 'generated tests' }
LDShaclCoreW3cTest >> testValidationReportsShared [

	self runTestNamed: 'validation-reports/shared'
]
