Class {
	#name : 'LDRdfXmlTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-Formats',
	#package : 'RDF-Tests',
	#tag : 'Formats'
}

{ #category : 'asserting' }
LDRdfXmlTest >> assert: aText isTurtle: aTurtleText [

	self
		assert: (self read: aText) asNTriples
		equals: (LDGraph fromTurtle: '@prefix ex: <http://example.org/> . ' , aTurtleText) asNTriples
]

{ #category : 'private' }
LDRdfXmlTest >> read: aText [
	"The text, inside rdf:RDF."

	^ LDFormat rdfXml
		  read:
		  ('<rdf:RDF xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#" xmlns:ex="http://example.org/">{1}</rdf:RDF>' format:
			   { aText })
		  into: LDGraph new
		  base: 'http://example.org/file'
]

{ #category : 'tests' }
LDRdfXmlTest >> testCommentInsideText [

	self
		assert: '<rdf:Description rdf:about="b"><ex:p>one<!-- two --> three</ex:p></rdf:Description>'
		isTurtle: 'ex:b ex:p "one three" .'
]

{ #category : 'tests' }
LDRdfXmlTest >> testElements [

	self
		assert:
		'<ex:Person rdf:about="ana" ex:name="Ana"><ex:age rdf:datatype="http://www.w3.org/2001/XMLSchema#integer">31</ex:age><ex:knows rdf:resource="#bo"/></ex:Person>'
		isTurtle: 'ex:ana a ex:Person ; ex:name "Ana" ; ex:age 31 ; ex:knows <http://example.org/file#bo> .'
]

{ #category : 'tests' }
LDRdfXmlTest >> testErrorNamesThePlace [

	self
		should: [ self read: String lf , '<rdf:Description rdf:about="b" rdf:ID="c"/>' ]
		raise: LDSyntaxError
		withExceptionDo: [ :error | self assert: error line equals: 2 ]
]

{ #category : 'tests' }
LDRdfXmlTest >> testListAndContainer [

	self
		assert: '<rdf:Bag rdf:about="b"><rdf:li>1</rdf:li><rdf:li>2</rdf:li></rdf:Bag>'
		isTurtle:
		'ex:b a <http://www.w3.org/1999/02/22-rdf-syntax-ns#Bag> ; <http://www.w3.org/1999/02/22-rdf-syntax-ns#_1> "1" ; <http://www.w3.org/1999/02/22-rdf-syntax-ns#_2> "2" .'.
	self
		assert:
		'<rdf:Description rdf:about="b"><ex:p rdf:parseType="Collection"><rdf:Description rdf:about="c"/></ex:p></rdf:Description>'
		isTurtle: 'ex:b ex:p ( ex:c ) .'
]

{ #category : 'tests' }
LDRdfXmlTest >> testRefusesToWriteWhatXmlCannotSay [

	self should: [ (LDGraph fromTurtle: '<a:b> <http://example.org/1> 1 .') asRdfXml ] raise: LDError.
	self should: [ (LDGraph fromTurtle: '<a:b> <a:b> "\u0001" .') asRdfXml ] raise: LDError
]
