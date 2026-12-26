"
I am a rule that a graph of shapes defines itself, with a constraint component: an LDComponent. My arguments are the values that the shape gives to the parameters, by name.
"
Class {
	#name : 'LDComponentConstraint',
	#superclass : 'LDQueryConstraint',
	#instVars : [
		'component',
		'arguments'
	],
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDComponentConstraint >> arguments [

	^ arguments
]

{ #category : 'accessing' }
LDComponentConstraint >> bindingsAt: aNode [

	^ (super bindingsAt: aNode)
		  addAll: arguments;
		  yourself
]

{ #category : 'accessing' }
LDComponentConstraint >> componentNode [

	^ component node
]

{ #category : 'initialization' }
LDComponentConstraint >> setComponent: anLDComponent validator: anLDValidator arguments: aDictionary [

	component := anLDComponent.
	arguments := aDictionary.
	self setValidator: anLDValidator names: component names
]
