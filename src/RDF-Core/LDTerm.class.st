"
I am a term: what a fact is made of. My subclasses are the IRI, the literal and the blank node.

	'http://example.org/ana' asIri.
	'Ana' asRdfTerm.
	12 asRdfTerm.
	LDBlankNode new

I print as in N-Triples. Terms are never changed after they are made, so graphs share them.

I also answer the messages of LDTermSet. A graph keeps one term where a set of one term would do, which saves much memory.
"
Class {
	#name : 'LDTerm',
	#superclass : 'Object',
	#category : 'RDF-Core-Terms',
	#package : 'RDF-Core',
	#tag : 'Terms'
}

{ #category : 'comparing' }
LDTerm >> <= aTerm [

	^ (self compareTo: aTerm) <= 0
]

{ #category : 'converting' }
LDTerm >> asNTriples [

	^ String streamContents: [ :stream | self writeNTriplesOn: stream ]
]

{ #category : 'converting' }
LDTerm >> asObject [
	"The Pharo object that I stand for, or myself when there is none."

	^ self
]

{ #category : 'converting' }
LDTerm >> asRdfTerm [

	^ self
]

{ #category : 'comparing' }
LDTerm >> compareTo: aTerm [
	"Answer a negative number, zero or a positive number. This is a total order for sorting. Whether a value is less than another is answered by #isValueLessThan:."

	^ self sortRank = aTerm sortRank
		  ifTrue: [ self compareToSameKind: aTerm ]
		  ifFalse: [ self sortRank - aTerm sortRank ]
]

{ #category : 'comparing' }
LDTerm >> compareToSameKind: aTerm [

	self subclassResponsibility
]

{ #category : 'comparing' }
LDTerm >> hasSameValueAs: aTerm [
	"Answer true or false, or nil when nobody can say: two literals of an unknown datatype may have the same value or not."

	^ self = aTerm
]

{ #category : 'testing' }
LDTerm >> isBlankNode [

	^ false
]

{ #category : 'testing' }
LDTerm >> isIllTyped [
	"Whether I am a literal whose text does not fit its datatype."

	^ false
]

{ #category : 'testing' }
LDTerm >> isIri [

	^ false
]

{ #category : 'testing' }
LDTerm >> isLiteralTerm [
	"Not #isLiteral: Pharo asks this to know what can stand in source code."

	^ false
]

{ #category : 'index' }
LDTerm >> leafAdding: aTerm [
	"Answer the leaf that has my term and the other one. It is always another object: the caller knows that the term is not here yet."

	^ (LDTermSet new: 2)
		  add: self;
		  add: aTerm;
		  yourself
]

{ #category : 'index' }
LDTerm >> leafDo: aBlock [

	aBlock value: self
]

{ #category : 'index' }
LDTerm >> leafIncludes: aTerm [

	^ self = aTerm
]

{ #category : 'index' }
LDTerm >> leafRemoving: aTerm [
	"Nothing is left when the only term goes."

	^ nil
]

{ #category : 'index' }
LDTerm >> leafSize [

	^ 1
]

{ #category : 'printing' }
LDTerm >> printOn: aStream [

	self writeNTriplesOn: aStream
]

{ #category : 'comparing' }
LDTerm >> sortRank [
	"SPARQL sorts blank nodes before IRIs, and IRIs before literals."

	^ self subclassResponsibility
]

{ #category : 'writing' }
LDTerm >> writeNTriplesOn: aStream [

	self subclassResponsibility
]
