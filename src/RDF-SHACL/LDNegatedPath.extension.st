Extension { #name : 'LDNegatedPath' }

{ #category : '*RDF-SHACL' }
LDNegatedPath >> wayFrom: aNode to: anEnd in: aGraph [

	forward ifNotNil: [
			(aGraph triplesWithSubject: aNode predicate: nil object: anEnd) do: [ :each |
				(forward includes: each predicate) ifFalse: [ ^ { each } ] ] ].
	backward ifNotNil: [
			(aGraph triplesWithSubject: anEnd predicate: nil object: aNode) do: [ :each |
				(backward includes: each predicate) ifFalse: [ ^ { each } ] ] ].
	^ nil
]
