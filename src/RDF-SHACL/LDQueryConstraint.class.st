"
I am a rule that a graph of shapes writes in SPARQL. My query is parsed once for my shape. It runs for each node, and variables such as $this have their values before it begins.
"
Class {
	#name : 'LDQueryConstraint',
	#superclass : 'LDConstraint',
	#instVars : [
		'validator',
		'query'
	],
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDQueryConstraint >> bindingsAt: aNode [
	"What has a value before the query begins, by name."

	^ Dictionary newFromPairs: {
			  'this'.
			  aNode.
			  'currentShape'.
			  shape node }
]

{ #category : 'checking' }
LDQueryConstraint >> check: values of: aNode in: anLDValidation do: aBlock [

	| bindings |
	bindings := self bindingsAt: aNode.
	validator isAsk ifFalse: [
			^ (anLDValidation run: query with: bindings) do: [ :each |
					  aBlock value: (self
							   faultFor: each
							   at: aNode
							   with: bindings
							   in: anLDValidation) ] ].
	values do: [ :each |
			bindings at: 'value' put: each.
			(anLDValidation run: query with: bindings) ifFalse: [
					aBlock value: ((self faultAt: aNode value: each in: anLDValidation)
							 setMessages: (self messagesWith: bindings);
							 yourself) ] ]
]

{ #category : 'explaining' }
LDQueryConstraint >> explain: aFault [

	^ '{1} does not conform to the query of {2}.' format: {
			  (self nameOf: (aFault value ifNil: [ aFault focusNode ])).
			  (self nameOf: validator node) }
]

{ #category : 'private' }
LDQueryConstraint >> faultFor: anLDSolution at: aNode with: aDictionary in: anLDValidation [
	"The variables ?value, ?path and ?message of a solution are for the fault."

	| fault known |
	(anLDSolution at: 'failure' ifAbsent: [ nil ]) = true asRdfTerm ifTrue: [
		LDError signal: 'The query of {1} says that it failed.' format: { validator node asNTriples } ].
	fault := self
		         faultAt: aNode
		         value: (anLDSolution at: 'value' ifAbsent: [ shape isPropertyShape ifFalse: [ aNode ] ])
		         in: anLDValidation.
	(anLDSolution at: 'path' ifAbsent: [ nil ]) ifNotNil: [ :found | found isIri ifTrue: [ fault setPath: found asPath ] ].
	known := aDictionary copy.
	anLDSolution keysAndValuesDo: [ :name :term | known at: name put: term ].
	fault setMessages: (anLDSolution at: 'message' ifPresent: [ :text | { text } ] ifAbsent: [ self messagesWith: known ]).
	^ fault
]

{ #category : 'private' }
LDQueryConstraint >> messagesWith: aDictionary [
	"The messages of the validator, with the values of the variables."

	^ validator messages collect: [ :each |
			  | text |
			  text := each lexical.
			  aDictionary keysAndValuesDo: [ :name :term |
				  #( '$' '?' ) do: [ :mark | text := text copyReplaceAll: '{' , mark , name , '}' with: (self textOf: term) ] ].
			  each language ifNil: [ LDLiteral string: text ] ifNotNil: [ :language | LDLiteral string: text language: language ] ]
]

{ #category : 'accessing' }
LDQueryConstraint >> query [
	"The parsed query. The path of the shape is in the place of $PATH."

	^ query
]

{ #category : 'initialization' }
LDQueryConstraint >> setValidator: anLDValidator names: aCollection [

	validator := anLDValidator.
	query := validator queryFor: shape with: aCollection
]

{ #category : 'private' }
LDQueryConstraint >> textOf: aTerm [

	^ aTerm isLiteralTerm
		  ifTrue: [ aTerm lexical ]
		  ifFalse: [ self nameOf: aTerm ]
]
