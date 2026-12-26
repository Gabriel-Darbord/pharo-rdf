Extension { #name : 'LDRepeatedPath' }

{ #category : '*RDF-SHACL' }
LDRepeatedPath >> addTo: aGraph [

	| name |
	name := allowsMany
		        ifFalse: [ #zeroOrOnePath ]
		        ifTrue: [
				        allowsNone
					        ifTrue: [ #zeroOrMorePath ]
					        ifFalse: [ #oneOrMorePath ] ].
	^ self addTo: aGraph as: name with: (path addTo: aGraph)
]

{ #category : '*RDF-SHACL' }
LDRepeatedPath >> wayFrom: aNode to: anEnd in: aGraph [
	"Go one step further each time, and remember where each node was reached from."

	| before waiting |
	(allowsNone and: [ aNode = anEnd ]) ifTrue: [ ^ #(  ) ].
	before := Dictionary new.
	waiting := OrderedCollection with: aNode.
	[ waiting isEmpty ] whileFalse: [
			| node |
			node := waiting removeFirst.
			path from: node in: aGraph do: [ :next |
					(before includesKey: next) ifFalse: [
							before at: next put: node.
							next = anEnd ifTrue: [
									^ self
										  wayTo: anEnd
										  from: aNode
										  over: before
										  in: aGraph ].
							allowsMany ifTrue: [ waiting add: next ] ] ] ].
	^ nil
]

{ #category : '*RDF-SHACL' }
LDRepeatedPath >> wayTo: anEnd from: aNode over: aDictionary in: aGraph [
	"The dictionary has the node before each node."

	| way node |
	way := #(  ).
	node := anEnd.
	[
		| previous |
		previous := aDictionary at: node.
		way := (path wayFrom: previous to: node in: aGraph) , way.
		node := previous.
		node = aNode ] whileFalse.
	^ way
]
