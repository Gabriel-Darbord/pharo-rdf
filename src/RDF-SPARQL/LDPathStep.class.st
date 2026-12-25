"
I follow an LDPath from the end that has a value already. When both have none, I give every beginning and every end in the graph.

A path such as p* leads from a node to itself without any fact. Between two variables, this counts for the nodes of the graph only. Then I must check a value that comes from elsewhere.
"
Class {
	#name : 'LDPathStep',
	#superclass : 'LDStep',
	#instVars : [
		'source',
		'path',
		'reversed',
		'start',
		'startPlace',
		'end',
		'endPlace',
		'needsNode'
	],
	#category : 'RDF-SPARQL-Steps',
	#package : 'RDF-SPARQL',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
LDPathStep class >> source: aSource pattern: aPathPattern places: anArray needsNode: aBoolean [

	^ self basicNew
		  setSource: aSource
		  pattern: aPathPattern
		  places: anArray
		  needsNode: aBoolean
]

{ #category : 'running' }
LDPathStep >> accepts: aTerm [

	^ needsNode not or: [ source graph includesNode: aTerm ]
]

{ #category : 'running' }
LDPathStep >> follow: aPath from: aTerm to: aPlace for: aRow [

	(self accepts: aTerm) ifFalse: [ ^ self ].
	aPath from: aTerm in: source graph do: [ :each |
			aRow at: aPlace put: each.
			next run: aRow ].
	aRow at: aPlace put: nil
]

{ #category : 'running' }
LDPathStep >> run: aRow [

	| knownStart knownEnd |
	knownStart := startPlace ifNil: [ start ] ifNotNil: [ aRow at: startPlace ].
	knownEnd := endPlace ifNil: [ end ] ifNotNil: [ aRow at: endPlace ].
	knownStart ifNil: [
			^ knownEnd ifNil: [ self runFromEverywhere: aRow ] ifNotNil: [
					  self
						  follow: reversed
						  from: knownEnd
						  to: startPlace
						  for: aRow ] ].
	knownEnd ifNil: [
			^ self
				  follow: path
				  from: knownStart
				  to: endPlace
				  for: aRow ].
	(self accepts: knownStart) ifFalse: [ ^ self ].
	path from: knownStart in: source graph do: [ :each | each = knownEnd ifTrue: [ next run: aRow ] ]
]

{ #category : 'running' }
LDPathStep >> runFromEverywhere: aRow [

	path in: source graph do: [ :from :to |
			aRow at: startPlace put: from.
			aRow at: endPlace put: to.
			next run: aRow ].
	aRow at: startPlace put: nil.
	aRow at: endPlace put: nil
]

{ #category : 'running' }
LDPathStep >> setSource: aSource pattern: aPathPattern places: anArray needsNode: aBoolean [

	source := aSource.
	path := aPathPattern path.
	reversed := path reversed.
	start := aPathPattern subject.
	end := aPathPattern object.
	startPlace := anArray first.
	endPlace := anArray second.
	needsNode := aBoolean
]
