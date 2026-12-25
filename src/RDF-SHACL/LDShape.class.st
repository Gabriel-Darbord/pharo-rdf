"
I am a shape of SHACL: rules for a node, and the targets that say which nodes I am for. My subclasses say which values the rules look at.

My node is the name that I have in the graph of shapes. It is an LDIri or an LDBlankNode.
"
Class {
	#name : 'LDShape',
	#superclass : 'Object',
	#instVars : [
		'node',
		'prefixes',
		'targets',
		'constraints',
		'messages',
		'severity',
		'isActive'
	],
	#category : 'RDF-SHACL-Shapes',
	#package : 'RDF-SHACL',
	#tag : 'Shapes'
}

{ #category : 'checking' }
LDShape >> check: aNode in: anLDValidation do: aBlock [
	"Give an LDFault for each result."

	| values |
	isActive ifFalse: [ ^ self ].
	values := self valuesOf: aNode in: anLDValidation graph.
	constraints do: [ :each |
			each
				check: values
				of: aNode
				in: anLDValidation
				do: aBlock ]
]

{ #category : 'accessing' }
LDShape >> constraints [
	"My rules, as LDConstraint."

	^ constraints
]

{ #category : 'testing' }
LDShape >> isActive [
	"Without sh:deactivated."

	^ isActive
]

{ #category : 'testing' }
LDShape >> isPropertyShape [

	^ false
]

{ #category : 'accessing' }
LDShape >> messages [
	"Texts of the graph of shapes that say what is wrong. They can be in several languages."

	^ messages
]

{ #category : 'accessing' }
LDShape >> nameOf: aTerm [
	"A short text for people."

	^ (aTerm isIri ifTrue: [ prefixes shortNameOf: aTerm ]) ifNil: [ aTerm asNTriples ]
]

{ #category : 'accessing' }
LDShape >> node [
	"My name in the graph of shapes."

	^ node
]

{ #category : 'accessing' }
LDShape >> path [
	"The LDPath to my values, or nil when the node itself is my value."

	^ nil
]

{ #category : 'accessing' }
LDShape >> prefixes [
	"Those of the graph of shapes."

	^ prefixes
]

{ #category : 'printing' }
LDShape >> printOn: aStream [

	super printOn: aStream.
	node ifNotNil: [ aStream << ' (' << (self nameOf: node) << ')' ]
]

{ #category : 'testing' }
LDShape >> reaches: aShape [
	"Whether sh:property alone leads from me to the shape. A check of such a circle would not end."

	self == aShape ifTrue: [ ^ true ].
	^ constraints isNotNil and: [ constraints anySatisfy: [ :each | each leadsTo: aShape ] ]
]

{ #category : 'initialization' }
LDShape >> setConstraints: aCollection [

	constraints := aCollection
]

{ #category : 'initialization' }
LDShape >> setIsActive: aBoolean [

	isActive := aBoolean
]

{ #category : 'initialization' }
LDShape >> setMessages: aCollection [

	messages := aCollection
]

{ #category : 'initialization' }
LDShape >> setNode: aNode prefixes: anLDPrefixes [

	node := aNode.
	prefixes := anLDPrefixes
]

{ #category : 'initialization' }
LDShape >> setSeverity: anIri [

	severity := anIri
]

{ #category : 'initialization' }
LDShape >> setTargets: aCollection [

	targets := aCollection
]

{ #category : 'accessing' }
LDShape >> severity [
	"The LDIri of the severity: sh:Violation when I do not say another."

	^ severity
]

{ #category : 'checking' }
LDShape >> targetNodesIn: anLDValidation [

	| found |
	found := Set new.
	targets do: [ :each | each nodesIn: anLDValidation do: [ :target | found add: target ] ].
	^ found
]

{ #category : 'accessing' }
LDShape >> targets [

	^ targets
]

{ #category : 'checking' }
LDShape >> valuesOf: aNode in: aGraph [
	"What my rules look at, each value once."

	^ self subclassResponsibility
]
