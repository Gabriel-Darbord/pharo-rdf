"
I am a way from one node to another over several facts, as foaf:knows+/foaf:name. Queries and SHACL shapes use me.

	| knows name |
	knows := 'http://xmlns.com/foaf/0.1/knows' asIri asPath.
	name := 'http://xmlns.com/foaf/0.1/name' asIri asPath.
	knows oneOrMore / name.
	knows inverse | knows

I can be followed in a graph without a query:

	| graph |
	graph := LDGraph fromTurtle: '@prefix : <http://example.org/> . :a :knows :b . :b :knows :c .'.
	('http://example.org/knows' asIri asPath oneOrMore) valuesFrom: 'http://example.org/a' asIri in: graph

A path with + * or ? gives each node once. The other paths give a node as many times as there are ways to it, as the standard says.
"
Class {
	#name : 'LDPath',
	#superclass : 'Object',
	#traits : 'TLDEqualParts',
	#classTraits : 'TLDEqualParts classTrait',
	#category : 'RDF-SPARQL-Paths',
	#package : 'RDF-SPARQL',
	#tag : 'Paths'
}

{ #category : 'building' }
LDPath >> / aPath [
	"Me, and then the other path. The other one can be an IRI."

	^ LDSequencePath of: {
			  self.
			  aPath asPath }
]

{ #category : 'converting' }
LDPath >> asPath [

	^ self
]

{ #category : 'converting' }
LDPath >> asSparqlNode [

	^ self
]

{ #category : 'planning' }
LDPath >> canBeEmpty [
	"Whether I lead from a node to itself without any fact."

	^ false
]

{ #category : 'accessing' }
LDPath >> estimateFactsIn: aGraph [
	"About how many ways there are."

	^ self subclassResponsibility
]

{ #category : 'following' }
LDPath >> from: aNode in: aGraph do: aBlock [
	"Give each node at the end of a way that begins at the node."

	self subclassResponsibility
]

{ #category : 'following' }
LDPath >> in: aGraph do: aBlock [
	"Give the beginning and the end of every way in the graph."

	self subclassResponsibility
]

{ #category : 'building' }
LDPath >> inverse [
	"Me, followed from the end to the beginning."

	^ LDInversePath on: self
]

{ #category : 'testing' }
LDPath >> isPath [

	^ true
]

{ #category : 'testing' }
LDPath >> isSimple [
	"Whether my text needs no parentheses in a longer path."

	^ false
]

{ #category : 'accessing' }
LDPath >> link [
	"My predicate when I am one fact, or nil."

	^ nil
]

{ #category : 'building' }
LDPath >> oneOrMore [

	^ LDRepeatedPath on: self allowsNone: false allowsMany: true
]

{ #category : 'rewriting' }
LDPath >> patternsFrom: aSubject to: anObject in: aNamer [
	"Patterns that mean the same as me between these two, simpler where there are some. They can be put in any order."

	^ { (LDPathPattern subject: aSubject path: self object: anObject) }
]

{ #category : 'printing' }
LDPath >> printOn: aStream [

	aStream << self class name << '(' << (LDSparqlWriter textOf: self) << ')'
]

{ #category : 'following' }
LDPath >> reversed [
	"The path that goes from my ends to my beginnings. It has the inverse only at the single facts, so it is quick to follow."

	^ self subclassResponsibility
]

{ #category : 'following' }
LDPath >> valuesFrom: aNode in: aGraph [

	| found |
	found := OrderedCollection new.
	self from: aNode in: aGraph do: [ :each | found add: each ].
	^ found
]

{ #category : 'writing' }
LDPath >> writeOn: aSparqlWriter [

	self subclassResponsibility
]

{ #category : 'building' }
LDPath >> zeroOrMore [

	^ LDRepeatedPath on: self allowsNone: true allowsMany: true
]

{ #category : 'building' }
LDPath >> zeroOrOne [

	^ LDRepeatedPath on: self allowsNone: true allowsMany: false
]

{ #category : 'building' }
LDPath >> | aPath [
	"Me or the other path."

	^ LDAlternativePath of: {
			  self.
			  aPath asPath }
]
