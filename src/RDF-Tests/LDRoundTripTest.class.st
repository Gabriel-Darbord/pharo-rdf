Class {
	#name : 'LDRoundTripTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-Formats',
	#package : 'RDF-Tests',
	#tag : 'Formats'
}

{ #category : 'asserting' }
LDRoundTripTest >> assertRoundTripOf: aFormat with: aBlock [

	self rounds timesRepeat: [
			| facts text read |
			facts := aBlock value.
			text := aFormat stringOf: facts.
			read := aFormat read: text into: facts class new base: nil.
			self assert: (read isIsomorphicTo: facts) description: [ 'Read back as other facts: ' , text ] ]
]

{ #category : 'private' }
LDRoundTripTest >> readDamaged: aText as: aFormat [

	[ aFormat read: aText into: LDDataset new base: nil ]
		on: LDSyntaxError
		do: [ :error | self assert: (error line > 0 and: [ error column > 0 ]) ]
]

{ #category : 'accessing' }
LDRoundTripTest >> rounds [
	"How many graphs each format writes and reads back."

	^ 10000
]

{ #category : 'tests' }
LDRoundTripTest >> testDamagedFiles [
	"A damaged file is read, or refused with a syntax error that names a place. Any other error fails this test."

	| damager |
	damager := LDDamager seed: 6.
	LDFormat all do: [ :format |
			| graphs |
			graphs := LDRandomGraphs seed: 7.
			format = LDFormat rdfXml ifTrue: [ graphs forXml ].
			500 timesRepeat: [
					self readDamaged: (damager damage: (format stringOf: graphs nextGraph)) as: format.
					self readDamaged: (damager damage: (format stringOf: graphs nextGraph) utf8Encoded) as: format ] ]
]

{ #category : 'tests' }
LDRoundTripTest >> testNQuads [

	| graphs |
	graphs := LDRandomGraphs seed: 4.
	self assertRoundTripOf: LDFormat nQuads with: [ graphs nextDataset ]
]

{ #category : 'tests' }
LDRoundTripTest >> testNTriples [

	| graphs |
	graphs := LDRandomGraphs seed: 3.
	self assertRoundTripOf: LDFormat nTriples with: [ graphs nextGraph ]
]

{ #category : 'tests' }
LDRoundTripTest >> testRdfXml [

	| graphs |
	graphs := (LDRandomGraphs seed: 5)
		          forXml;
		          yourself.
	self assertRoundTripOf: LDFormat rdfXml with: [ graphs nextGraph ]
]

{ #category : 'tests' }
LDRoundTripTest >> testTriG [

	| graphs |
	graphs := LDRandomGraphs seed: 2.
	self assertRoundTripOf: LDFormat triG with: [ graphs nextDataset ]
]

{ #category : 'tests' }
LDRoundTripTest >> testTurtle [

	| graphs |
	graphs := LDRandomGraphs seed: 1.
	self assertRoundTripOf: LDFormat turtle with: [ graphs nextGraph ]
]
