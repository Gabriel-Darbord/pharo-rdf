"
I write N-Triples: each fact on its own line. A dataset with named graphs needs LDNQuadsWriter.

	String streamContents: [ :stream |
		(LDNTriplesWriter on: stream) write: (LDGraph new add: { LDRdf type. LDRdfs label. 'type' }; yourself) ]
"
Class {
	#name : 'LDNTriplesWriter',
	#superclass : 'LDWriter',
	#category : 'RDF-Formats-Writing',
	#package : 'RDF-Formats',
	#tag : 'Writing'
}

{ #category : 'writing' }
LDNTriplesWriter >> write: aGraphOrDataset [

	self writeGraph: (self needOneGraph: aGraphOrDataset) name: nil
]

{ #category : 'writing' }
LDNTriplesWriter >> writeGraph: aGraph name: aNameOrNil [

	(self subjectsOf: aGraph) do: [ :subject |
			(self predicatesOf: subject in: aGraph) do: [ :predicate |
					(self objectsOf: subject predicate: predicate in: aGraph) do: [ :object |
							self writeTerm: subject.
							self writeTerm: predicate.
							self writeTerm: object.
							aNameOrNil ifNotNil: [ self writeTerm: aNameOrNil ].
							stream
								nextPut: $.;
								lf ] ] ]
]

{ #category : 'writing' }
LDNTriplesWriter >> writeTerm: aTerm [
	"And a space after it."

	aTerm isBlankNode
		ifTrue: [
				stream
					nextPutAll: '_:';
					nextPutAll: (self labelOf: aTerm) ]
		ifFalse: [ aTerm writeNTriplesOn: stream ].
	stream space
]
