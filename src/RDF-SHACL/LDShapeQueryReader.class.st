"
I read a query of SHACL. Some variables have a value before the query begins, as $this. The standard forbids what could lose these values: MINUS, VALUES, SERVICE, AS with such a variable, and an inner SELECT that does not give them out. The path of the shape takes the place of $PATH.
"
Class {
	#name : 'LDShapeQueryReader',
	#superclass : 'LDSparqlReader',
	#instVars : [
		'reserved',
		'path'
	],
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDShapeQueryReader >> optionalNames [
	"An inner SELECT can leave these out."

	^ #( 'currentShape' 'shapesGraph' )
]

{ #category : 'patterns' }
LDShapeQueryReader >> readMinusIn: aGroup [

	source signal: 'A query of SHACL cannot have MINUS.' at: self startOfWord
]

{ #category : 'expressions' }
LDShapeQueryReader >> readNaming [

	| start naming |
	self peek.
	start := source position.
	naming := super readNaming.
	(reserved includes: naming key name) ifTrue: [ self refuseNewVariable: naming key at: start ].
	^ naming
]

{ #category : 'patterns' }
LDShapeQueryReader >> readServiceIn: aGroup [

	source signal: 'A query of SHACL cannot have SERVICE.' at: self startOfWord
]

{ #category : 'queries' }
LDShapeQueryReader >> readSubselect [

	| start query columns |
	self peek.
	start := source position.
	query := super readSubselect.
	columns := query columns collect: [ :each | each name ].
	reserved do: [ :each |
			((columns includes: each) or: [ self optionalNames includes: each ]) ifFalse: [
				source signal: 'In a query of SHACL, an inner SELECT must give out the variable $' , each , '.' at: start ] ].
	^ query
]

{ #category : 'patterns' }
LDShapeQueryReader >> readValues [

	source signal: 'A query of SHACL cannot have VALUES.' at: self startOfWord
]

{ #category : 'facts' }
LDShapeQueryReader >> readVerb [

	| verb |
	verb := super readVerb.
	^ (path isNotNil and: [ verb = (LDVariable named: 'PATH') ])
		  ifTrue: [ path ]
		  ifFalse: [ verb ]
]

{ #category : 'accessing' }
LDShapeQueryReader >> reserved: aCollection path: anLDPathOrNil [
	"The names of the variables with a value, and the path of the shape."

	reserved := aCollection.
	path := anLDPathOrNil
]

{ #category : 'private' }
LDShapeQueryReader >> startOfWord [
	"The word is already read, and the place of the next one is near enough for people."

	^ source position
]

{ #category : 'accessing' }
LDShapeQueryReader >> usePrefixes: anLDPrefixes [

	prefixes addAll: anLDPrefixes
]
