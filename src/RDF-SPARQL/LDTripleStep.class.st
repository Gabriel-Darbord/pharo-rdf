"
I find the facts that fit one pattern. Each part of the pattern is a term, or a variable with its place in the row. What has a value already is given to the index of the graph.
"
Class {
	#name : 'LDTripleStep',
	#superclass : 'LDStep',
	#instVars : [
		'source',
		'subject',
		'subjectPlace',
		'predicate',
		'predicatePlace',
		'object',
		'objectPlace'
	],
	#category : 'RDF-SPARQL-Steps',
	#package : 'RDF-SPARQL',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
LDTripleStep class >> source: aSource pattern: aTriplePattern places: anArray [

	^ self basicNew setSource: aSource pattern: aTriplePattern places: anArray
]

{ #category : 'running' }
LDTripleStep >> run: aRow [

	| knownSubject knownPredicate knownObject |
	knownSubject := subjectPlace ifNil: [ subject ] ifNotNil: [ aRow at: subjectPlace ].
	knownPredicate := predicatePlace ifNil: [ predicate ] ifNotNil: [ aRow at: predicatePlace ].
	knownObject := objectPlace ifNil: [ object ] ifNotNil: [ aRow at: objectPlace ].
	source graph
		matchSubject: knownSubject
		predicate: knownPredicate
		object: knownObject
		do: [ :one :link :other |
				knownSubject ifNil: [ aRow at: subjectPlace put: one ].
				knownPredicate ifNil: [ aRow at: predicatePlace put: link ].
				knownObject ifNil: [ aRow at: objectPlace put: other ].
				next run: aRow ].
	knownSubject ifNil: [ aRow at: subjectPlace put: nil ].
	knownPredicate ifNil: [ aRow at: predicatePlace put: nil ].
	knownObject ifNil: [ aRow at: objectPlace put: nil ]
]

{ #category : 'running' }
LDTripleStep >> setSource: aSource pattern: aTriplePattern places: anArray [

	source := aSource.
	subject := aTriplePattern subject.
	predicate := aTriplePattern predicate.
	object := aTriplePattern object.
	subjectPlace := anArray first.
	predicatePlace := anArray second.
	objectPlace := anArray third
]
