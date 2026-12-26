"
I follow a path from its end to its beginning: ^ex:knows.
"
Class {
	#name : 'LDInversePath',
	#superclass : 'LDPath',
	#instVars : [
		'path'
	],
	#category : 'RDF-SPARQL-Paths',
	#package : 'RDF-SPARQL',
	#tag : 'Paths'
}

{ #category : 'instance creation' }
LDInversePath class >> on: aPath [

	^ self basicNew setPath: aPath
]

{ #category : 'planning' }
LDInversePath >> canBeEmpty [

	^ path canBeEmpty
]

{ #category : 'accessing' }
LDInversePath >> estimateFactsIn: aGraph [

	^ path estimateFactsIn: aGraph
]

{ #category : 'following' }
LDInversePath >> from: aNode in: aGraph do: aBlock [

	path link ifNil: [ ^ path reversed from: aNode in: aGraph do: aBlock ] ifNotNil: [ :link |
			aGraph
				matchSubject: nil
				predicate: link
				object: aNode
				do: [ :subject :predicate :object | aBlock value: subject ] ]
]

{ #category : 'following' }
LDInversePath >> in: aGraph do: aBlock [

	path in: aGraph do: [ :start :end | aBlock value: end value: start ]
]

{ #category : 'comparing' }
LDInversePath >> parts [

	^ { path }
]

{ #category : 'accessing' }
LDInversePath >> path [

	^ path
]

{ #category : 'rewriting' }
LDInversePath >> patternsFrom: aSubject to: anObject in: aNamer [

	^ path patternsFrom: anObject to: aSubject in: aNamer
]

{ #category : 'following' }
LDInversePath >> reversed [

	^ path
]

{ #category : 'initialization' }
LDInversePath >> setPath: aPath [

	path := aPath
]

{ #category : 'writing' }
LDInversePath >> writeOn: aSparqlWriter [

	aSparqlWriter
		nextPutAll: '^';
		writeStep: path
]
