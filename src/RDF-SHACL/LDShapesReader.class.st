"
I make LDShape objects from a graph of shapes. Each node becomes one shape, also when shapes use each other in a circle. A shape that is not written as the standard wants is an LDError.
"
Class {
	#name : 'LDShapesReader',
	#superclass : 'Object',
	#instVars : [
		'graph',
		'shapes',
		'parameters',
		'components'
	],
	#category : 'RDF-SHACL-Reading',
	#package : 'RDF-SHACL',
	#tag : 'Reading'
}

{ #category : 'instance creation' }
LDShapesReader class >> on: aGraph [

	^ self new setGraph: aGraph
]

{ #category : 'private' }
LDShapesReader class >> subclassesOf: aClass in: aGraph [
	"The class itself, and all below it."

	^ ((LDLinkPath on: LDRdfs subClassOf) inverse zeroOrMore valuesFrom: aClass in: aGraph) asSet
]

{ #category : 'accessing' }
LDShapesReader >> components [
	"The constraint components that the graph of shapes defines."

	^ components ifNil: [
			  components := ((self sorted: (self instancesOf: (LDShacl iri: #ConstraintComponent))) select: [ :each |
				                 (self valuesOf: #parameter at: each) isNotEmpty ]) collect: [ :each | LDComponent at: each from: self ] ]
]

{ #category : 'reading' }
LDShapesReader >> constraintsOf: aShape [
	"One for each value of each parameter, in an order that does not change."

	| found names |
	found := OrderedCollection new.
	names := OrderedCollection new.
	graph predicatesOf: aShape node do: [ :each | (parameters includesKey: each) ifTrue: [ names add: each ] ].
	(names sort: [ :a :b | a <= b ]) do: [ :name |
			(self sorted: (graph objectsOf: aShape node predicate: name)) do: [ :value |
				((parameters at: name) for: aShape value: value from: self) ifNotNil: [ :constraint | found add: constraint ] ] ].
	self components do: [ :each | found addAll: (each constraintsFor: aShape from: self) ].
	^ found asArray
]

{ #category : 'accessing' }
LDShapesReader >> graph [

	^ graph
]

{ #category : 'private' }
LDShapesReader >> instancesOf: aClass [
	"Also those of subclasses."

	| found |
	found := Set new.
	(graph subclassesOf: aClass) do: [ :each | found addAll: (graph subjectsOf: LDRdf type object: each) ].
	^ found
]

{ #category : 'values' }
LDShapesReader >> iriFrom: aTerm for: aName [

	aTerm isIri ifFalse: [ self refuse: aTerm for: aName because: 'an IRI' ].
	^ aTerm
]

{ #category : 'testing' }
LDShapesReader >> isClass: aNode [

	| classes |
	classes := graph subclassesOf: LDRdfs classIri.
	^ (graph objectsOf: aNode predicate: LDRdf type) anySatisfy: [ :each | classes includes: each ]
]

{ #category : 'testing' }
LDShapesReader >> isShape: aNode [
	"A node with the type of a shape, or with a rule."

	(graph objectsOf: aNode predicate: LDRdf type) do: [ :each |
		(each = (LDShacl iri: #NodeShape) or: [ each = (LDShacl iri: #PropertyShape) ]) ifTrue: [ ^ true ] ].
	graph predicatesOf: aNode do: [ :each | (parameters includesKey: each) ifTrue: [ ^ true ] ].
	^ false
]

{ #category : 'values' }
LDShapesReader >> isTrue: aName at: aNode [
	"Only the literal true counts, as the standard says."

	^ (self valuesOf: aName at: aNode) includes: true asRdfTerm
]

{ #category : 'reading' }
LDShapesReader >> nodesWithTarget [

	| found |
	found := Set new.
	LDTarget allSubclasses do: [ :each |
			graph
				matchSubject: nil
				predicate: (LDShacl iri: each parameter)
				object: nil
				do: [ :subject :predicate :object | found add: subject ] ].
	(self instancesOf: LDRdfs classIri) do: [ :each | (each isIri and: [ self isShape: each ]) ifTrue: [ found add: each ] ].
	^ found
]

{ #category : 'values' }
LDShapesReader >> numberFrom: aTerm for: aName [
	"A whole number from 0."

	(aTerm isLiteralTerm and: [ aTerm datatype = LDXsd integer and: [ aTerm value isInteger and: [ aTerm value >= 0 ] ] ]) ifFalse: [
		self refuse: aTerm for: aName because: 'a whole number' ].
	^ aTerm value
]

{ #category : 'values' }
LDShapesReader >> prefixesAt: aNode [
	"The prefixes that sh:prefixes leads to, over owl:imports too."

	| found ways |
	found := LDPrefixes new.
	ways := LDOwl imports asPath zeroOrMore.
	(self valuesOf: #prefixes at: aNode) do: [ :each |
			(ways valuesFrom: each in: graph) do: [ :owner |
					(self valuesOf: #declare at: owner) do: [ :declaration |
							found
								at: (self textFrom: (self valueOf: #prefix at: declaration) for: #prefix)
								put: (self valueOf: #namespace at: declaration) lexical ] ] ].
	^ found
]

{ #category : 'reading' }
LDShapesReader >> propertyShapeAt: aNode [

	| shape |
	shape := self shapeAt: aNode.
	shape path ifNil: [
		LDError signal: 'The shape {1} is used after sh:property, but it has no sh:path.' format: { aNode asNTriples } ].
	^ shape
]

{ #category : 'reading' }
LDShapesReader >> readPartsOf: aShape at: aNode [

	aShape
		setNode: aNode prefixes: graph prefixes;
		setTargets: (self targetsAt: aNode);
		setMessages: (self valuesOf: #message at: aNode);
		setSeverity: ((self valueOf: #severity at: aNode) ifNil: [ LDShacl iri: #Violation ]);
		setIsActive: (self isTrue: #deactivated at: aNode) not;
		setConstraints: (self constraintsOf: aShape)
]

{ #category : 'reading' }
LDShapesReader >> readShapes [
	"The shapes with a target, always in the same order."

	self refuseEntailment.
	^ (self nodesWithTarget asArray sort: [ :a :b | a <= b ]) collect: [ :each | self shapeAt: each ]
]

{ #category : 'values' }
LDShapesReader >> refuse: aTerm for: aName because: aString [

	LDError signal: 'The value of sh:{1} must be {2}. This is wrong: {3}' format: {
			aName.
			aString.
			aTerm asNTriples }
]

{ #category : 'reading' }
LDShapesReader >> refuseEntailment [
	"The standard wants a failure when a graph of shapes asks for reasoning that is not there."

	(graph triplesWithSubject: nil predicate: (LDShacl iri: #entailment) object: nil) do: [ :each |
		LDError signal: 'The shapes want the entailment {1}, and this project does no reasoning.' format: { each object asNTriples } ]
]

{ #category : 'initialization' }
LDShapesReader >> setGraph: aGraph [

	graph := aGraph.
	shapes := Dictionary new.
	parameters := Dictionary new.
	LDConstraint allSubclasses do: [ :each | each parameter ifNotNil: [ :name | parameters at: (LDShacl iri: name) put: each ] ]
]

{ #category : 'reading' }
LDShapesReader >> shapeAt: aNode [
	"The same node is always the same shape. It is known before its rules are read, because they can lead back to it."

	| shape path |
	aNode isLiteralTerm ifTrue: [ LDError signal: 'A literal cannot be a shape: ' , aNode asNTriples ].
	^ shapes at: aNode ifAbsent: [
			  path := self valueOf: #path at: aNode.
			  shape := path ifNil: [ LDNodeShape new ] ifNotNil: [ LDPropertyShape new setPath: ((LDPathReader on: graph) at: path) ].
			  shapes at: aNode put: shape.
			  self readPartsOf: shape at: aNode.
			  shape ]
]

{ #category : 'reading' }
LDShapesReader >> shapesInList: aNode [

	^ (graph list: aNode) collect: [ :each | self shapeAt: each ] as: Array
]

{ #category : 'private' }
LDShapesReader >> sorted: terms [

	^ terms asArray sort: [ :a :b | a <= b ]
]

{ #category : 'reading' }
LDShapesReader >> targetsAt: aNode [

	| targets |
	targets := OrderedCollection new.
	LDTarget allSubclasses do: [ :each | (self valuesOf: each parameter at: aNode) do: [ :value | targets add: (each on: value) ] ].
	(aNode isIri and: [ self isClass: aNode ]) ifTrue: [ targets add: (LDClassTarget on: aNode) ].
	^ targets asArray
]

{ #category : 'values' }
LDShapesReader >> textFrom: aTerm for: aName [

	aTerm isString ifFalse: [ self refuse: aTerm for: aName because: 'a text' ].
	^ aTerm lexical
]

{ #category : 'values' }
LDShapesReader >> valueOf: aName at: aNode [
	"The only value, or nil. Two values are an error."

	| values |
	values := self valuesOf: aName at: aNode.
	values size > 1 ifTrue: [
			LDError signal: 'The node {1} has more than one value for sh:{2}.' format: {
					aNode asNTriples.
					aName } ].
	^ values ifEmpty: [ nil ] ifNotEmpty: [ values first ]
]

{ #category : 'values' }
LDShapesReader >> valuesOf: aName at: aNode [
	"The objects for a name of the vocabulary of SHACL."

	^ self sorted: (graph objectsOf: aNode predicate: (LDShacl iri: aName))
]
