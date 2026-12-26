Extension { #name : 'LDLinkPath' }

{ #category : '*RDF-SHACL' }
LDLinkPath >> addTo: aGraph [

	^ predicate
]

{ #category : '*RDF-SHACL' }
LDLinkPath >> wayFrom: aNode to: anEnd in: aGraph [

	aNode isLiteralTerm ifTrue: [ ^ nil ].
	^ (aGraph includesSubject: aNode predicate: predicate object: anEnd) ifTrue: [
		  { (LDTriple subject: aNode predicate: predicate object: anEnd) } ]
]
