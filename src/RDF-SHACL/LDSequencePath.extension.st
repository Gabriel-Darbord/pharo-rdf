Extension { #name : 'LDSequencePath' }

{ #category : '*RDF-SHACL' }
LDSequencePath >> addTo: aGraph [

	^ aGraph addList: (steps collect: [ :each | each addTo: aGraph ])
]

{ #category : '*RDF-SHACL' }
LDSequencePath >> way: anIndex from: aNode to: anEnd in: aGraph [
	"The way over my steps from this index on."

	| step |
	step := steps at: anIndex.
	anIndex = steps size ifTrue: [ ^ step wayFrom: aNode to: anEnd in: aGraph ].
	step from: aNode in: aGraph do: [ :next |
			(self
				 way: anIndex + 1
				 from: next
				 to: anEnd
				 in: aGraph) ifNotNil: [ :rest | ^ (step wayFrom: aNode to: next in: aGraph) , rest ] ].
	^ nil
]

{ #category : '*RDF-SHACL' }
LDSequencePath >> wayFrom: aNode to: anEnd in: aGraph [

	^ self
		  way: 1
		  from: aNode
		  to: anEnd
		  in: aGraph
]
