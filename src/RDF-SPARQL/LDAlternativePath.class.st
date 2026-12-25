"
I follow each of several paths: ex:name|ex:label.
"
Class {
	#name : 'LDAlternativePath',
	#superclass : 'LDPath',
	#instVars : [
		'alternatives'
	],
	#category : 'RDF-SPARQL-Paths',
	#package : 'RDF-SPARQL',
	#tag : 'Paths'
}

{ #category : 'instance creation' }
LDAlternativePath class >> of: aCollection [

	^ self basicNew setAlternatives: (aCollection collect: [ :each | each asPath ] as: Array)
]

{ #category : 'accessing' }
LDAlternativePath >> alternatives [

	^ alternatives
]

{ #category : 'planning' }
LDAlternativePath >> canBeEmpty [

	^ alternatives anySatisfy: [ :each | each canBeEmpty ]
]

{ #category : 'accessing' }
LDAlternativePath >> estimateFactsIn: aGraph [

	^ alternatives sum: [ :each | each estimateFactsIn: aGraph ]
]

{ #category : 'following' }
LDAlternativePath >> from: aNode in: aGraph do: aBlock [

	alternatives do: [ :each | each from: aNode in: aGraph do: aBlock ]
]

{ #category : 'following' }
LDAlternativePath >> in: aGraph do: aBlock [

	alternatives do: [ :each | each in: aGraph do: aBlock ]
]

{ #category : 'comparing' }
LDAlternativePath >> parts [

	^ alternatives
]

{ #category : 'following' }
LDAlternativePath >> reversed [

	^ self class of: (alternatives collect: [ :each | each reversed ])
]

{ #category : 'initialization' }
LDAlternativePath >> setAlternatives: anArray [

	alternatives := anArray
]

{ #category : 'writing' }
LDAlternativePath >> writeOn: aSparqlWriter [

	alternatives do: [ :each | aSparqlWriter writeStep: each ] separatedBy: [ aSparqlWriter nextPutAll: '|' ]
]
