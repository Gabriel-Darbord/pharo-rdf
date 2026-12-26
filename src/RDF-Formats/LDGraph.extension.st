Extension { #name : 'LDGraph' }

{ #category : '*RDF-Formats' }
LDGraph >> asNTriples [

	^ LDFormat nTriples stringOf: self
]

{ #category : '*RDF-Formats' }
LDGraph >> asRdfXml [

	^ LDFormat rdfXml stringOf: self
]

{ #category : '*RDF-Formats' }
LDGraph >> asTurtle [

	^ LDFormat turtle stringOf: self
]

{ #category : '*RDF-Formats' }
LDGraph class >> fromFile: aFileReference [
	"The end of the name tells the format."

	^ (LDFormat forFileName: aFileReference basename) readFile: aFileReference into: self new
]

{ #category : '*RDF-Formats' }
LDGraph class >> fromNTriples: aStringOrStream [

	^ self new read: aStringOrStream as: LDFormat nTriples
]

{ #category : '*RDF-Formats' }
LDGraph class >> fromRdfXml: aStringOrStream [

	^ self new read: aStringOrStream as: LDFormat rdfXml
]

{ #category : '*RDF-Formats' }
LDGraph class >> fromTurtle: aStringOrStream [

	^ self new read: aStringOrStream as: LDFormat turtle
]

{ #category : '*RDF-Formats' }
LDGraph >> read: aStringOrStream as: aFormat [

	^ aFormat read: aStringOrStream into: self base: nil
]

{ #category : '*RDF-Formats' }
LDGraph >> writeToFile: aFileReference [
	"The end of the name tells the format."

	(LDFormat forFileName: aFileReference basename) write: self toFile: aFileReference
]
