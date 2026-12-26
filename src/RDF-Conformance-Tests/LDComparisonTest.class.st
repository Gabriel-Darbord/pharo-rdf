"
I compare the answers of this project with those of Oxigraph and RDFLib, for many random queries over random graphs.

The script scripts/random-queries.py makes the queries and asks the two libraries. It writes a file, and the environment variable RDF_COMPARISON_FILE names it for me. Without the variable I am skipped, as Python is not needed for the other tests.

	LDComparisonTest new differencesIn: '/tmp/cases.json' asFileReference

An answer must be the same as that of one library at least. The cases where it is like neither are in my method explained, with the reason. They are those of the seed 1, which the script takes when it is given none.
"
Class {
	#name : 'LDComparisonTest',
	#superclass : 'TestCase',
	#category : 'RDF-Conformance-Tests-Comparison',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Comparison'
}

{ #category : 'running' }
LDComparisonTest >> answerOf: aCase with: aString [
	"The string is what limits the solutions, or an empty one."

	^ (LDDataset fromTriG: (aCase at: 'data')) query: (aCase at: 'query') , aString
]

{ #category : 'running' }
LDComparisonTest >> areSolutionsOf: aCase sameAs: aString [

	| found expected |
	found := self answerOf: aCase with: ''.
	expected := LDResultFormat json read: aString.
	^ found variables asSet = expected variables asSet and: [
			  ((LDSolutionFacts of: found) isIsomorphicTo: (LDSolutionFacts of: expected)) and: [
				  self isPart: (aCase at: 'limits') of: found from: aCase ] ]
]

{ #category : 'running' }
LDComparisonTest >> casesIn: aFileReference [

	^ (self contentsOf: aFileReference) at: 'cases'
]

{ #category : 'running' }
LDComparisonTest >> checks [

	^ Dictionary newFromPairs: #( 'ask' #isTruthOf:sameAs: 'construct' #isGraphOf:sameAs: 'select' #areSolutionsOf:sameAs: )
]

{ #category : 'running' }
LDComparisonTest >> contentsOf: aFileReference [

	^ aFileReference readStreamDo: [ :stream | STONJSON fromStream: stream ]
]

{ #category : 'running' }
LDComparisonTest >> differencesAmong: cases [

	self denyEmpty: cases.
	^ (1 to: cases size) reject: [ :each | self isSame: (cases at: each) ]
]

{ #category : 'running' }
LDComparisonTest >> differencesIn: aFileReference [
	"The numbers of the cases whose answers are like those of neither library."

	^ self differencesAmong: (self casesIn: aFileReference)
]

{ #category : 'accessing' }
LDComparisonTest >> explained [
	"The cases of the seed 1 that are like neither library, by the section of SPARQL 1.1 Query that decides."

	^ {
		  ('18.5.1.2: COUNT leaves out the rows in which its expression has an error. Oxigraph gives no value then, and RDFLib counts them.'
		   -> #( 1246 1740 1922 2282 2556 2854 2871 )).
		  ('17.3: no operator puts one IRI before another, so <= and >= are an error.' -> #( 41 359 )).
		  ('17.4.1.7: = is an error for two literals that are not the same term, and that no operator can compare. So 1 IN (false) is an error.'
		   -> #( 1345 )).
		  ('15.1 and 18.5.1.6: a missing value comes before all others, so MAX does not take it. Oxigraph gives no value then. RDFLib writes the IRI as a text.'
		   -> #( 114 )).
		  ('15.1: the order of "a"@en and "b" is left open, so MAX can answer either.' -> #( 2324 )).
		  ('18.4: a path (:q|:q) is a union, so it gives each solution twice. Oxigraph gives it once.' -> #( 2911 )) } asDictionary
]

{ #category : 'running' }
LDComparisonTest >> has: aSolution among: solutions [
	"Another run gives other blank nodes, so I look at the other terms only."

	| terms |
	terms := self namedTermsOf: aSolution.
	^ solutions anySatisfy: [ :each | (self namedTermsOf: each) = terms ]
]

{ #category : 'running' }
LDComparisonTest >> is: anAnswer sameFor: aCase [

	^ [ self perform: (self checks at: (aCase at: 'kind')) with: aCase with: anAnswer ]
		  on: Error
		  do: [ :error |
				  aCase at: 'error' put: error description.
				  false ]
]

{ #category : 'running' }
LDComparisonTest >> isGraphOf: aCase sameAs: aString [

	^ (LDSolutionFacts withUsualNumbers: (self answerOf: aCase with: '')) isIsomorphicTo:
		  (LDSolutionFacts withUsualNumbers: (LDGraph fromNTriples: aString))
]

{ #category : 'running' }
LDComparisonTest >> isPart: limits of: solutions from: aCase [
	"The standard leaves open which solutions LIMIT gives when there is no order. So I look at their number, and whether all of them are solutions."

	| part numbers size |
	limits ifEmpty: [ ^ true ].
	part := self answerOf: aCase with: limits.
	numbers := limits substrings select: [ :each | each isAllDigits ] thenCollect: [ :each | each asInteger ].
	size := (solutions size - (numbers at: 2 ifAbsent: [ 0 ]) max: 0) min: numbers first.
	^ part size = size and: [ part allSatisfy: [ :each | self has: each among: solutions ] ]
]

{ #category : 'running' }
LDComparisonTest >> isSame: aCase [
	"Whether one of the libraries has the same answer."

	^ (aCase at: 'answers') anySatisfy: [ :answer | self is: answer sameFor: aCase ]
]

{ #category : 'running' }
LDComparisonTest >> isTruthOf: aCase sameAs: aString [

	^ (self answerOf: aCase with: '') = (LDResultFormat json read: aString)
]

{ #category : 'running' }
LDComparisonTest >> namedTermsOf: aSolution [

	^ aSolution values collect: [ :each |
			  (each isNil or: [ each isBlankNode ])
				  ifTrue: [ nil ]
				  ifFalse: [ each ] ]
]

{ #category : 'tests' }
LDComparisonTest >> testSameAnswersAsOxigraphOrRDFLib [

	| name contents |
	name := OSEnvironment current
		        at: 'RDF_COMPARISON_FILE'
		        ifAbsent: [ ^ self skip: 'RDF_COMPARISON_FILE does not name a file with cases.' ].
	contents := self contentsOf: name asFileReference.
	"The explained cases are those of the seed 1."
	self assert: (contents at: 'seed') equals: 1.
	self
		assertCollection: (self differencesAmong: (contents at: 'cases'))
		hasSameElements: (self explained values flatCollect: [ :each | each ])
]
