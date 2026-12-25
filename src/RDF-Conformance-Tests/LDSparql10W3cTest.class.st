"
I run the tests of SPARQL 1.0.
"
Class {
	#name : 'LDSparql10W3cTest',
	#superclass : 'LDSparqlW3cTest',
	#category : 'RDF-Conformance-Tests-SPARQL',
	#package : 'RDF-Conformance-Tests',
	#tag : 'SPARQL'
}

{ #category : 'accessing' }
LDSparql10W3cTest class >> manifestPath [

	^ 'rdf-tests/sparql/sparql10/manifest.ttl'
]

{ #category : 'accessing' }
LDSparql10W3cTest class >> skippedTests [

	^ Dictionary newFromPairs:
		  { 'optional-filter/dawg-optional-filter-005-simplified'. 'The manifest leaves this test out of its list. It wants the older of two readings of the standard, and dawg-optional-filter-005-not-simplified wants the one of SPARQL 1.1.' }
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAlgebraFilterNested1 [

	self runTestNamed: 'algebra/filter-nested-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAlgebraFilterNested2 [

	self runTestNamed: 'algebra/filter-nested-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAlgebraFilterPlace1 [

	self runTestNamed: 'algebra/filter-place-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAlgebraFilterPlace2 [

	self runTestNamed: 'algebra/filter-place-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAlgebraFilterPlace3 [

	self runTestNamed: 'algebra/filter-place-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAlgebraFilterScope1 [

	self runTestNamed: 'algebra/filter-scope-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAlgebraJoinCombo1 [

	self runTestNamed: 'algebra/join-combo-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAlgebraJoinCombo2 [

	self runTestNamed: 'algebra/join-combo-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAlgebraJoinScope1 [

	self runTestNamed: 'algebra/join-scope-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAlgebraNestedOpt1 [

	self runTestNamed: 'algebra/nested-opt-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAlgebraNestedOpt2 [

	self runTestNamed: 'algebra/nested-opt-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAlgebraOptFilter1 [

	self runTestNamed: 'algebra/opt-filter-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAlgebraOptFilter2 [

	self runTestNamed: 'algebra/opt-filter-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAlgebraOptFilter3 [

	self runTestNamed: 'algebra/opt-filter-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAskAsk1 [

	self runTestNamed: 'ask/ask-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAskAsk4 [

	self runTestNamed: 'ask/ask-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAskAsk7 [

	self runTestNamed: 'ask/ask-7'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testAskAsk8 [

	self runTestNamed: 'ask/ask-8'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicBasePrefix1 [

	self runTestNamed: 'basic/base-prefix-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicBasePrefix2 [

	self runTestNamed: 'basic/base-prefix-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicBasePrefix3 [

	self runTestNamed: 'basic/base-prefix-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicBasePrefix4 [

	self runTestNamed: 'basic/base-prefix-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicBasePrefix5 [

	self runTestNamed: 'basic/base-prefix-5'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicBasePrefix6 [

	self runTestNamed: 'basic/base-prefix-6'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicBgpNoMatch [

	self runTestNamed: 'basic/bgp-no-match'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicList1 [

	self runTestNamed: 'basic/list-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicList2 [

	self runTestNamed: 'basic/list-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicList3 [

	self runTestNamed: 'basic/list-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicList4 [

	self runTestNamed: 'basic/list-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicPrefixName1 [

	self runTestNamed: 'basic/prefix-name-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicQuotes1 [

	self runTestNamed: 'basic/quotes-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicQuotes2 [

	self runTestNamed: 'basic/quotes-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicQuotes3 [

	self runTestNamed: 'basic/quotes-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicQuotes4 [

	self runTestNamed: 'basic/quotes-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicSpoo1 [

	self runTestNamed: 'basic/spoo-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicTerm1 [

	self runTestNamed: 'basic/term-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicTerm2 [

	self runTestNamed: 'basic/term-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicTerm3 [

	self runTestNamed: 'basic/term-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicTerm4 [

	self runTestNamed: 'basic/term-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicTerm5 [

	self runTestNamed: 'basic/term-5'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicTerm6 [

	self runTestNamed: 'basic/term-6'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicTerm7 [

	self runTestNamed: 'basic/term-7'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicTerm8 [

	self runTestNamed: 'basic/term-8'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicTerm9 [

	self runTestNamed: 'basic/term-9'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicVar1 [

	self runTestNamed: 'basic/var-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBasicVar2 [

	self runTestNamed: 'basic/var-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBnodeCoreferenceDawgBnodeCoref001 [

	self runTestNamed: 'bnode-coreference/dawg-bnode-coref-001'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBooleanEffectiveValueDawgBev1 [

	self runTestNamed: 'boolean-effective-value/dawg-bev-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBooleanEffectiveValueDawgBev2 [

	self runTestNamed: 'boolean-effective-value/dawg-bev-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBooleanEffectiveValueDawgBev3 [

	self runTestNamed: 'boolean-effective-value/dawg-bev-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBooleanEffectiveValueDawgBev4 [

	self runTestNamed: 'boolean-effective-value/dawg-bev-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBooleanEffectiveValueDawgBev5 [

	self runTestNamed: 'boolean-effective-value/dawg-bev-5'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBooleanEffectiveValueDawgBev6 [

	self runTestNamed: 'boolean-effective-value/dawg-bev-6'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBooleanEffectiveValueDawgBooleanLiteral [

	self runTestNamed: 'boolean-effective-value/dawg-boolean-literal'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testBoundDawgBoundQuery001 [

	self runTestNamed: 'bound/dawg-bound-query-001'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testCastCastBool [

	self runTestNamed: 'cast/cast-bool'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testCastCastDT [

	self runTestNamed: 'cast/cast-dT'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testCastCastDbl [

	self runTestNamed: 'cast/cast-dbl'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testCastCastDec [

	self runTestNamed: 'cast/cast-dec'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testCastCastFlt [

	self runTestNamed: 'cast/cast-flt'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testCastCastInt [

	self runTestNamed: 'cast/cast-int'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testCastCastStr [

	self runTestNamed: 'cast/cast-str'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testConstructConstruct1 [

	self runTestNamed: 'construct/construct-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testConstructConstruct2 [

	self runTestNamed: 'construct/construct-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testConstructConstruct3 [

	self runTestNamed: 'construct/construct-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testConstructConstruct4 [

	self runTestNamed: 'construct/construct-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testConstructConstruct5 [

	self runTestNamed: 'construct/construct-5'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDatasetDawgDataset01 [

	self runTestNamed: 'dataset/dawg-dataset-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDatasetDawgDataset02 [

	self runTestNamed: 'dataset/dawg-dataset-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDatasetDawgDataset03 [

	self runTestNamed: 'dataset/dawg-dataset-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDatasetDawgDataset04 [

	self runTestNamed: 'dataset/dawg-dataset-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDatasetDawgDataset05 [

	self runTestNamed: 'dataset/dawg-dataset-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDatasetDawgDataset06 [

	self runTestNamed: 'dataset/dawg-dataset-06'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDatasetDawgDataset07 [

	self runTestNamed: 'dataset/dawg-dataset-07'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDatasetDawgDataset08 [

	self runTestNamed: 'dataset/dawg-dataset-08'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDatasetDawgDataset09b [

	self runTestNamed: 'dataset/dawg-dataset-09b'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDatasetDawgDataset10b [

	self runTestNamed: 'dataset/dawg-dataset-10b'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDatasetDawgDataset11 [

	self runTestNamed: 'dataset/dawg-dataset-11'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDatasetDawgDataset12b [

	self runTestNamed: 'dataset/dawg-dataset-12b'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDistinctDistinct1 [

	self runTestNamed: 'distinct/distinct-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDistinctDistinct2 [

	self runTestNamed: 'distinct/distinct-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDistinctDistinct3 [

	self runTestNamed: 'distinct/distinct-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDistinctDistinct4 [

	self runTestNamed: 'distinct/distinct-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDistinctDistinct9 [

	self runTestNamed: 'distinct/distinct-9'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDistinctDistinctStar1 [

	self runTestNamed: 'distinct/distinct-star-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDistinctNoDistinct1 [

	self runTestNamed: 'distinct/no-distinct-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDistinctNoDistinct2 [

	self runTestNamed: 'distinct/no-distinct-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDistinctNoDistinct3 [

	self runTestNamed: 'distinct/no-distinct-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDistinctNoDistinct4 [

	self runTestNamed: 'distinct/no-distinct-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testDistinctNoDistinct9 [

	self runTestNamed: 'distinct/no-distinct-9'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinCaseInsensitiveBooleans [

	self runTestNamed: 'expr-builtin/case-insensitive-booleans'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgDatatype1 [

	self runTestNamed: 'expr-builtin/dawg-datatype-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgDatatype2 [

	self runTestNamed: 'expr-builtin/dawg-datatype-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgDatatype3 [

	self runTestNamed: 'expr-builtin/dawg-datatype-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgIsBlank1 [

	self runTestNamed: 'expr-builtin/dawg-isBlank-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgIsIRI1 [

	self runTestNamed: 'expr-builtin/dawg-isIRI-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgIsLiteral1 [

	self runTestNamed: 'expr-builtin/dawg-isLiteral-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgIsURI1 [

	self runTestNamed: 'expr-builtin/dawg-isURI-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgLang1 [

	self runTestNamed: 'expr-builtin/dawg-lang-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgLang2 [

	self runTestNamed: 'expr-builtin/dawg-lang-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgLang3 [

	self runTestNamed: 'expr-builtin/dawg-lang-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgLangMatches1 [

	self runTestNamed: 'expr-builtin/dawg-langMatches-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgLangMatches2 [

	self runTestNamed: 'expr-builtin/dawg-langMatches-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgLangMatches3 [

	self runTestNamed: 'expr-builtin/dawg-langMatches-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgLangMatches4 [

	self runTestNamed: 'expr-builtin/dawg-langMatches-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgLangMatchesBasic [

	self runTestNamed: 'expr-builtin/dawg-langMatches-basic'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgStr1 [

	self runTestNamed: 'expr-builtin/dawg-str-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgStr2 [

	self runTestNamed: 'expr-builtin/dawg-str-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgStr3 [

	self runTestNamed: 'expr-builtin/dawg-str-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinDawgStr4 [

	self runTestNamed: 'expr-builtin/dawg-str-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinLangCaseInsensitiveEq [

	self runTestNamed: 'expr-builtin/lang-case-insensitive-eq'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinLangCaseInsensitiveNe [

	self runTestNamed: 'expr-builtin/lang-case-insensitive-ne'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinSameTermEq [

	self runTestNamed: 'expr-builtin/sameTerm-eq'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinSameTermNotEq [

	self runTestNamed: 'expr-builtin/sameTerm-not-eq'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprBuiltinSameTermSimple [

	self runTestNamed: 'expr-builtin/sameTerm-simple'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEq1 [

	self runTestNamed: 'expr-equals/eq-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEq2 [

	self runTestNamed: 'expr-equals/eq-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEq21 [

	self runTestNamed: 'expr-equals/eq-2-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEq22 [

	self runTestNamed: 'expr-equals/eq-2-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEq3 [

	self runTestNamed: 'expr-equals/eq-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEq4 [

	self runTestNamed: 'expr-equals/eq-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEq5 [

	self runTestNamed: 'expr-equals/eq-5'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEqBool [

	self runTestNamed: 'expr-equals/eq-bool'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEqDateTime [

	self runTestNamed: 'expr-equals/eq-dateTime'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEqFloat [

	self runTestNamed: 'expr-equals/eq-float'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEqGraph1 [

	self runTestNamed: 'expr-equals/eq-graph-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEqGraph2 [

	self runTestNamed: 'expr-equals/eq-graph-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEqGraph3 [

	self runTestNamed: 'expr-equals/eq-graph-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEqGraph4 [

	self runTestNamed: 'expr-equals/eq-graph-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprEqualsEqGraph5 [

	self runTestNamed: 'expr-equals/eq-graph-5'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsAddLiterals [

	self runTestNamed: 'expr-ops/add-literals'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsAddNumbersCast [

	self runTestNamed: 'expr-ops/add-numbers-cast'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsDateTimeGe2 [

	self runTestNamed: 'expr-ops/dateTime-ge-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsDateTimeGt2 [

	self runTestNamed: 'expr-ops/dateTime-gt-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsDateTimeLe2 [

	self runTestNamed: 'expr-ops/dateTime-le-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsDateTimeLt2 [

	self runTestNamed: 'expr-ops/dateTime-lt-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsDivideNumbersCast [

	self runTestNamed: 'expr-ops/divide-numbers-cast'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsGe1 [

	self runTestNamed: 'expr-ops/ge-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsLe1 [

	self runTestNamed: 'expr-ops/le-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsMinus1 [

	self runTestNamed: 'expr-ops/minus-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsMul1 [

	self runTestNamed: 'expr-ops/mul-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsMultiplyNumbersCast [

	self runTestNamed: 'expr-ops/multiply-numbers-cast'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsPlus1 [

	self runTestNamed: 'expr-ops/plus-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsSubtractNumbersCast [

	self runTestNamed: 'expr-ops/subtract-numbers-cast'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsUnminus1 [

	self runTestNamed: 'expr-ops/unminus-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsUnminus2 [

	self runTestNamed: 'expr-ops/unminus-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsUnplus1 [

	self runTestNamed: 'expr-ops/unplus-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testExprOpsUnplus2 [

	self runTestNamed: 'expr-ops/unplus-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphDawgGraph01 [

	self runTestNamed: 'graph/dawg-graph-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphDawgGraph02 [

	self runTestNamed: 'graph/dawg-graph-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphDawgGraph03 [

	self runTestNamed: 'graph/dawg-graph-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphDawgGraph04 [

	self runTestNamed: 'graph/dawg-graph-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphDawgGraph05 [

	self runTestNamed: 'graph/dawg-graph-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphDawgGraph06 [

	self runTestNamed: 'graph/dawg-graph-06'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphDawgGraph07 [

	self runTestNamed: 'graph/dawg-graph-07'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphDawgGraph08 [

	self runTestNamed: 'graph/dawg-graph-08'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphDawgGraph09 [

	self runTestNamed: 'graph/dawg-graph-09'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphDawgGraph10b [

	self runTestNamed: 'graph/dawg-graph-10b'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphDawgGraph11 [

	self runTestNamed: 'graph/dawg-graph-11'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphGraphEmpty [

	self runTestNamed: 'graph/graph-empty'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphGraphExist [

	self runTestNamed: 'graph/graph-exist'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphGraphNested1 [

	self runTestNamed: 'graph/graph-nested-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphGraphNested2 [

	self runTestNamed: 'graph/graph-nested-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphGraphNested3 [

	self runTestNamed: 'graph/graph-nested-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphGraphNested4 [

	self runTestNamed: 'graph/graph-nested-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphGraphNotExist [

	self runTestNamed: 'graph/graph-not-exist'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphGraphOptional [

	self runTestNamed: 'graph/graph-optional'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphGraphVariableJoin [

	self runTestNamed: 'graph/graph-variable-join'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testGraphGraphVariableScope [

	self runTestNamed: 'graph/graph-variable-scope'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testI18nKanji1 [

	self runTestNamed: 'i18n/kanji-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testI18nKanji2 [

	self runTestNamed: 'i18n/kanji-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testI18nNormalization1 [

	self runTestNamed: 'i18n/normalization-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testI18nNormalization2 [

	self runTestNamed: 'i18n/normalization-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testI18nNormalization3 [

	self runTestNamed: 'i18n/normalization-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldDate4 [

	self runTestNamed: 'open-world/date-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldOpenCmp01 [

	self runTestNamed: 'open-world/open-cmp-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldOpenCmp02 [

	self runTestNamed: 'open-world/open-cmp-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldOpenEq01 [

	self runTestNamed: 'open-world/open-eq-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldOpenEq02 [

	self runTestNamed: 'open-world/open-eq-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldOpenEq03 [

	self runTestNamed: 'open-world/open-eq-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldOpenEq04 [

	self runTestNamed: 'open-world/open-eq-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldOpenEq05 [

	self runTestNamed: 'open-world/open-eq-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldOpenEq06 [

	self runTestNamed: 'open-world/open-eq-06'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldOpenEq07 [

	self runTestNamed: 'open-world/open-eq-07'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldOpenEq08 [

	self runTestNamed: 'open-world/open-eq-08'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldOpenEq09 [

	self runTestNamed: 'open-world/open-eq-09'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldOpenEq10 [

	self runTestNamed: 'open-world/open-eq-10'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldOpenEq11 [

	self runTestNamed: 'open-world/open-eq-11'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOpenWorldOpenEq12 [

	self runTestNamed: 'open-world/open-eq-12'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOptionalDawgOptional001 [

	self runTestNamed: 'optional/dawg-optional-001'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOptionalDawgOptional002 [

	self runTestNamed: 'optional/dawg-optional-002'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOptionalDawgOptionalComplex1 [

	self runTestNamed: 'optional/dawg-optional-complex-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOptionalDawgOptionalComplex2 [

	self runTestNamed: 'optional/dawg-optional-complex-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOptionalDawgOptionalComplex3 [

	self runTestNamed: 'optional/dawg-optional-complex-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOptionalDawgOptionalComplex4 [

	self runTestNamed: 'optional/dawg-optional-complex-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOptionalDawgUnion001 [

	self runTestNamed: 'optional/dawg-union-001'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOptionalFilterDawgOptionalFilter001 [

	self runTestNamed: 'optional-filter/dawg-optional-filter-001'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOptionalFilterDawgOptionalFilter002 [

	self runTestNamed: 'optional-filter/dawg-optional-filter-002'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOptionalFilterDawgOptionalFilter003 [

	self runTestNamed: 'optional-filter/dawg-optional-filter-003'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOptionalFilterDawgOptionalFilter004 [

	self runTestNamed: 'optional-filter/dawg-optional-filter-004'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOptionalFilterDawgOptionalFilter005NotSimplified [

	self runTestNamed: 'optional-filter/dawg-optional-filter-005-not-simplified'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testOptionalFilterDawgOptionalFilter005Simplified [

	self runTestNamed: 'optional-filter/dawg-optional-filter-005-simplified'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testReducedReduced1 [

	self runTestNamed: 'reduced/reduced-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testReducedReduced2 [

	self runTestNamed: 'reduced/reduced-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexDawgRegex001 [

	self runTestNamed: 'regex/dawg-regex-001'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexDawgRegex002 [

	self runTestNamed: 'regex/dawg-regex-002'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexDawgRegex003 [

	self runTestNamed: 'regex/dawg-regex-003'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexDawgRegex004 [

	self runTestNamed: 'regex/dawg-regex-004'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexCaseInsensitive [

	self runTestNamed: 'regex/regex-case-insensitive'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexCharClassExpression [

	self runTestNamed: 'regex/regex-char-class-expression'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexDot [

	self runTestNamed: 'regex/regex-dot'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexDotAll [

	self runTestNamed: 'regex/regex-dot-all'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexIgnoreWhitespaces [

	self runTestNamed: 'regex/regex-ignore-whitespaces'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexIgnoreWhitespacesClassExpression [

	self runTestNamed: 'regex/regex-ignore-whitespaces-class-expression'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexNegativeCharClassExpression [

	self runTestNamed: 'regex/regex-negative-char-class-expression'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexNoMetacharacters [

	self runTestNamed: 'regex/regex-no-metacharacters'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexNoMetacharactersCaseInsensitive [

	self runTestNamed: 'regex/regex-no-metacharacters-case-insensitive'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexQuantifierCountedExact [

	self runTestNamed: 'regex/regex-quantifier-counted-exact'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexQuantifierCountedLowerBound [

	self runTestNamed: 'regex/regex-quantifier-counted-lower-bound'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexQuantifierCountedLowerUpperBounds [

	self runTestNamed: 'regex/regex-quantifier-counted-lower-upper-bounds'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexQuantifierOneOrMore [

	self runTestNamed: 'regex/regex-quantifier-one-or-more'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexQuantifierOptional [

	self runTestNamed: 'regex/regex-quantifier-optional'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexQuantifierZeroOrMore [

	self runTestNamed: 'regex/regex-quantifier-zero-or-more'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexStartEnd [

	self runTestNamed: 'regex/regex-start-end'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testRegexRegexStartEndMultiline [

	self runTestNamed: 'regex/regex-start-end-multiline'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSolutionSeqLimit1 [

	self runTestNamed: 'solution-seq/limit-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSolutionSeqLimit2 [

	self runTestNamed: 'solution-seq/limit-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSolutionSeqLimit3 [

	self runTestNamed: 'solution-seq/limit-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSolutionSeqLimit4 [

	self runTestNamed: 'solution-seq/limit-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSolutionSeqOffset1 [

	self runTestNamed: 'solution-seq/offset-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSolutionSeqOffset2 [

	self runTestNamed: 'solution-seq/offset-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSolutionSeqOffset3 [

	self runTestNamed: 'solution-seq/offset-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSolutionSeqOffset4 [

	self runTestNamed: 'solution-seq/offset-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSolutionSeqSlice1 [

	self runTestNamed: 'solution-seq/slice-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSolutionSeqSlice2 [

	self runTestNamed: 'solution-seq/slice-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSolutionSeqSlice3 [

	self runTestNamed: 'solution-seq/slice-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSolutionSeqSlice4 [

	self runTestNamed: 'solution-seq/slice-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSolutionSeqSlice5 [

	self runTestNamed: 'solution-seq/slice-5'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSortDawgSort1 [

	self runTestNamed: 'sort/dawg-sort-1'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSortDawgSort10 [

	self runTestNamed: 'sort/dawg-sort-10'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSortDawgSort2 [

	self runTestNamed: 'sort/dawg-sort-2'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSortDawgSort3 [

	self runTestNamed: 'sort/dawg-sort-3'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSortDawgSort4 [

	self runTestNamed: 'sort/dawg-sort-4'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSortDawgSort5 [

	self runTestNamed: 'sort/dawg-sort-5'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSortDawgSort6 [

	self runTestNamed: 'sort/dawg-sort-6'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSortDawgSort7 [

	self runTestNamed: 'sort/dawg-sort-7'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSortDawgSort8 [

	self runTestNamed: 'sort/dawg-sort-8'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSortDawgSort9 [

	self runTestNamed: 'sort/dawg-sort-9'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSortDawgSortBuiltin [

	self runTestNamed: 'sort/dawg-sort-builtin'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSortDawgSortFunction [

	self runTestNamed: 'sort/dawg-sort-function'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSortDawgSortNumbers [

	self runTestNamed: 'sort/dawg-sort-numbers'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSortSortNotProjected [

	self runTestNamed: 'sort/sort-not-projected'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxBasic01 [

	self runTestNamed: 'syntax-sparql1/syntax-basic-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxBasic02 [

	self runTestNamed: 'syntax-sparql1/syntax-basic-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxBasic03 [

	self runTestNamed: 'syntax-sparql1/syntax-basic-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxBasic04 [

	self runTestNamed: 'syntax-sparql1/syntax-basic-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxBasic05 [

	self runTestNamed: 'syntax-sparql1/syntax-basic-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxBasic06 [

	self runTestNamed: 'syntax-sparql1/syntax-basic-06'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxBnodes01 [

	self runTestNamed: 'syntax-sparql1/syntax-bnodes-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxBnodes02 [

	self runTestNamed: 'syntax-sparql1/syntax-bnodes-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxBnodes03 [

	self runTestNamed: 'syntax-sparql1/syntax-bnodes-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxBnodes04 [

	self runTestNamed: 'syntax-sparql1/syntax-bnodes-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxBnodes05 [

	self runTestNamed: 'syntax-sparql1/syntax-bnodes-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxExpr01 [

	self runTestNamed: 'syntax-sparql1/syntax-expr-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxExpr02 [

	self runTestNamed: 'syntax-sparql1/syntax-expr-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxExpr03 [

	self runTestNamed: 'syntax-sparql1/syntax-expr-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxExpr04 [

	self runTestNamed: 'syntax-sparql1/syntax-expr-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxExpr05 [

	self runTestNamed: 'syntax-sparql1/syntax-expr-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxForms01 [

	self runTestNamed: 'syntax-sparql1/syntax-forms-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxForms02 [

	self runTestNamed: 'syntax-sparql1/syntax-forms-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLimitOffset01 [

	self runTestNamed: 'syntax-sparql1/syntax-limit-offset-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLimitOffset02 [

	self runTestNamed: 'syntax-sparql1/syntax-limit-offset-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLimitOffset03 [

	self runTestNamed: 'syntax-sparql1/syntax-limit-offset-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLimitOffset04 [

	self runTestNamed: 'syntax-sparql1/syntax-limit-offset-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLists01 [

	self runTestNamed: 'syntax-sparql1/syntax-lists-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLists02 [

	self runTestNamed: 'syntax-sparql1/syntax-lists-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLists03 [

	self runTestNamed: 'syntax-sparql1/syntax-lists-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLists04 [

	self runTestNamed: 'syntax-sparql1/syntax-lists-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLists05 [

	self runTestNamed: 'syntax-sparql1/syntax-lists-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit01 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit02 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit03 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit04 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit05 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit06 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-06'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit07 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-07'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit08 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-08'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit09 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-09'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit10 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-10'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit11 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-11'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit12 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-12'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit13 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-13'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit14 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-14'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit15 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-15'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit16 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-16'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit17 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-17'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit18 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-18'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit19 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-19'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxLit20 [

	self runTestNamed: 'syntax-sparql1/syntax-lit-20'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxOrder01 [

	self runTestNamed: 'syntax-sparql1/syntax-order-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxOrder02 [

	self runTestNamed: 'syntax-sparql1/syntax-order-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxOrder03 [

	self runTestNamed: 'syntax-sparql1/syntax-order-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxOrder04 [

	self runTestNamed: 'syntax-sparql1/syntax-order-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxOrder05 [

	self runTestNamed: 'syntax-sparql1/syntax-order-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxOrder06 [

	self runTestNamed: 'syntax-sparql1/syntax-order-06'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxOrder07 [

	self runTestNamed: 'syntax-sparql1/syntax-order-07'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxPat01 [

	self runTestNamed: 'syntax-sparql1/syntax-pat-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxPat02 [

	self runTestNamed: 'syntax-sparql1/syntax-pat-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxPat03 [

	self runTestNamed: 'syntax-sparql1/syntax-pat-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxPat04 [

	self runTestNamed: 'syntax-sparql1/syntax-pat-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxQname01 [

	self runTestNamed: 'syntax-sparql1/syntax-qname-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxQname02 [

	self runTestNamed: 'syntax-sparql1/syntax-qname-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxQname03 [

	self runTestNamed: 'syntax-sparql1/syntax-qname-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxQname04 [

	self runTestNamed: 'syntax-sparql1/syntax-qname-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxQname05 [

	self runTestNamed: 'syntax-sparql1/syntax-qname-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxQname06 [

	self runTestNamed: 'syntax-sparql1/syntax-qname-06'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxQname07 [

	self runTestNamed: 'syntax-sparql1/syntax-qname-07'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxQname08 [

	self runTestNamed: 'syntax-sparql1/syntax-qname-08'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxStruct01 [

	self runTestNamed: 'syntax-sparql1/syntax-struct-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxStruct02 [

	self runTestNamed: 'syntax-sparql1/syntax-struct-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxStruct03 [

	self runTestNamed: 'syntax-sparql1/syntax-struct-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxStruct05 [

	self runTestNamed: 'syntax-sparql1/syntax-struct-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxStruct06 [

	self runTestNamed: 'syntax-sparql1/syntax-struct-06'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxStruct07 [

	self runTestNamed: 'syntax-sparql1/syntax-struct-07'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxStruct08 [

	self runTestNamed: 'syntax-sparql1/syntax-struct-08'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxStruct09 [

	self runTestNamed: 'syntax-sparql1/syntax-struct-09'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxStruct10 [

	self runTestNamed: 'syntax-sparql1/syntax-struct-10'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxStruct11 [

	self runTestNamed: 'syntax-sparql1/syntax-struct-11'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxStruct12 [

	self runTestNamed: 'syntax-sparql1/syntax-struct-12'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxStruct13 [

	self runTestNamed: 'syntax-sparql1/syntax-struct-13'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxStruct14 [

	self runTestNamed: 'syntax-sparql1/syntax-struct-14'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxUnion01 [

	self runTestNamed: 'syntax-sparql1/syntax-union-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql1SyntaxUnion02 [

	self runTestNamed: 'syntax-sparql1/syntax-union-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxBnode01 [

	self runTestNamed: 'syntax-sparql2/syntax-bnode-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxBnode02 [

	self runTestNamed: 'syntax-sparql2/syntax-bnode-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxBnode03 [

	self runTestNamed: 'syntax-sparql2/syntax-bnode-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxDataset01 [

	self runTestNamed: 'syntax-sparql2/syntax-dataset-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxDataset02 [

	self runTestNamed: 'syntax-sparql2/syntax-dataset-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxDataset03 [

	self runTestNamed: 'syntax-sparql2/syntax-dataset-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxDataset04 [

	self runTestNamed: 'syntax-sparql2/syntax-dataset-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxEsc01 [

	self runTestNamed: 'syntax-sparql2/syntax-esc-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxEsc02 [

	self runTestNamed: 'syntax-sparql2/syntax-esc-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxEsc03 [

	self runTestNamed: 'syntax-sparql2/syntax-esc-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxEsc04 [

	self runTestNamed: 'syntax-sparql2/syntax-esc-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxEsc05 [

	self runTestNamed: 'syntax-sparql2/syntax-esc-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxFormAsk02 [

	self runTestNamed: 'syntax-sparql2/syntax-form-ask-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxFormConstruct01 [

	self runTestNamed: 'syntax-sparql2/syntax-form-construct01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxFormConstruct02 [

	self runTestNamed: 'syntax-sparql2/syntax-form-construct02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxFormConstruct03 [

	self runTestNamed: 'syntax-sparql2/syntax-form-construct03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxFormConstruct04 [

	self runTestNamed: 'syntax-sparql2/syntax-form-construct04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxFormConstruct06 [

	self runTestNamed: 'syntax-sparql2/syntax-form-construct06'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxFormDescribe01 [

	self runTestNamed: 'syntax-sparql2/syntax-form-describe01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxFormDescribe02 [

	self runTestNamed: 'syntax-sparql2/syntax-form-describe02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxFormSelect01 [

	self runTestNamed: 'syntax-sparql2/syntax-form-select-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxFormSelect02 [

	self runTestNamed: 'syntax-sparql2/syntax-form-select-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxFunction01 [

	self runTestNamed: 'syntax-sparql2/syntax-function-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxFunction02 [

	self runTestNamed: 'syntax-sparql2/syntax-function-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxFunction03 [

	self runTestNamed: 'syntax-sparql2/syntax-function-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxFunction04 [

	self runTestNamed: 'syntax-sparql2/syntax-function-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGeneral01 [

	self runTestNamed: 'syntax-sparql2/syntax-general-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGeneral02 [

	self runTestNamed: 'syntax-sparql2/syntax-general-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGeneral03 [

	self runTestNamed: 'syntax-sparql2/syntax-general-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGeneral04 [

	self runTestNamed: 'syntax-sparql2/syntax-general-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGeneral05 [

	self runTestNamed: 'syntax-sparql2/syntax-general-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGeneral06 [

	self runTestNamed: 'syntax-sparql2/syntax-general-06'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGeneral07 [

	self runTestNamed: 'syntax-sparql2/syntax-general-07'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGeneral08 [

	self runTestNamed: 'syntax-sparql2/syntax-general-08'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGeneral09 [

	self runTestNamed: 'syntax-sparql2/syntax-general-09'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGeneral10 [

	self runTestNamed: 'syntax-sparql2/syntax-general-10'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGeneral11 [

	self runTestNamed: 'syntax-sparql2/syntax-general-11'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGeneral12 [

	self runTestNamed: 'syntax-sparql2/syntax-general-12'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGeneral13 [

	self runTestNamed: 'syntax-sparql2/syntax-general-13'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGeneral14 [

	self runTestNamed: 'syntax-sparql2/syntax-general-14'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGraph01 [

	self runTestNamed: 'syntax-sparql2/syntax-graph-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGraph02 [

	self runTestNamed: 'syntax-sparql2/syntax-graph-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGraph03 [

	self runTestNamed: 'syntax-sparql2/syntax-graph-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGraph04 [

	self runTestNamed: 'syntax-sparql2/syntax-graph-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxGraph05 [

	self runTestNamed: 'syntax-sparql2/syntax-graph-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxKeywords01 [

	self runTestNamed: 'syntax-sparql2/syntax-keywords-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxKeywords02 [

	self runTestNamed: 'syntax-sparql2/syntax-keywords-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxKeywords03 [

	self runTestNamed: 'syntax-sparql2/syntax-keywords-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxLists01 [

	self runTestNamed: 'syntax-sparql2/syntax-lists-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxLists02 [

	self runTestNamed: 'syntax-sparql2/syntax-lists-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxLists03 [

	self runTestNamed: 'syntax-sparql2/syntax-lists-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxLists04 [

	self runTestNamed: 'syntax-sparql2/syntax-lists-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql2SyntaxLists05 [

	self runTestNamed: 'syntax-sparql2/syntax-lists-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3BlabelCrossFilter [

	self runTestNamed: 'syntax-sparql3/blabel-cross-filter'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3BlabelCrossGraphBad [

	self runTestNamed: 'syntax-sparql3/blabel-cross-graph-bad'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3BlabelCrossOptionalBad [

	self runTestNamed: 'syntax-sparql3/blabel-cross-optional-bad'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3BlabelCrossUnionBad [

	self runTestNamed: 'syntax-sparql3/blabel-cross-union-bad'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3BnodeDot [

	self runTestNamed: 'syntax-sparql3/bnode-dot'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3BnodesMissingPvalues01 [

	self runTestNamed: 'syntax-sparql3/bnodes-missing-pvalues-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3BnodesMissingPvalues02 [

	self runTestNamed: 'syntax-sparql3/bnodes-missing-pvalues-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3EmptyOptional01 [

	self runTestNamed: 'syntax-sparql3/empty-optional-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3EmptyOptional02 [

	self runTestNamed: 'syntax-sparql3/empty-optional-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3FilterMissingParens [

	self runTestNamed: 'syntax-sparql3/filter-missing-parens'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3LoneList [

	self runTestNamed: 'syntax-sparql3/lone-list'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3LoneNode [

	self runTestNamed: 'syntax-sparql3/lone-node'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3Syn01 [

	self runTestNamed: 'syntax-sparql3/syn-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3Syn02 [

	self runTestNamed: 'syntax-sparql3/syn-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3Syn03 [

	self runTestNamed: 'syntax-sparql3/syn-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3Syn04 [

	self runTestNamed: 'syntax-sparql3/syn-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3Syn05 [

	self runTestNamed: 'syntax-sparql3/syn-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3Syn06 [

	self runTestNamed: 'syntax-sparql3/syn-06'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3Syn07 [

	self runTestNamed: 'syntax-sparql3/syn-07'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3Syn08 [

	self runTestNamed: 'syntax-sparql3/syn-08'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad01 [

	self runTestNamed: 'syntax-sparql3/syn-bad-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad02 [

	self runTestNamed: 'syntax-sparql3/syn-bad-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad03 [

	self runTestNamed: 'syntax-sparql3/syn-bad-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad04 [

	self runTestNamed: 'syntax-sparql3/syn-bad-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad05 [

	self runTestNamed: 'syntax-sparql3/syn-bad-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad06 [

	self runTestNamed: 'syntax-sparql3/syn-bad-06'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad07 [

	self runTestNamed: 'syntax-sparql3/syn-bad-07'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad08 [

	self runTestNamed: 'syntax-sparql3/syn-bad-08'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad09 [

	self runTestNamed: 'syntax-sparql3/syn-bad-09'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad10 [

	self runTestNamed: 'syntax-sparql3/syn-bad-10'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad11 [

	self runTestNamed: 'syntax-sparql3/syn-bad-11'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad12 [

	self runTestNamed: 'syntax-sparql3/syn-bad-12'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad13 [

	self runTestNamed: 'syntax-sparql3/syn-bad-13'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad14 [

	self runTestNamed: 'syntax-sparql3/syn-bad-14'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad15 [

	self runTestNamed: 'syntax-sparql3/syn-bad-15'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad16 [

	self runTestNamed: 'syntax-sparql3/syn-bad-16'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad17 [

	self runTestNamed: 'syntax-sparql3/syn-bad-17'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad18 [

	self runTestNamed: 'syntax-sparql3/syn-bad-18'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad19 [

	self runTestNamed: 'syntax-sparql3/syn-bad-19'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad20 [

	self runTestNamed: 'syntax-sparql3/syn-bad-20'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad21 [

	self runTestNamed: 'syntax-sparql3/syn-bad-21'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad22 [

	self runTestNamed: 'syntax-sparql3/syn-bad-22'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad23 [

	self runTestNamed: 'syntax-sparql3/syn-bad-23'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad24 [

	self runTestNamed: 'syntax-sparql3/syn-bad-24'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad25 [

	self runTestNamed: 'syntax-sparql3/syn-bad-25'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad26 [

	self runTestNamed: 'syntax-sparql3/syn-bad-26'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad27 [

	self runTestNamed: 'syntax-sparql3/syn-bad-27'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad28 [

	self runTestNamed: 'syntax-sparql3/syn-bad-28'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad29 [

	self runTestNamed: 'syntax-sparql3/syn-bad-29'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad30 [

	self runTestNamed: 'syntax-sparql3/syn-bad-30'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql3SynBad31 [

	self runTestNamed: 'syntax-sparql3/syn-bad-31'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql4Syn09 [

	self runTestNamed: 'syntax-sparql4/syn-09'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql4Syn10 [

	self runTestNamed: 'syntax-sparql4/syn-10'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql4Syn11 [

	self runTestNamed: 'syntax-sparql4/syn-11'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql4SynBad34 [

	self runTestNamed: 'syntax-sparql4/syn-bad-34'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql4SynBad35 [

	self runTestNamed: 'syntax-sparql4/syn-bad-35'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql4SynBad36 [

	self runTestNamed: 'syntax-sparql4/syn-bad-36'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql4SynBad37 [

	self runTestNamed: 'syntax-sparql4/syn-bad-37'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql4SynBad38 [

	self runTestNamed: 'syntax-sparql4/syn-bad-38'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql4SynBadGRAPHBreaksBGP [

	self runTestNamed: 'syntax-sparql4/syn-bad-GRAPH-breaks-BGP'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql4SynBadOPTBreaksBGP [

	self runTestNamed: 'syntax-sparql4/syn-bad-OPT-breaks-BGP'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql4SynBadUNIONBreaksBGP [

	self runTestNamed: 'syntax-sparql4/syn-bad-UNION-breaks-BGP'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql4SynLeadingDigitsInPrefixedNames [

	self runTestNamed: 'syntax-sparql4/syn-leading-digits-in-prefixed-names'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql5SyntaxReduced01 [

	self runTestNamed: 'syntax-sparql5/syntax-reduced-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testSyntaxSparql5SyntaxReduced02 [

	self runTestNamed: 'syntax-sparql5/syntax-reduced-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTripleMatchDawgTriplePattern001 [

	self runTestNamed: 'triple-match/dawg-triple-pattern-001'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTripleMatchDawgTriplePattern002 [

	self runTestNamed: 'triple-match/dawg-triple-pattern-002'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTripleMatchDawgTriplePattern003 [

	self runTestNamed: 'triple-match/dawg-triple-pattern-003'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTripleMatchDawgTriplePattern004 [

	self runTestNamed: 'triple-match/dawg-triple-pattern-004'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion01 [

	self runTestNamed: 'type-promotion/type-promotion-01'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion02 [

	self runTestNamed: 'type-promotion/type-promotion-02'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion03 [

	self runTestNamed: 'type-promotion/type-promotion-03'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion04 [

	self runTestNamed: 'type-promotion/type-promotion-04'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion05 [

	self runTestNamed: 'type-promotion/type-promotion-05'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion06 [

	self runTestNamed: 'type-promotion/type-promotion-06'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion07 [

	self runTestNamed: 'type-promotion/type-promotion-07'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion08 [

	self runTestNamed: 'type-promotion/type-promotion-08'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion09 [

	self runTestNamed: 'type-promotion/type-promotion-09'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion10 [

	self runTestNamed: 'type-promotion/type-promotion-10'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion11 [

	self runTestNamed: 'type-promotion/type-promotion-11'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion12 [

	self runTestNamed: 'type-promotion/type-promotion-12'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion13 [

	self runTestNamed: 'type-promotion/type-promotion-13'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion14 [

	self runTestNamed: 'type-promotion/type-promotion-14'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion15 [

	self runTestNamed: 'type-promotion/type-promotion-15'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion16 [

	self runTestNamed: 'type-promotion/type-promotion-16'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion17 [

	self runTestNamed: 'type-promotion/type-promotion-17'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion18 [

	self runTestNamed: 'type-promotion/type-promotion-18'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion19 [

	self runTestNamed: 'type-promotion/type-promotion-19'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion20 [

	self runTestNamed: 'type-promotion/type-promotion-20'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion21 [

	self runTestNamed: 'type-promotion/type-promotion-21'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion22 [

	self runTestNamed: 'type-promotion/type-promotion-22'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion23 [

	self runTestNamed: 'type-promotion/type-promotion-23'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion24 [

	self runTestNamed: 'type-promotion/type-promotion-24'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion25 [

	self runTestNamed: 'type-promotion/type-promotion-25'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion26 [

	self runTestNamed: 'type-promotion/type-promotion-26'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion27 [

	self runTestNamed: 'type-promotion/type-promotion-27'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion28 [

	self runTestNamed: 'type-promotion/type-promotion-28'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion29 [

	self runTestNamed: 'type-promotion/type-promotion-29'
]

{ #category : 'generated tests' }
LDSparql10W3cTest >> testTypePromotionTypePromotion30 [

	self runTestNamed: 'type-promotion/type-promotion-30'
]
