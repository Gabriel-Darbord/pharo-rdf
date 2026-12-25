"
I am a term seen in a graph. I read and write the facts about it.

	| foaf graph |
	foaf := LDNamespace on: 'http://xmlns.com/foaf/0.1/'.
	graph := LDGraph new.
	(graph node: 'http://example.org/ana' asIri)
		at: foaf / 'name' add: 'Ana';
		at: foaf / 'nick' add: 'An'.
	(graph node: 'http://example.org/ana' asIri) at: foaf / 'name'

#outgoing answers the facts with my term as subject, and #incoming those with my term as object.
"
Class {
	#name : 'LDNode',
	#superclass : 'Object',
	#instVars : [
		'graph',
		'term'
	],
	#category : 'RDF-Core-Graphs',
	#package : 'RDF-Core',
	#tag : 'Graphs'
}

{ #category : 'instance creation' }
LDNode class >> on: aTerm in: aGraph [

	^ self new setTerm: aTerm graph: aGraph
]

{ #category : 'accessing' }
LDNode >> allAt: aPredicate [

	^ graph objectsOf: term predicate: aPredicate
]

{ #category : 'converting' }
LDNode >> asRdfTerm [

	^ term
]

{ #category : 'accessing' }
LDNode >> at: aPredicate [
	"The object of the fact with this predicate. When there are several, any of them."

	^ self at: aPredicate ifAbsent: [ KeyNotFound signalFor: aPredicate ]
]

{ #category : 'accessing' }
LDNode >> at: aPredicate add: anObject [

	graph add: {
			term.
			aPredicate.
			anObject }
]

{ #category : 'accessing' }
LDNode >> at: aPredicate ifAbsent: aBlock [

	graph
		matchSubject: term
		predicate: aPredicate
		object: nil
		do: [ :subject :predicate :object | ^ object ].
	^ aBlock value
]

{ #category : 'accessing' }
LDNode >> at: aPredicate put: anObject [
	"The only object with this predicate becomes this one."

	(self allAt: aPredicate) do: [ :each | graph removeSubject: term predicate: aPredicate object: each ].
	self at: aPredicate add: anObject
]

{ #category : 'accessing' }
LDNode >> graph [

	^ graph
]

{ #category : 'enumerating' }
LDNode >> incoming [
	"The facts that have my term as object."

	^ graph triplesWithSubject: nil predicate: nil object: term
]

{ #category : 'enumerating' }
LDNode >> outgoing [
	"The facts that have my term as subject."

	^ graph triplesWithSubject: term predicate: nil object: nil
]

{ #category : 'printing' }
LDNode >> printOn: aStream [

	aStream
		print: term;
		nextPutAll: ' in ';
		print: graph
]

{ #category : 'initialization' }
LDNode >> setTerm: aTerm graph: aGraph [

	term := aTerm.
	graph := aGraph
]

{ #category : 'accessing' }
LDNode >> term [

	^ term
]
