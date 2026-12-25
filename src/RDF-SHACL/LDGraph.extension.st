Extension { #name : 'LDGraph' }

{ #category : '*RDF-SHACL' }
LDGraph >> subclassesOf: aClass [
	"A Set with the class itself and all classes below it, as my facts with rdfs:subClassOf say."

	^ (LDRdfs subClassOf asPath inverse zeroOrMore valuesFrom: aClass in: self) asSet
]

{ #category : '*RDF-SHACL' }
LDGraph >> validateWith: aShapesGraph [
	"Check my facts with the shapes of a graph. Answer an LDReport."

	^ (LDShapes fromGraph: aShapesGraph) validate: self
]
