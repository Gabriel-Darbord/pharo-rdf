"
I am one fault that a check with SHACL found: a result of the report.

	fault focusNode.	""the node that was checked""
	fault path.	""the LDPath to the values, or nil""
	fault value.	""the value that is wrong, or nil when the values together are wrong""
	fault message.	""what is wrong, for people""
	fault shape.	""the LDShape with the rule""
	fault facts.	""the facts of the graph behind it""
	fault details	""why the value fails another shape, for rules such as sh:node""
"
Class {
	#name : 'LDFault',
	#superclass : 'Object',
	#instVars : [
		'constraint',
		'focusNode',
		'value',
		'path',
		'messages',
		'validation'
	],
	#category : 'RDF-SHACL-Reports',
	#package : 'RDF-SHACL',
	#tag : 'Reports'
}

{ #category : 'converting' }
LDFault >> addTo: aGraph [
	"Write me as a sh:ValidationResult. Answer the node of it."

	| node |
	node := LDBlankNode new.
	aGraph addSubject: node predicate: LDRdf type object: (LDShacl iri: #ValidationResult).
	self factsDo: [ :name :term | aGraph addSubject: node predicate: (LDShacl iri: name) object: term ].
	path ifNotNil: [ aGraph addSubject: node predicate: (LDShacl iri: #resultPath) object: (path addTo: aGraph) ].
	^ node
]

{ #category : 'accessing' }
LDFault >> component [
	"The LDIri of the kind of rule."

	^ constraint componentNode
]

{ #category : 'accessing' }
LDFault >> constraint [
	"The rule that is broken, as an LDConstraint."

	^ constraint
]

{ #category : 'accessing' }
LDFault >> details [
	"The faults of other shapes that explain this one, as after sh:node. They are not in the graph of the report."

	^ constraint detailsOf: self in: validation
]

{ #category : 'accessing' }
LDFault >> explanation [
	"What is wrong, in English, also when the shape has its own text."

	^ constraint explain: self
]

{ #category : 'accessing' }
LDFault >> facts [
	"The LDTriple of the graph that are wrong: the way from the focus node to the value. Without a value, all that lead to the values that are there. Without a path, all about the node."

	| facts known |
	path ifNil: [ ^ self factsOfNode ].
	facts := OrderedCollection new.
	(value ifNil: [ self values ] ifNotNil: [ { value } ]) do: [ :each |
		(path wayFrom: focusNode to: each in: validation graph) ifNotNil: [ :way | facts addAll: way ] ].
	facts addAll: (constraint otherFactsOf: self in: validation graph).
	known := Set new.
	^ facts asArray select: [ :each |
			  | isNew |
			  isNew := (known includes: each) not.
			  known add: each.
			  isNew ]
]

{ #category : 'private' }
LDFault >> factsDo: aBlock [

	aBlock
		value: #focusNode value: focusNode;
		value: #resultSeverity value: self severity;
		value: #sourceShape value: self shape node;
		value: #sourceConstraintComponent value: self component.
	value ifNotNil: [ aBlock value: #value value: value ].
	constraint sourceConstraint ifNotNil: [ :node | aBlock value: #sourceConstraint value: node ].
	self messages do: [ :each | aBlock value: #resultMessage value: each ]
]

{ #category : 'private' }
LDFault >> factsOfNode [

	^ (focusNode isLiteralTerm
		   ifTrue: [ validation graph triplesWithSubject: nil predicate: nil object: focusNode ]
		   ifFalse: [ validation graph triplesWithSubject: focusNode predicate: nil object: nil ]) asArray
]

{ #category : 'accessing' }
LDFault >> focusNode [
	"The node that was checked."

	^ focusNode
]

{ #category : 'accessing' }
LDFault >> messages [
	"What is wrong, as literals: the texts of the rule or of the shape, or one that I make."

	messages ifNotEmpty: [ ^ messages ].
	^ self shape messages ifEmpty: [ { self explanation asRdfTerm } ]
]

{ #category : 'accessing' }
LDFault >> path [
	"The LDPath from the focus node to the value, or nil when the shape looks at the node itself."

	^ path
]

{ #category : 'printing' }
LDFault >> printOn: aStream [

	aStream << self class name << '(' << (self shape nameOf: focusNode) << ': ' << self messages first lexical << ')'
]

{ #category : 'initialization' }
LDFault >> setConstraint: anLDConstraint focusNode: aNode value: aTermOrNil validation: anLDValidation [

	constraint := anLDConstraint.
	focusNode := aNode.
	value := aTermOrNil.
	path := constraint shape path.
	validation := anLDValidation.
	messages := #(  )
]

{ #category : 'initialization' }
LDFault >> setMessages: terms [
	"Those of the rule itself. They come before those of the shape."

	messages := terms
]

{ #category : 'initialization' }
LDFault >> setPath: anLDPath [

	path := anLDPath
]

{ #category : 'accessing' }
LDFault >> severity [

	^ self shape severity
]

{ #category : 'accessing' }
LDFault >> shape [
	"The shape with the rule that is broken."

	^ constraint shape
]

{ #category : 'accessing' }
LDFault >> value [
	"The wrong value, or nil when the fault is about all values, as with sh:minCount."

	^ value
]

{ #category : 'accessing' }
LDFault >> values [
	"All values that the shape looks at from the focus node."

	^ self shape valuesOf: focusNode in: validation graph
]
