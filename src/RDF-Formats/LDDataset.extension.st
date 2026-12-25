Extension { #name : 'LDDataset' }

{ #category : '*RDF-Formats' }
LDDataset >> asNQuads [

	^ LDFormat nQuads stringOf: self
]

{ #category : '*RDF-Formats' }
LDDataset >> asTriG [

	^ LDFormat triG stringOf: self
]

{ #category : '*RDF-Formats' }
LDDataset class >> fromFile: aFileReference [
	"The end of the name tells the format."

	^ (LDFormat forFileName: aFileReference basename) readFile: aFileReference into: self new
]

{ #category : '*RDF-Formats' }
LDDataset class >> fromNQuads: aStringOrStream [

	^ self new read: aStringOrStream as: LDFormat nQuads
]

{ #category : '*RDF-Formats' }
LDDataset class >> fromTriG: aStringOrStream [

	^ self new read: aStringOrStream as: LDFormat triG
]

{ #category : '*RDF-Formats' }
LDDataset >> read: aStringOrStream as: aFormat [

	^ aFormat read: aStringOrStream into: self base: nil
]

{ #category : '*RDF-Formats' }
LDDataset >> writeToFile: aFileReference [
	"The end of the name tells the format."

	(LDFormat forFileName: aFileReference basename) write: self toFile: aFileReference
]
