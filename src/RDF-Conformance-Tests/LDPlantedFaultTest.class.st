"
I check the other tests: I put a fault in the code, and the tests must find it.

A fault is the source of a method. I put it in the place of the right one, run some tests, and put the right one back, also after an error. Neither the changes nor the package of the class know about it.

	LDPlantedFaultTest suite run
"
Class {
	#name : 'LDPlantedFaultTest',
	#superclass : 'TestCase',
	#category : 'RDF-Conformance-Tests-Support',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Support'
}

{ #category : 'running' }
LDPlantedFaultTest >> assert: aTestClass finds: aString in: aClass [
	"The tests pass, and with the fault some of them do not."

	self assert: aTestClass buildSuite run hasPassed.
	self plant: aString in: aClass during: [ self deny: aTestClass buildSuite run hasPassed ].
	self assert: aTestClass buildSuite run hasPassed
]

{ #category : 'running' }
LDPlantedFaultTest >> plant: aString in: aClass during: aBlock [

	| method selector |
	method := aClass compiler compile: aString.
	selector := method selector.
	self assert: (aClass includesSelector: selector).
	self
		with: method
		at: selector
		in: aClass
		during: aBlock
]

{ #category : 'tests' }
LDPlantedFaultTest >> testFilterOfOptionalInTheWrongPlace [
	"The filter stays in its braces, and does not see the variables before OPTIONAL."

	| fault |
	fault := 'addStepsTo: aChain

	| chain |
	aChain add: pattern.
	chain := aChain branchChain.
	chain add: addition.
	aChain addStep: (LDOptionalStep on: chain) certain: #(  ) possible: addition variables'.
	self assert: LDQueryTest finds: fault in: LDOptional.
	self assert: LDSparql10W3cTest finds: fault in: LDOptional
]

{ #category : 'tests' }
LDPlantedFaultTest >> testPathThatCountsTwice [
	"A node that has more than one way to it is given for each way."

	| fault |
	fault := 'from: aNode in: aGraph do: aBlock

	| found waiting |
	found := Set new.
	allowsNone ifTrue: [
			found add: aNode.
			aBlock value: aNode ].
	waiting := OrderedCollection with: aNode.
	[ waiting isEmpty ] whileFalse: [
			path from: waiting removeFirst in: aGraph do: [ :next |
					(found includes: next) ifFalse: [
							found add: next.
							allowsMany ifTrue: [ waiting add: next ] ].
					aBlock value: next ] ]'.
	self assert: LDQueryTest finds: fault in: LDRepeatedPath.
	self assert: LDSparql11QueryW3cTest finds: fault in: LDRepeatedPath
]

{ #category : 'tests' }
LDPlantedFaultTest >> testTwoBlankNodesTakenForOne [
	"The comparison of two graphs sees no difference between their blank nodes."

	self
		assert: LDIsomorphismTest
		finds: 'mapping

	| parts |
	parts := { left. right } collect: [ :graph |
		         | facts |
		         facts := Set new.
		         graph quadsDo: [ :subject :predicate :object :name |
				         facts add: ({ subject. predicate. object. name } collect: [ :term |
							          (term isNotNil and: [ term isBlankNode ]) ifFalse: [ term ] ]) ].
		         facts ].
	^ parts first = parts second ifTrue: [ IdentityDictionary new ]'
		in: LDIsomorphism
]

{ #category : 'tests' }
LDPlantedFaultTest >> testTwoBlankNodesWrittenWithOneLabel [

	| fault |
	fault := 'labelOf: aNode

	^ ''b'''.
	self assert: LDTurtleTest finds: fault in: LDWriter
]

{ #category : 'running' }
LDPlantedFaultTest >> with: aMethod at: aSelector in: aClass during: aBlock [

	| right |
	right := aClass compiledMethodAt: aSelector.
	aClass addSelectorSilently: aSelector withMethod: aMethod.
	aBlock ensure: [ aClass addSelectorSilently: aSelector withMethod: right ]
]
