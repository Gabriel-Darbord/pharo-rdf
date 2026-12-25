"
I am one rule of a shape. My subclasses are the rules of the standard, one for each constraint component. The class says the name of its parameter in the vocabulary and the name of its component, and the instance has the value of the parameter.

To add a rule in Pharo, make a subclass. To add a rule in SPARQL, write a constraint component in the graph of shapes.
"
Class {
	#name : 'LDConstraint',
	#superclass : 'Object',
	#instVars : [
		'shape'
	],
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDConstraint class >> component [
	"The name of my constraint component in the vocabulary of SHACL. For most rules it comes from the name of the parameter."

	^ (self parameter capitalized , 'ConstraintComponent') asSymbol
]

{ #category : 'instance creation' }
LDConstraint class >> for: aShape value: aTerm from: aShapesReader [
	"The rule for one value of the parameter, or nil when the value makes no rule."

	^ self new
		  setShape: aShape;
		  setValue: aTerm from: aShapesReader;
		  yourself
]

{ #category : 'accessing' }
LDConstraint class >> parameter [
	"My name in the vocabulary of SHACL, or nil for a class that is no rule itself."

	^ nil
]

{ #category : 'checking' }
LDConstraint >> check: values of: aNode in: anLDValidation do: aBlock [
	"Give an LDFault for each result. The values are those that the shape looks at from the node."

	self subclassResponsibility
]

{ #category : 'accessing' }
LDConstraint >> componentNode [
	"The LDIri of the constraint component."

	^ LDShacl iri: self class component
]

{ #category : 'explaining' }
LDConstraint >> detailsOf: aFault in: anLDValidation [
	"The faults that explain this one."

	^ #(  )
]

{ #category : 'explaining' }
LDConstraint >> explain: aFault [
	"What is wrong, for people."

	^ self subclassResponsibility
]

{ #category : 'checking' }
LDConstraint >> faultAt: aNode value: aTermOrNil in: anLDValidation [

	^ LDFault new
		  setConstraint: self
		  focusNode: aNode
		  value: aTermOrNil
		  validation: anLDValidation
]

{ #category : 'private' }
LDConstraint >> faultsOf: aTerm with: shapes in: anLDValidation [

	| found |
	found := OrderedCollection new.
	shapes do: [ :each | each check: aTerm in: anLDValidation do: [ :fault | found add: fault ] ].
	^ found
]

{ #category : 'testing' }
LDConstraint >> leadsTo: aShape [
	"Whether each value is checked with this shape, and nothing keeps the answers."

	^ false
]

{ #category : 'explaining' }
LDConstraint >> nameOf: aTerm [

	^ shape nameOf: aTerm
]

{ #category : 'explaining' }
LDConstraint >> namesOf: terms [

	^ ', ' join: (terms collect: [ :each | self nameOf: each ])
]

{ #category : 'explaining' }
LDConstraint >> otherFactsOf: aFault in: aGraph [
	"Facts that are part of the fault and not on the way to the value."

	^ #(  )
]

{ #category : 'printing' }
LDConstraint >> printOn: aStream [

	super printOn: aStream.
	aStream
		<< ' of ';
		print: shape
]

{ #category : 'initialization' }
LDConstraint >> setShape: aShape [

	shape := aShape
]

{ #category : 'initialization' }
LDConstraint >> setValue: aTerm from: aShapesReader [
	"Read what the parameter says."

	self subclassResponsibility
]

{ #category : 'accessing' }
LDConstraint >> shape [

	^ shape
]

{ #category : 'accessing' }
LDConstraint >> sourceConstraint [
	"The node of sh:sparql, or nil."

	^ nil
]
