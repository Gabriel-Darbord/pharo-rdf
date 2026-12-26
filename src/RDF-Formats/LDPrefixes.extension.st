Extension { #name : 'LDPrefixes' }

{ #category : '*RDF-Formats' }
LDPrefixes >> textOf: aTerm [
	"A short text for people, as in Turtle: foaf:name, 42, ""Ana"". Nil gives an empty text."

	aTerm ifNil: [ ^ '' ].
	^ aTerm isBlankNode
		  ifTrue: [ aTerm asNTriples ]
		  ifFalse: [ LDTurtleWriter textOf: aTerm with: self ]
]
