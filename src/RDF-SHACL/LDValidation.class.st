"
I am one check of a graph with shapes. I keep what is asked again and again: the classes with their subclasses, and which nodes conform to which shapes.

Shapes can use each other in a circle, as a person who knows persons. The standard leaves this open. I take a question that is still open as answered with yes: the nodes conform when nothing in the circle is wrong. Such an answer is provisional until the first open question that it depends on has its answer. If that is no, the provisional answers are forgotten. So each node is checked with each shape a few times only, also in a graph with many circles.
"
Class {
	#name : 'LDValidation',
	#superclass : 'Object',
	#instVars : [
		'shapes',
		'graph',
		'dataset',
		'options',
		'classes',
		'conforming',
		'failing',
		'open',
		'provisional',
		'lowest'
	],
	#category : 'RDF-SHACL-Shapes',
	#package : 'RDF-SHACL',
	#tag : 'Shapes'
}

{ #category : 'instance creation' }
LDValidation class >> of: aDataset with: anLDShapes options: anLDQueryOptions [

	^ self new setDataset: aDataset shapes: anLDShapes options: anLDQueryOptions
]

{ #category : 'checking' }
LDValidation >> answer: key [

	| place before conforms |
	place := open size + 1.
	before := lowest.
	lowest := SmallInteger maxVal.
	open at: key put: place.
	conforms := self has: key second noFaultIn: key first.
	open removeKey: key.
	conforms
		ifTrue: [ self keep: key from: place ]
		ifFalse: [
				failing add: key.
				self forgetProvisional.
				lowest := SmallInteger maxVal ].
	lowest := lowest min: before.
	^ conforms
]

{ #category : 'queries' }
LDValidation >> datasetWithShapes [
	"The graph of shapes is one of the named graphs, so that $shapesGraph has its facts."

	| found |
	(dataset graphNames includes: shapes graphName) ifTrue: [ ^ dataset ].
	found := LDDataset new setDefaultGraph: graph.
	dataset namedGraphsDo: [ :name :each | found graphNamed: name put: each ].
	found graphNamed: shapes graphName put: shapes graph.
	^ dataset := found
]

{ #category : 'checking' }
LDValidation >> does: aTerm conformTo: aShape [
	"Each question gets one final answer, see my comment."

	| key |
	key := {
		       aShape.
		       aTerm }.
	(failing includes: key) ifTrue: [ ^ false ].
	open at: key ifPresent: [ :place |
			lowest := lowest min: place.
			^ true ].
	conforming at: key ifPresent: [ :place |
			place > 0 ifTrue: [ lowest := lowest min: place ].
			^ true ].
	^ self answer: key
]

{ #category : 'checking' }
LDValidation >> forgetProvisional [

	provisional do: [ :each | conforming removeKey: each ].
	provisional := OrderedCollection new
]

{ #category : 'accessing' }
LDValidation >> graph [
	"The facts to check."

	^ graph
]

{ #category : 'checking' }
LDValidation >> has: aTerm noFaultIn: aShape [

	aShape check: aTerm in: self do: [ :fault | ^ false ].
	^ true
]

{ #category : 'classes' }
LDValidation >> is: aTerm instanceOf: aClass [

	| found |
	found := self subclassesOf: aClass.
	aTerm isLiteralTerm ifTrue: [ ^ false ].
	^ (graph objectsOf: aTerm predicate: LDRdf type) anySatisfy: [ :each | found includes: each ]
]

{ #category : 'checking' }
LDValidation >> keep: key from: aPlace [
	"The question at this place has the answer yes. It is final when it depends on no question before it. Then all answers that depend on it are final, too."

	lowest < aPlace ifTrue: [
			conforming at: key put: lowest.
			provisional add: key.
			^ self ].
	provisional := provisional reject: [ :each |
			               | isFinal |
			               isFinal := (conforming at: each) >= aPlace.
			               isFinal ifTrue: [ conforming at: each put: 0 ].
			               isFinal ].
	conforming at: key put: 0.
	lowest := SmallInteger maxVal
]

{ #category : 'queries' }
LDValidation >> run: aQuery with: aDictionary [
	"The names of the dictionary are variables that have a value before the query begins."

	| ownOptions |
	ownOptions := options copy.
	aDictionary keysAndValuesDo: [ :name :term | ownOptions bind: name to: term ].
	ownOptions bind: #shapesGraph to: shapes graphName.
	^ aQuery runOn: self datasetWithShapes options: ownOptions
]

{ #category : 'initialization' }
LDValidation >> setDataset: aDataset shapes: anLDShapes options: anLDQueryOptions [

	graph := aDataset defaultGraph.
	dataset := aDataset.
	shapes := anLDShapes.
	options := anLDQueryOptions.
	classes := Dictionary new.
	conforming := Dictionary new.
	failing := Set new.
	open := Dictionary new.
	provisional := OrderedCollection new.
	lowest := SmallInteger maxVal
]

{ #category : 'accessing' }
LDValidation >> shapes [

	^ shapes
]

{ #category : 'classes' }
LDValidation >> subclassesOf: aClass [

	^ classes at: aClass ifAbsentPut: [ graph subclassesOf: aClass ]
]
