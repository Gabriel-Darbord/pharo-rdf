"
I follow one fact whose predicate is none of some predicates: !(ex:knows|^ex:parent).

The predicates in forward are those of facts that leave the node, and those in backward of facts that lead to it. Nil says that facts of this direction are not followed.
"
Class {
	#name : 'LDNegatedPath',
	#superclass : 'LDPath',
	#instVars : [
		'forward',
		'backward'
	],
	#category : 'RDF-SPARQL-Paths',
	#package : 'RDF-SPARQL',
	#tag : 'Paths'
}

{ #category : 'instance creation' }
LDNegatedPath class >> forward: aCollectionOrNil backward: otherCollectionOrNil [
	"The predicates that are not followed in each direction. Nil follows no fact of the direction at all."

	^ self basicNew setForward: aCollectionOrNil backward: otherCollectionOrNil
]

{ #category : 'accessing' }
LDNegatedPath >> estimateFactsIn: aGraph [

	^ aGraph size
]

{ #category : 'following' }
LDNegatedPath >> from: aNode in: aGraph do: aBlock [

	forward ifNotNil: [
			aGraph
				matchSubject: aNode
				predicate: nil
				object: nil
				do: [ :subject :predicate :object | (forward includes: predicate) ifFalse: [ aBlock value: object ] ] ].
	backward ifNotNil: [
			aGraph
				matchSubject: nil
				predicate: nil
				object: aNode
				do: [ :subject :predicate :object | (backward includes: predicate) ifFalse: [ aBlock value: subject ] ] ]
]

{ #category : 'following' }
LDNegatedPath >> in: aGraph do: aBlock [

	aGraph
		matchSubject: nil
		predicate: nil
		object: nil
		do: [ :subject :predicate :object |
				(forward isNil or: [ forward includes: predicate ]) ifFalse: [ aBlock value: subject value: object ].
				(backward isNil or: [ backward includes: predicate ]) ifFalse: [ aBlock value: object value: subject ] ]
]

{ #category : 'comparing' }
LDNegatedPath >> parts [

	^ {
		  forward.
		  backward }
]

{ #category : 'following' }
LDNegatedPath >> reversed [

	^ self class forward: backward backward: forward
]

{ #category : 'initialization' }
LDNegatedPath >> setForward: aCollectionOrNil backward: otherCollectionOrNil [

	forward := aCollectionOrNil ifNotNil: [ aCollectionOrNil asArray ].
	backward := otherCollectionOrNil ifNotNil: [ otherCollectionOrNil asArray ]
]

{ #category : 'writing' }
LDNegatedPath >> writeOn: aSparqlWriter [

	aSparqlWriter nextPutAll: '!('.
	(forward ifNil: [ #(  ) ] ifNotNil: [ forward collect: [ :each | LDLinkPath on: each ] ])
	, (backward ifNil: [ #(  ) ] ifNotNil: [ backward collect: [ :each | LDInversePath on: (LDLinkPath on: each) ] ])
		do: [ :each | each writeOn: aSparqlWriter ]
		separatedBy: [ aSparqlWriter nextPutAll: '|' ].
	aSparqlWriter nextPutAll: ')'
]
