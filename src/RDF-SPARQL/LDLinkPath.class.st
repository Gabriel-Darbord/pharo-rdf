"
I am the shortest path: one fact with my predicate.
"
Class {
	#name : 'LDLinkPath',
	#superclass : 'LDPath',
	#instVars : [
		'predicate'
	],
	#category : 'RDF-SPARQL-Paths',
	#package : 'RDF-SPARQL',
	#tag : 'Paths'
}

{ #category : 'instance creation' }
LDLinkPath class >> on: anIri [

	^ self basicNew setPredicate: anIri
]

{ #category : 'accessing' }
LDLinkPath >> estimateFactsIn: aGraph [

	^ aGraph countSubject: nil predicate: predicate object: nil
]

{ #category : 'following' }
LDLinkPath >> from: aNode in: aGraph do: aBlock [

	aGraph
		matchSubject: aNode
		predicate: predicate
		object: nil
		do: [ :subject :link :object | aBlock value: object ]
]

{ #category : 'following' }
LDLinkPath >> in: aGraph do: aBlock [

	aGraph
		matchSubject: nil
		predicate: predicate
		object: nil
		do: [ :subject :link :object | aBlock value: subject value: object ]
]

{ #category : 'testing' }
LDLinkPath >> isSimple [

	^ true
]

{ #category : 'accessing' }
LDLinkPath >> link [

	^ predicate
]

{ #category : 'comparing' }
LDLinkPath >> parts [

	^ { predicate }
]

{ #category : 'rewriting' }
LDLinkPath >> patternsFrom: aSubject to: anObject in: aNamer [

	^ { (LDTriplePattern subject: aSubject predicate: predicate object: anObject) }
]

{ #category : 'following' }
LDLinkPath >> reversed [

	^ LDInversePath on: self
]

{ #category : 'initialization' }
LDLinkPath >> setPredicate: anIri [

	predicate := anIri
]

{ #category : 'writing' }
LDLinkPath >> writeOn: aSparqlWriter [

	aSparqlWriter writeVerb: predicate
]
