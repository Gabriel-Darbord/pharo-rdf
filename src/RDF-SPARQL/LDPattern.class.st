"
I am what a query looks for. The parser makes me from the text of a query, and a program can make me from messages:

	| foaf people |
	foaf := LDNamespace on: 'http://xmlns.com/foaf/0.1/'.
	people := LDPattern facts: {
		{ #person. foaf / 'name'. #name }.
		{ #person. foaf / 'age'. #age } }.
	people := people filter: #age asSparqlExpression >= 18.
	people := people optional: (LDPattern facts: { { #person. foaf / 'mbox'. #mail } }).
	(people select: #( name mail )) orderBy: #( name )

A symbol is a variable. The place of the predicate takes an LDPath too. I do not change: each message answers a new pattern. LDSparqlWriter gives my text.
"
Class {
	#name : 'LDPattern',
	#superclass : 'Object',
	#traits : 'TLDEqualParts',
	#classTraits : 'TLDEqualParts classTrait',
	#category : 'RDF-SPARQL-Patterns',
	#package : 'RDF-SPARQL',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
LDPattern class >> facts: aCollection [
	"A pattern of facts. Each is an array: a subject, a predicate or an LDPath, and an object. A symbol is a variable."

	^ LDJoin allOf: (aCollection collect: [ :each | self subject: each first verb: each second object: each third ] as: Array)
]

{ #category : 'instance creation' }
LDPattern class >> subject: aSubject verb: aVerb object: anObject [
	"The verb is a term, a variable, or an LDPath. A path of one fact is a predicate."

	| verb |
	verb := aVerb asSparqlNode.
	verb isPath ifFalse: [ ^ LDTriplePattern subject: aSubject asSparqlNode predicate: verb object: anObject asSparqlNode ].
	^ verb link
		  ifNil: [ LDPathPattern subject: aSubject asSparqlNode path: verb object: anObject asSparqlNode ]
		  ifNotNil: [ :link | LDTriplePattern subject: aSubject asSparqlNode predicate: link object: anObject asSparqlNode ]
]

{ #category : 'building' }
LDPattern >> , aPattern [
	"What fits both of us."

	^ LDJoin of: self patternsToJoin , aPattern patternsToJoin
]

{ #category : 'planning' }
LDPattern >> addStepsTo: aChain [
	"Add what finds my solutions, beginning with the values that the chain has."

	self subclassResponsibility
]

{ #category : 'querying' }
LDPattern >> ask [

	^ LDAsk on: self
]

{ #category : 'building' }
LDPattern >> bind: anObject as: aVariable [

	^ LDBind on: self variable: aVariable asSparqlNode expression: anObject asSparqlExpression
]

{ #category : 'accessing' }
LDPattern >> certainVariables [
	"The variables that have a value in each of my solutions."

	^ self variables
]

{ #category : 'querying' }
LDPattern >> construct: aCollection [
	"A query that makes these facts for each solution. They are written as in LDPattern class>>#facts:."

	^ (LDConstruct on: self) template: (LDPattern facts: aCollection) patternsToJoin
]

{ #category : 'testing' }
LDPattern >> continuesGroup [
	"Whether my text goes with the patterns written before it, as OPTIONAL does."

	^ false
]

{ #category : 'building - updates' }
LDPattern >> delete: aCollection [
	"An operation that takes out these facts for each solution."

	^ (LDModify on: self) delete: aCollection
]

{ #category : 'querying' }
LDPattern >> describe: aCollection [
	"A query for the facts about these terms and variables."

	^ (LDDescribe on: self) nodes: (aCollection collect: [ :each | each asSparqlNode ] as: Array)
]

{ #category : 'planning' }
LDPattern >> estimateIn: aChain [
	"About how many solutions I have for one row of the chain. It only serves to put patterns in a good order."

	^ self subclassResponsibility
]

{ #category : 'building' }
LDPattern >> filter: anObject [

	^ LDFilter on: self conditions: { anObject asSparqlExpression }
]

{ #category : 'building' }
LDPattern >> filterExists: aPattern [

	^ self filter: (LDExistsTest on: aPattern)
]

{ #category : 'building' }
LDPattern >> filterNotExists: aPattern [

	^ self filter: (LDExistsTest notOn: aPattern)
]

{ #category : 'building' }
LDPattern >> inGraph: aNameOrVariable [

	^ LDGraphPattern name: aNameOrVariable asSparqlNode pattern: self
]

{ #category : 'building - updates' }
LDPattern >> insert: aCollection [
	"An operation that adds these facts for each solution."

	^ (LDModify on: self) insert: aCollection
]

{ #category : 'testing' }
LDPattern >> isPath [

	^ false
]

{ #category : 'planning' }
LDPattern >> isSafeIn: aChain [
	"Whether my solutions stay right when I begin with the values that the chain has already."

	^ true
]

{ #category : 'enumerating' }
LDPattern >> mentionedVariablesDo: aBlock [
	"The same, and those that only my expressions have."

	self variablesDo: aBlock
]

{ #category : 'building' }
LDPattern >> minus: aPattern [

	^ LDMinus on: self without: aPattern
]

{ #category : 'building' }
LDPattern >> optional: aPattern [

	^ LDOptional on: self with: aPattern
]

{ #category : 'planning' }
LDPattern >> optionalConditions [
	"The conditions that belong to the OPTIONAL when I stand in its braces."

	^ #(  )
]

{ #category : 'planning' }
LDPattern >> patternWithoutOptionalConditions [

	^ self
]

{ #category : 'accessing' }
LDPattern >> patternsToJoin [

	^ { self }
]

{ #category : 'printing' }
LDPattern >> printOn: aStream [

	aStream << self class name << '(' << (LDSparqlWriter textOf: self) << ')'
]

{ #category : 'querying' }
LDPattern >> select: aCollection [
	"A query that gives these variables. An association gives the value of an expression: #total -> (LDAggregate named: 'SUM' on: #price)."

	^ (LDSelect on: self) select: aCollection
]

{ #category : 'querying' }
LDPattern >> selectAll [

	^ LDSelect on: self
]

{ #category : 'testing' }
LDPattern >> sharesGroup [
	"Whether my text can stand in braces with an OPTIONAL or a FILTER after it, and still be a pattern of its own. A FILTER belongs to all of its braces, and a subquery needs its own."

	^ true
]

{ #category : 'rewriting' }
LDPattern >> simplifiedIn: aNamer [
	"A pattern with the same solutions, with paths cut in their steps and with fewer patterns inside others."

	^ self
]

{ #category : 'accessing' }
LDPattern >> variables [
	"The variables that can have a value in my solutions."

	| found |
	found := Set new.
	self variablesDo: [ :each | found add: each ].
	^ found
]

{ #category : 'enumerating' }
LDPattern >> variablesDo: aBlock [
	"Each variable that can have a value in my solutions. One can come twice."

	self subclassResponsibility
]

{ #category : 'writing' }
LDPattern >> writeContentsOn: aSparqlWriter [
	"My text when I am all that is between two braces."

	self writeOn: aSparqlWriter
]

{ #category : 'writing' }
LDPattern >> writeOn: aSparqlWriter [
	"My text among other patterns."

	self subclassResponsibility
]

{ #category : 'building' }
LDPattern >> | aPattern [
	"What fits one of us."

	^ LDUnion of: {
			  self.
			  aPattern }
]
