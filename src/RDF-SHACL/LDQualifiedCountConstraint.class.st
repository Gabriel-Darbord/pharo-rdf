"
I am a rule for the number of the values that conform to sh:qualifiedValueShape. With sh:qualifiedValueShapesDisjoint, a value does not count when it conforms to the shape of a sibling: another property shape of the same shape.
"
Class {
	#name : 'LDQualifiedCountConstraint',
	#superclass : 'LDCountConstraint',
	#instVars : [
		'inner',
		'siblings'
	],
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'instance creation' }
LDQualifiedCountConstraint class >> for: aShape value: aTerm from: aShapesReader [
	"Without sh:qualifiedValueShape there is nothing to count."

	(aShapesReader valuesOf: #qualifiedValueShape at: aShape node) ifEmpty: [ ^ nil ].
	^ super for: aShape value: aTerm from: aShapesReader
]

{ #category : 'checking' }
LDQualifiedCountConstraint >> count: values in: anLDValidation [

	^ values count: [ :each |
			  (anLDValidation does: each conformTo: inner) and: [
				  siblings noneSatisfy: [ :sibling | anLDValidation does: each conformTo: sibling ] ] ]
]

{ #category : 'explaining' }
LDQualifiedCountConstraint >> explain: aFault [

	^ 'Of the values for {1}, {2} {3} must conform to the shape {4}.' format: {
			  (LDSparqlWriter textOf: aFault path with: shape prefixes).
			  self relation.
			  limit.
			  (self nameOf: inner node) }
]

{ #category : 'initialization' }
LDQualifiedCountConstraint >> setValue: aTerm from: aShapesReader [

	super setValue: aTerm from: aShapesReader.
	inner := aShapesReader shapeAt: (aShapesReader valueOf: #qualifiedValueShape at: shape node).
	siblings := (aShapesReader isTrue: #qualifiedValueShapesDisjoint at: shape node)
		            ifTrue: [ self siblingsFrom: aShapesReader ]
		            ifFalse: [ #(  ) ]
]

{ #category : 'initialization' }
LDQualifiedCountConstraint >> siblingsFrom: aShapesReader [
	"The other qualified shapes of the shapes that have mine after sh:property."

	| found |
	found := Set new.
	(aShapesReader graph subjectsOf: (LDShacl iri: #property) object: shape node) do: [ :parent |
			(aShapesReader valuesOf: #property at: parent) do: [ :each |
				found addAll: (aShapesReader valuesOf: #qualifiedValueShape at: each) ] ].
	found remove: inner node ifAbsent: [ ].
	^ found collect: [ :each | aShapesReader shapeAt: each ] as: Array
]
