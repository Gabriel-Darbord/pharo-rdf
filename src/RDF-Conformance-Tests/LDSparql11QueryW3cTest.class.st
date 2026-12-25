"
I run the tests of SPARQL 1.1 Query.
"
Class {
	#name : 'LDSparql11QueryW3cTest',
	#superclass : 'LDSparqlW3cTest',
	#category : 'RDF-Conformance-Tests-SPARQL',
	#package : 'RDF-Conformance-Tests',
	#tag : 'SPARQL'
}

{ #category : 'accessing' }
LDSparql11QueryW3cTest class >> manifestPath [

	^ 'rdf-tests/sparql/sparql11/manifest-sparql11-query.ttl'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAgg01 [

	self runTestNamed: 'aggregates/agg01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAgg02 [

	self runTestNamed: 'aggregates/agg02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAgg03 [

	self runTestNamed: 'aggregates/agg03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAgg04 [

	self runTestNamed: 'aggregates/agg04'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAgg05 [

	self runTestNamed: 'aggregates/agg05'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAgg06 [

	self runTestNamed: 'aggregates/agg06'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAgg07 [

	self runTestNamed: 'aggregates/agg07'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAgg08 [

	self runTestNamed: 'aggregates/agg08'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAgg08b [

	self runTestNamed: 'aggregates/agg08b'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAgg09 [

	self runTestNamed: 'aggregates/agg09'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAgg10 [

	self runTestNamed: 'aggregates/agg10'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAgg11 [

	self runTestNamed: 'aggregates/agg11'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAgg12 [

	self runTestNamed: 'aggregates/agg12'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggAvg01 [

	self runTestNamed: 'aggregates/agg-avg-01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggAvg02 [

	self runTestNamed: 'aggregates/agg-avg-02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggAvg03 [

	self runTestNamed: 'aggregates/agg-avg-03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggAvgDistinct [

	self runTestNamed: 'aggregates/agg-avg-distinct'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggCountDistinct [

	self runTestNamed: 'aggregates/agg-count-distinct'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggCountRowsDistinct [

	self runTestNamed: 'aggregates/agg-count-rows-distinct'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggEmptyGroupCount1 [

	self runTestNamed: 'aggregates/agg-empty-group-count-1'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggEmptyGroupCount2 [

	self runTestNamed: 'aggregates/agg-empty-group-count-2'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggEmptyGroupCountGraph [

	self runTestNamed: 'aggregates/agg-empty-group-count-graph'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggEmptyGroupMax1 [

	self runTestNamed: 'aggregates/agg-empty-group-max-1'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggEmptyGroupMax2 [

	self runTestNamed: 'aggregates/agg-empty-group-max-2'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggErr01 [

	self runTestNamed: 'aggregates/agg-err-01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggErr02 [

	self runTestNamed: 'aggregates/agg-err-02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggGroupBuiltin [

	self runTestNamed: 'aggregates/agg-group-builtin'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggGroupFn [

	self runTestNamed: 'aggregates/agg-group-fn'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggGroupconcat01 [

	self runTestNamed: 'aggregates/agg-groupconcat-01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggGroupconcat02 [

	self runTestNamed: 'aggregates/agg-groupconcat-02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggGroupconcat03 [

	self runTestNamed: 'aggregates/agg-groupconcat-03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggGroupconcat04 [

	self runTestNamed: 'aggregates/agg-groupconcat-04'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggGroupconcat05 [

	self runTestNamed: 'aggregates/agg-groupconcat-05'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggGroupconcat06 [

	self runTestNamed: 'aggregates/agg-groupconcat-06'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggGroupconcatDistinct [

	self runTestNamed: 'aggregates/agg-groupconcat-distinct'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggMax01 [

	self runTestNamed: 'aggregates/agg-max-01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggMax02 [

	self runTestNamed: 'aggregates/agg-max-02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggMaxDistinct [

	self runTestNamed: 'aggregates/agg-max-distinct'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggMin01 [

	self runTestNamed: 'aggregates/agg-min-01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggMin02 [

	self runTestNamed: 'aggregates/agg-min-02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggMinDistinct [

	self runTestNamed: 'aggregates/agg-min-distinct'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggMultipleHaving [

	self runTestNamed: 'aggregates/agg-multiple-having'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggSample01 [

	self runTestNamed: 'aggregates/agg-sample-01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggSampleDistinct [

	self runTestNamed: 'aggregates/agg-sample-distinct'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggSum01 [

	self runTestNamed: 'aggregates/agg-sum-01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggSum02 [

	self runTestNamed: 'aggregates/agg-sum-02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testAggregatesAggSumDistinct [

	self runTestNamed: 'aggregates/agg-sum-distinct'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindBind01 [

	self runTestNamed: 'bind/bind01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindBind02 [

	self runTestNamed: 'bind/bind02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindBind03 [

	self runTestNamed: 'bind/bind03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindBind04 [

	self runTestNamed: 'bind/bind04'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindBind05 [

	self runTestNamed: 'bind/bind05'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindBind06 [

	self runTestNamed: 'bind/bind06'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindBind07 [

	self runTestNamed: 'bind/bind07'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindBind08 [

	self runTestNamed: 'bind/bind08'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindBind10 [

	self runTestNamed: 'bind/bind10'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindBind11 [

	self runTestNamed: 'bind/bind11'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsGraph [

	self runTestNamed: 'bindings/graph'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsGraphFromNamed1 [

	self runTestNamed: 'bindings/graph-from-named-1'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsGraphFromNamed2 [

	self runTestNamed: 'bindings/graph-from-named-2'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsGraphFromNamed3 [

	self runTestNamed: 'bindings/graph-from-named-3'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsGraphNoVar [

	self runTestNamed: 'bindings/graph-no-var'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsInline1 [

	self runTestNamed: 'bindings/inline1'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsInline2 [

	self runTestNamed: 'bindings/inline2'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValues1 [

	self runTestNamed: 'bindings/values1'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValues2 [

	self runTestNamed: 'bindings/values2'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValues3 [

	self runTestNamed: 'bindings/values3'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValues4 [

	self runTestNamed: 'bindings/values4'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValues5 [

	self runTestNamed: 'bindings/values5'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValues6 [

	self runTestNamed: 'bindings/values6'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValues7 [

	self runTestNamed: 'bindings/values7'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValues8 [

	self runTestNamed: 'bindings/values8'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesAsk [

	self runTestNamed: 'bindings/values-ask'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesConstruct [

	self runTestNamed: 'bindings/values-construct'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesConstructGroupBy [

	self runTestNamed: 'bindings/values-construct-group-by'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesConstructLimit [

	self runTestNamed: 'bindings/values-construct-limit'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesDistinct [

	self runTestNamed: 'bindings/values-distinct'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesGroupByJoin [

	self runTestNamed: 'bindings/values-group-by-join'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesGroupByProjection [

	self runTestNamed: 'bindings/values-group-by-projection'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesGroupBySelectExpression [

	self runTestNamed: 'bindings/values-group-by-select-expression'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesGroupOrderBy [

	self runTestNamed: 'bindings/values-group-order-by'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesNoVarsNoRows [

	self runTestNamed: 'bindings/values-no-vars-no-rows'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesNoVarsTwoRows [

	self runTestNamed: 'bindings/values-no-vars-two-rows'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesOffsetLimit [

	self runTestNamed: 'bindings/values-offset-limit'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesOrderBy [

	self runTestNamed: 'bindings/values-order-by'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesSelectStar [

	self runTestNamed: 'bindings/values-select-star'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testBindingsValuesSubqueryOffsetLimit [

	self runTestNamed: 'bindings/values-subquery-offset-limit'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testCastCastBool [

	self runTestNamed: 'cast/cast-bool'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testCastCastDecimal [

	self runTestNamed: 'cast/cast-decimal'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testCastCastDouble [

	self runTestNamed: 'cast/cast-double'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testCastCastFloat [

	self runTestNamed: 'cast/cast-float'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testCastCastInt [

	self runTestNamed: 'cast/cast-int'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testCastCastString [

	self runTestNamed: 'cast/cast-string'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testConstructConstructlist [

	self runTestNamed: 'construct/constructlist'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testConstructConstructwhere01 [

	self runTestNamed: 'construct/constructwhere01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testConstructConstructwhere02 [

	self runTestNamed: 'construct/constructwhere02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testConstructConstructwhere03 [

	self runTestNamed: 'construct/constructwhere03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testConstructConstructwhere04 [

	self runTestNamed: 'construct/constructwhere04'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testConstructConstructwhere05 [

	self runTestNamed: 'construct/constructwhere05'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testConstructConstructwhere06 [

	self runTestNamed: 'construct/constructwhere06'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testExistsExists01 [

	self runTestNamed: 'exists/exists01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testExistsExists02 [

	self runTestNamed: 'exists/exists02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testExistsExists03 [

	self runTestNamed: 'exists/exists03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testExistsExists04 [

	self runTestNamed: 'exists/exists04'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testExistsExists05 [

	self runTestNamed: 'exists/exists05'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testExistsExistsGraphVariable [

	self runTestNamed: 'exists/exists-graph-variable'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsAbs01 [

	self runTestNamed: 'functions/abs01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsBnode01 [

	self runTestNamed: 'functions/bnode01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsBnode02 [

	self runTestNamed: 'functions/bnode02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsCeil01 [

	self runTestNamed: 'functions/ceil01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsCoalesce01 [

	self runTestNamed: 'functions/coalesce01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsCoalesceEmpty [

	self runTestNamed: 'functions/coalesce-empty'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsConcat01 [

	self runTestNamed: 'functions/concat01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsConcat02 [

	self runTestNamed: 'functions/concat02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsConcatEmpty [

	self runTestNamed: 'functions/concat-empty'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsConcatSingle [

	self runTestNamed: 'functions/concat-single'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsContains01 [

	self runTestNamed: 'functions/contains01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsDay [

	self runTestNamed: 'functions/day'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsEncode01 [

	self runTestNamed: 'functions/encode01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsEncode01NonBmp [

	self runTestNamed: 'functions/encode01-non-bmp'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsEnds01 [

	self runTestNamed: 'functions/ends01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsFloor01 [

	self runTestNamed: 'functions/floor01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsHours [

	self runTestNamed: 'functions/hours'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsIf01 [

	self runTestNamed: 'functions/if01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsIf02 [

	self runTestNamed: 'functions/if02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsIn01 [

	self runTestNamed: 'functions/in01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsIn02 [

	self runTestNamed: 'functions/in02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsIri01 [

	self runTestNamed: 'functions/iri01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsIri02 [

	self runTestNamed: 'functions/iri02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsIsnumeric01 [

	self runTestNamed: 'functions/isnumeric01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsLcase01 [

	self runTestNamed: 'functions/lcase01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsLcase01NonBmp [

	self runTestNamed: 'functions/lcase01-non-bmp'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsLength01 [

	self runTestNamed: 'functions/length01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsLength01NonBmp [

	self runTestNamed: 'functions/length01-non-bmp'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsMd501 [

	self runTestNamed: 'functions/md5-01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsMd502 [

	self runTestNamed: 'functions/md5-02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsMinutes [

	self runTestNamed: 'functions/minutes'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsMonth [

	self runTestNamed: 'functions/month'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsNotin01 [

	self runTestNamed: 'functions/notin01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsNotin02 [

	self runTestNamed: 'functions/notin02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsNow01 [

	self runTestNamed: 'functions/now01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsPlus1Corrected [

	self runTestNamed: 'functions/plus-1-corrected'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsPlus2Corrected [

	self runTestNamed: 'functions/plus-2-corrected'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsRand01 [

	self runTestNamed: 'functions/rand01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsReplace01 [

	self runTestNamed: 'functions/replace01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsReplace02 [

	self runTestNamed: 'functions/replace02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsReplace03 [

	self runTestNamed: 'functions/replace03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsReplaceCaseInsensitive [

	self runTestNamed: 'functions/replace-case-insensitive'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsRound01 [

	self runTestNamed: 'functions/round01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsSeconds [

	self runTestNamed: 'functions/seconds'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsSha101 [

	self runTestNamed: 'functions/sha1-01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsSha102 [

	self runTestNamed: 'functions/sha1-02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsSha25601 [

	self runTestNamed: 'functions/sha256-01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsSha25602 [

	self runTestNamed: 'functions/sha256-02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsSha38401 [

	self runTestNamed: 'functions/sha384-01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsSha38402 [

	self runTestNamed: 'functions/sha384-02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsSha51201 [

	self runTestNamed: 'functions/sha512-01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsSha51202 [

	self runTestNamed: 'functions/sha512-02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsStarts01 [

	self runTestNamed: 'functions/starts01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsStrafter01a [

	self runTestNamed: 'functions/strafter01a'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsStrafter02 [

	self runTestNamed: 'functions/strafter02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsStrbefore01a [

	self runTestNamed: 'functions/strbefore01a'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsStrbefore02 [

	self runTestNamed: 'functions/strbefore02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsStrdt01 [

	self runTestNamed: 'functions/strdt01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsStrdt02 [

	self runTestNamed: 'functions/strdt02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsStrdt03Rdf11 [

	self runTestNamed: 'functions/strdt03-rdf11'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsStrlang01 [

	self runTestNamed: 'functions/strlang01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsStrlang02 [

	self runTestNamed: 'functions/strlang02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsStrlang03Rdf11 [

	self runTestNamed: 'functions/strlang03-rdf11'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsStrlang04 [

	self runTestNamed: 'functions/strlang04'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsStruuid01 [

	self runTestNamed: 'functions/struuid01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsSubstring01 [

	self runTestNamed: 'functions/substring01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsSubstring01NonBmp [

	self runTestNamed: 'functions/substring01-non-bmp'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsSubstring02 [

	self runTestNamed: 'functions/substring02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsSubstring02NonBmp [

	self runTestNamed: 'functions/substring02-non-bmp'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsTimezone [

	self runTestNamed: 'functions/timezone'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsTz [

	self runTestNamed: 'functions/tz'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsUcase01 [

	self runTestNamed: 'functions/ucase01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsUcase01NonBmp [

	self runTestNamed: 'functions/ucase01-non-bmp'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsUuid01 [

	self runTestNamed: 'functions/uuid01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsUuid02 [

	self runTestNamed: 'functions/uuid02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testFunctionsYear [

	self runTestNamed: 'functions/year'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testGroupingGroup01 [

	self runTestNamed: 'grouping/group01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testGroupingGroup03 [

	self runTestNamed: 'grouping/group03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testGroupingGroup04 [

	self runTestNamed: 'grouping/group04'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testGroupingGroup05 [

	self runTestNamed: 'grouping/group05'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testGroupingGroup06 [

	self runTestNamed: 'grouping/group06'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testGroupingGroup07 [

	self runTestNamed: 'grouping/group07'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testNegationExists01 [

	self runTestNamed: 'negation/exists-01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testNegationExists02 [

	self runTestNamed: 'negation/exists-02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testNegationFullMinuend [

	self runTestNamed: 'negation/full-minuend'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testNegationGraphMinus [

	self runTestNamed: 'negation/graph-minus'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testNegationPartialMinuend [

	self runTestNamed: 'negation/partial-minuend'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testNegationSetEquals1 [

	self runTestNamed: 'negation/set-equals-1'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testNegationSubset01 [

	self runTestNamed: 'negation/subset-01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testNegationSubset02 [

	self runTestNamed: 'negation/subset-02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testNegationSubset03 [

	self runTestNamed: 'negation/subset-03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testNegationSubsetByExclusionMinus1 [

	self runTestNamed: 'negation/subset-by-exclusion-minus-1'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testNegationSubsetByExclusionNex1 [

	self runTestNamed: 'negation/subset-by-exclusion-nex-1'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testNegationTemporalProximityByExclusionNex1 [

	self runTestNamed: 'negation/temporal-proximity-by-exclusion-nex-1'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testProjectExpressionProjexp01 [

	self runTestNamed: 'project-expression/projexp01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testProjectExpressionProjexp02 [

	self runTestNamed: 'project-expression/projexp02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testProjectExpressionProjexp03 [

	self runTestNamed: 'project-expression/projexp03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testProjectExpressionProjexp04 [

	self runTestNamed: 'project-expression/projexp04'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testProjectExpressionProjexp05 [

	self runTestNamed: 'project-expression/projexp05'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testProjectExpressionProjexp06 [

	self runTestNamed: 'project-expression/projexp06'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testProjectExpressionProjexp07 [

	self runTestNamed: 'project-expression/projexp07'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathNpsA [

	self runTestNamed: 'property-path/nps_a'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathNpsAInverse [

	self runTestNamed: 'property-path/nps_a_inverse'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathNpsDirectAndInverse [

	self runTestNamed: 'property-path/nps_direct_and_inverse'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathNpsInverse [

	self runTestNamed: 'property-path/nps_inverse'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp01 [

	self runTestNamed: 'property-path/pp01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp02 [

	self runTestNamed: 'property-path/pp02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp03 [

	self runTestNamed: 'property-path/pp03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp06 [

	self runTestNamed: 'property-path/pp06'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp07 [

	self runTestNamed: 'property-path/pp07'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp08 [

	self runTestNamed: 'property-path/pp08'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp09 [

	self runTestNamed: 'property-path/pp09'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp10 [

	self runTestNamed: 'property-path/pp10'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp11 [

	self runTestNamed: 'property-path/pp11'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp12 [

	self runTestNamed: 'property-path/pp12'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp14 [

	self runTestNamed: 'property-path/pp14'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp16 [

	self runTestNamed: 'property-path/pp16'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp21 [

	self runTestNamed: 'property-path/pp21'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp23 [

	self runTestNamed: 'property-path/pp23'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp25 [

	self runTestNamed: 'property-path/pp25'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp28a [

	self runTestNamed: 'property-path/pp28a'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp30 [

	self runTestNamed: 'property-path/pp30'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp31 [

	self runTestNamed: 'property-path/pp31'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp32 [

	self runTestNamed: 'property-path/pp32'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp33 [

	self runTestNamed: 'property-path/pp33'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp34 [

	self runTestNamed: 'property-path/pp34'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp35 [

	self runTestNamed: 'property-path/pp35'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp36 [

	self runTestNamed: 'property-path/pp36'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathPp37 [

	self runTestNamed: 'property-path/pp37'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathValuesAndPath [

	self runTestNamed: 'property-path/values_and_path'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathZeroOrMoreSetEnd [

	self runTestNamed: 'property-path/zero_or_more_set_end'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathZeroOrMoreSetStart [

	self runTestNamed: 'property-path/zero_or_more_set_start'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathZeroOrOneSetEnd [

	self runTestNamed: 'property-path/zero_or_one_set_end'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testPropertyPathZeroOrOneSetStart [

	self runTestNamed: 'property-path/zero_or_one_set_start'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery01 [

	self runTestNamed: 'subquery/subquery01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery02 [

	self runTestNamed: 'subquery/subquery02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery03 [

	self runTestNamed: 'subquery/subquery03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery04 [

	self runTestNamed: 'subquery/subquery04'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery05 [

	self runTestNamed: 'subquery/subquery05'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery06 [

	self runTestNamed: 'subquery/subquery06'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery07 [

	self runTestNamed: 'subquery/subquery07'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery08 [

	self runTestNamed: 'subquery/subquery08'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery09 [

	self runTestNamed: 'subquery/subquery09'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery10 [

	self runTestNamed: 'subquery/subquery10'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery11 [

	self runTestNamed: 'subquery/subquery11'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery12 [

	self runTestNamed: 'subquery/subquery12'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery13 [

	self runTestNamed: 'subquery/subquery13'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery14 [

	self runTestNamed: 'subquery/subquery14'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery15 [

	self runTestNamed: 'subquery/subquery15'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSubquerySubquery16 [

	self runTestNamed: 'subquery/subquery16'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest1 [

	self runTestNamed: 'syntax-query/test_1'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest10 [

	self runTestNamed: 'syntax-query/test_10'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest11 [

	self runTestNamed: 'syntax-query/test_11'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest12 [

	self runTestNamed: 'syntax-query/test_12'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest13 [

	self runTestNamed: 'syntax-query/test_13'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest14 [

	self runTestNamed: 'syntax-query/test_14'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest15 [

	self runTestNamed: 'syntax-query/test_15'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest16 [

	self runTestNamed: 'syntax-query/test_16'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest17 [

	self runTestNamed: 'syntax-query/test_17'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest18 [

	self runTestNamed: 'syntax-query/test_18'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest19 [

	self runTestNamed: 'syntax-query/test_19'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest2 [

	self runTestNamed: 'syntax-query/test_2'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest20 [

	self runTestNamed: 'syntax-query/test_20'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest21 [

	self runTestNamed: 'syntax-query/test_21'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest22 [

	self runTestNamed: 'syntax-query/test_22'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest23 [

	self runTestNamed: 'syntax-query/test_23'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest24 [

	self runTestNamed: 'syntax-query/test_24'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest25 [

	self runTestNamed: 'syntax-query/test_25'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest26 [

	self runTestNamed: 'syntax-query/test_26'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest27 [

	self runTestNamed: 'syntax-query/test_27'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest28 [

	self runTestNamed: 'syntax-query/test_28'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest29 [

	self runTestNamed: 'syntax-query/test_29'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest3 [

	self runTestNamed: 'syntax-query/test_3'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest30 [

	self runTestNamed: 'syntax-query/test_30'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest31 [

	self runTestNamed: 'syntax-query/test_31'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest32 [

	self runTestNamed: 'syntax-query/test_32'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest33 [

	self runTestNamed: 'syntax-query/test_33'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest34 [

	self runTestNamed: 'syntax-query/test_34'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest35a [

	self runTestNamed: 'syntax-query/test_35a'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest36a [

	self runTestNamed: 'syntax-query/test_36a'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest38a [

	self runTestNamed: 'syntax-query/test_38a'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest4 [

	self runTestNamed: 'syntax-query/test_4'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest40 [

	self runTestNamed: 'syntax-query/test_40'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest41 [

	self runTestNamed: 'syntax-query/test_41'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest42 [

	self runTestNamed: 'syntax-query/test_42'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest43 [

	self runTestNamed: 'syntax-query/test_43'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest44 [

	self runTestNamed: 'syntax-query/test_44'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest45 [

	self runTestNamed: 'syntax-query/test_45'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest46 [

	self runTestNamed: 'syntax-query/test_46'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest47 [

	self runTestNamed: 'syntax-query/test_47'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest48 [

	self runTestNamed: 'syntax-query/test_48'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest49 [

	self runTestNamed: 'syntax-query/test_49'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest5 [

	self runTestNamed: 'syntax-query/test_5'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest50 [

	self runTestNamed: 'syntax-query/test_50'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest51 [

	self runTestNamed: 'syntax-query/test_51'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest53 [

	self runTestNamed: 'syntax-query/test_53'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest54 [

	self runTestNamed: 'syntax-query/test_54'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest55 [

	self runTestNamed: 'syntax-query/test_55'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest56 [

	self runTestNamed: 'syntax-query/test_56'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest57 [

	self runTestNamed: 'syntax-query/test_57'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest58 [

	self runTestNamed: 'syntax-query/test_58'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest59 [

	self runTestNamed: 'syntax-query/test_59'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest6 [

	self runTestNamed: 'syntax-query/test_6'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest60 [

	self runTestNamed: 'syntax-query/test_60'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest61a [

	self runTestNamed: 'syntax-query/test_61a'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest62a [

	self runTestNamed: 'syntax-query/test_62a'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest63 [

	self runTestNamed: 'syntax-query/test_63'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest64 [

	self runTestNamed: 'syntax-query/test_64'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest65 [

	self runTestNamed: 'syntax-query/test_65'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest66 [

	self runTestNamed: 'syntax-query/test_66'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest7 [

	self runTestNamed: 'syntax-query/test_7'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest8 [

	self runTestNamed: 'syntax-query/test_8'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTest9 [

	self runTestNamed: 'syntax-query/test_9'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestBadValuesTooFew [

	self runTestNamed: 'syntax-query/test_bad_values_too_few'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestBadValuesTooMany [

	self runTestNamed: 'syntax-query/test_bad_values_too_many'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestCodepointBoundaries04 [

	self runTestNamed: 'syntax-query/test_codepoint_boundaries_04'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestCodepointBoundariesEscaped05 [

	self runTestNamed: 'syntax-query/test_codepoint_boundaries_escaped_05'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestCodepointEscape01 [

	self runTestNamed: 'syntax-query/test_codepoint_escape_01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestCodepointEscapeBad02 [

	self runTestNamed: 'syntax-query/test_codepoint_escape_bad_02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestCodepointEscapeBad03 [

	self runTestNamed: 'syntax-query/test_codepoint_escape_bad_03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestCodepointInvalidEscapedBad06 [

	self runTestNamed: 'syntax-query/test_codepoint_invalid_escaped_bad_06'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestGroupByValuesScope01 [

	self runTestNamed: 'syntax-query/test_group_by_values_scope_01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestGroupByValuesScope02 [

	self runTestNamed: 'syntax-query/test_group_by_values_scope_02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestGroupByValuesScope03 [

	self runTestNamed: 'syntax-query/test_group_by_values_scope_03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPn01 [

	self runTestNamed: 'syntax-query/test_pn_01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPn02 [

	self runTestNamed: 'syntax-query/test_pn_02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPn03 [

	self runTestNamed: 'syntax-query/test_pn_03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPn04 [

	self runTestNamed: 'syntax-query/test_pn_04'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPn05 [

	self runTestNamed: 'syntax-query/test_pn_05'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPn06 [

	self runTestNamed: 'syntax-query/test_pn_06'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPn07 [

	self runTestNamed: 'syntax-query/test_pn_07'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPn08 [

	self runTestNamed: 'syntax-query/test_pn_08'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPn09 [

	self runTestNamed: 'syntax-query/test_pn_09'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPnBad01 [

	self runTestNamed: 'syntax-query/test_pn_bad_01'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPnBad02 [

	self runTestNamed: 'syntax-query/test_pn_bad_02'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPnBad03 [

	self runTestNamed: 'syntax-query/test_pn_bad_03'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPnBad04 [

	self runTestNamed: 'syntax-query/test_pn_bad_04'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPnBad05 [

	self runTestNamed: 'syntax-query/test_pn_bad_05'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPnBad06 [

	self runTestNamed: 'syntax-query/test_pn_bad_06'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPnBad07 [

	self runTestNamed: 'syntax-query/test_pn_bad_07'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPnBad08 [

	self runTestNamed: 'syntax-query/test_pn_bad_08'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPnBad09 [

	self runTestNamed: 'syntax-query/test_pn_bad_09'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPnBad10 [

	self runTestNamed: 'syntax-query/test_pn_bad_10'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPnBad11 [

	self runTestNamed: 'syntax-query/test_pn_bad_11'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPnBad12 [

	self runTestNamed: 'syntax-query/test_pn_bad_12'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPnBad13 [

	self runTestNamed: 'syntax-query/test_pn_bad_13'
]

{ #category : 'generated tests' }
LDSparql11QueryW3cTest >> testSyntaxQueryTestPpColl [

	self runTestNamed: 'syntax-query/test_pp_coll'
]
