Extension { #name : 'LDAlternativePath' }

{ #category : '*RDF-SHACL' }
LDAlternativePath >> addTo: aGraph [

	^ self addTo: aGraph as: #alternativePath with: (aGraph addList: (alternatives collect: [ :each | each addTo: aGraph ]))
]

{ #category : '*RDF-SHACL' }
LDAlternativePath >> wayFrom: aNode to: anEnd in: aGraph [

	alternatives do: [ :each | (each wayFrom: aNode to: anEnd in: aGraph) ifNotNil: [ :way | ^ way ] ].
	^ nil
]
