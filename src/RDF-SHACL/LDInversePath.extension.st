Extension { #name : 'LDInversePath' }

{ #category : '*RDF-SHACL' }
LDInversePath >> addTo: aGraph [

	^ self addTo: aGraph as: #inversePath with: (path addTo: aGraph)
]

{ #category : '*RDF-SHACL' }
LDInversePath >> wayFrom: aNode to: anEnd in: aGraph [

	^ path wayFrom: anEnd to: aNode in: aGraph
]
