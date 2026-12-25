"
I am a constraint component of a graph of shapes: the names of parameters, and queries that check the values. A shape uses me when it has a value for each parameter that is not optional.
"
Class {
	#name : 'LDComponent',
	#superclass : 'Object',
	#instVars : [
		'node',
		'parameters',
		'nodeValidator',
		'propertyValidator',
		'validator'
	],
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'instance creation' }
LDComponent class >> at: aNode from: aShapesReader [

	^ self new readFrom: aShapesReader at: aNode
]

{ #category : 'reading' }
LDComponent >> argumentsOf: aShape from: aShapesReader [

	| arguments |
	parameters size = 1 ifTrue: [
			^ (aShapesReader graph objectsOf: aShape node predicate: parameters first key) asArray collect: [ :each |
				  Dictionary with: parameters first key localName -> each ] ].
	arguments := Dictionary new.
	parameters do: [ :parameter |
			| values |
			values := aShapesReader graph objectsOf: aShape node predicate: parameter key.
			values size > 1 ifTrue: [
					LDError signal: 'The shape {1} has more than one value for {2}.' format: {
							aShape node asNTriples.
							parameter key asNTriples } ].
			values do: [ :value | arguments at: parameter key localName put: value ] ].
	^ { arguments }
]

{ #category : 'reading' }
LDComponent >> constraintsFor: aShape from: aShapesReader [
	"One for each value of my only parameter, or one for the values of all."

	| found |
	found := self validatorFor: aShape.
	(found isNotNil and: [ self isUsedBy: aShape from: aShapesReader ]) ifFalse: [ ^ #(  ) ].
	^ (self argumentsOf: aShape from: aShapesReader) collect: [ :each |
			  LDComponentConstraint new
				  setShape: aShape;
				  setComponent: self validator: found arguments: each;
				  yourself ]
]

{ #category : 'testing' }
LDComponent >> isUsedBy: aShape from: aShapesReader [

	^ parameters allSatisfy: [ :each |
		  each value or: [ (aShapesReader graph objectsOf: aShape node predicate: each key) isNotEmpty ] ]
]

{ #category : 'accessing' }
LDComponent >> names [
	"The variables of the queries for my parameters."

	^ parameters collect: [ :each | each key localName ]
]

{ #category : 'accessing' }
LDComponent >> node [

	^ node
]

{ #category : 'initialization' }
LDComponent >> readFrom: aShapesReader at: aNode [

	node := aNode.
	parameters := (aShapesReader valuesOf: #parameter at: aNode) collect: [ :each |
			              | path |
			              path := aShapesReader valueOf: #path at: each.
			              (path isNotNil and: [ path isIri ]) ifFalse: [
				              LDError signal: 'A parameter of {1} must have an IRI in sh:path.' format: { aNode asNTriples } ].
			              path -> (aShapesReader isTrue: #optional at: each) ].
	nodeValidator := self validatorAt: #nodeValidator from: aShapesReader.
	propertyValidator := self validatorAt: #propertyValidator from: aShapesReader.
	validator := self validatorAt: #validator from: aShapesReader
]

{ #category : 'initialization' }
LDComponent >> validatorAt: aName from: aShapesReader [

	^ (aShapesReader valueOf: aName at: node) ifNotNil: [ :found | LDValidator at: found from: aShapesReader ]
]

{ #category : 'accessing' }
LDComponent >> validatorFor: aShape [
	"The query that suits the shape, or nil."

	^ (aShape isPropertyShape
		   ifTrue: [ propertyValidator ]
		   ifFalse: [ nodeValidator ]) ifNil: [ validator ]
]
