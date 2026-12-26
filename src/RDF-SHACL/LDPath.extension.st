Extension { #name : 'LDPath' }

{ #category : '*RDF-SHACL' }
LDPath >> addTo: aGraph [
	"Write me with facts, as SHACL does. Answer the node that stands for me."

	LDError signal: 'SHACL has no such path: ' , self printString
]

{ #category : '*RDF-SHACL' }
LDPath >> addTo: aGraph as: aName with: aNode [
	"A new blank node with one fact."

	| node |
	node := LDBlankNode new.
	aGraph addSubject: node predicate: (LDShacl iri: aName) object: aNode.
	^ node
]

{ #category : '*RDF-SHACL' }
LDPath >> wayFrom: aNode to: anEnd in: aGraph [
	"The facts of one way between the two nodes, as LDTriple, or nil when there is none. It is a short way, when I can go round."

	^ self subclassResponsibility
]
