Class {
	#name : 'LDXmlReaderTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-Formats',
	#package : 'RDF-Tests',
	#tag : 'Formats'
}

{ #category : 'asserting' }
LDXmlReaderTest >> assertRefused: aText [

	self should: [ self stepsOf: aText ] raise: LDSyntaxError
]

{ #category : 'private' }
LDXmlReaderTest >> stepsOf: aText [
	"Each step as a short text."

	| reader |
	reader := LDXmlReader on: aText.
	^ Array streamContents: [ :steps |
			  [
				  reader next.
				  reader kind = #none ] whileFalse: [
					  steps nextPut: (reader kind caseOf: {
								   ([ #start ] -> [ '<' , reader name written , '>' ]).
								   ([ #end ] -> [ '</' , reader name written , '>' ]).
								   ([ #text ] -> [ reader text ]) }) ] ]
]

{ #category : 'tests' }
LDXmlReaderTest >> testEncodings [

	| text |
	text := '<?xml version="1.0" encoding="{1}"?><a>é</a>'.
	#( 'UTF-8' 'ISO-8859-1' 'UTF-16' ) do: [ :each |
			self
				assert: (self stepsOf: ((text format: { each }) encodeWith: (each = 'UTF-16'
								   ifTrue: [ 'utf-16be' ]
								   ifFalse: [ each ])))
				equals: #( '<a>' 'é' '</a>' ) ].
	self assertRefused: (text format: #( 'no-such' )) utf8Encoded
]

{ #category : 'tests' }
LDXmlReaderTest >> testEntityOfAnotherFileIsNotRead [

	self assertRefused: '<!DOCTYPE a [<!ENTITY x SYSTEM "file:///etc/hosts">]><a>&x;</a>'
]

{ #category : 'tests' }
LDXmlReaderTest >> testEntityOfTheText [

	self assert: (self stepsOf: '<!DOCTYPE a [<!ENTITY x "1&#50;"><!ENTITY y "&x;3">]><a>&y;</a>') equals: #( '<a>' '123' '</a>' )
]

{ #category : 'tests' }
LDXmlReaderTest >> testEntityWithoutEnd [

	self assertRefused: '<!DOCTYPE a [<!ENTITY x "&y;"><!ENTITY y "&x;">]><a>&y;</a>'.
	self assertRefused: (String streamContents: [ :stream |
				 stream nextPutAll: '<!DOCTYPE a [<!ENTITY x0 "0123456789">'.
				 1 to: 30 do: [ :each |
						 stream nextPutAll: ('<!ENTITY x{1} "{2}">' format: {
									  each.
									  ('' join: (Array new: 10 withAll: ('&x{1};' format: { (each - 1) }))) }) ].
				 stream nextPutAll: ']><a>&x30;</a>' ])
]

{ #category : 'tests' }
LDXmlReaderTest >> testErrorNamesThePlace [

	self should: [ self stepsOf: '<a>' , String lf , ' <b></a>' ] raise: LDSyntaxError withExceptionDo: [ :error |
			self
				assert: {
						error line.
						error column }
				equals: #( 2 5 ) ]
]

{ #category : 'tests' }
LDXmlReaderTest >> testNamespaces [

	| reader |
	reader := LDXmlReader on: '<a xmlns="urn:a" xmlns:p="urn:p"><p:b xmlns="" p:c="1" d="2"><e/></p:b></a>'.
	reader next.
	self assert: reader name namespace equals: 'urn:a'.
	reader next.
	self assert: reader name iri equals: 'urn:pb'.
	self assert: (reader attributes keys collect: [ :each | each iri ] as: Array) equals: #( 'urn:pc' 'd' ).
	reader next.
	self assertEmpty: reader name namespace
]

{ #category : 'tests' }
LDXmlReaderTest >> testRefusesWhatIsNotWellFormed [

	#( '' '<a>' '<a></b>' '<a/><b/>' '<a b="1" b="2"/>' '<a b=1/>' '<p:a/>' '<a>&no;</a>' '<a>&#0;</a>' '<a b="<"/>' '<a>]]></a>'
	   '<a' '<a><!-- -- --></a>' 'x<a/>' '<a/>x' '<a xmlns:p="urn:x" xmlns:q="urn:x" p:b="" q:b=""/>'
	   '<a><![CDATA[x</a>' '<1/>' ) do: [ :each | self assertRefused: each ]
]

{ #category : 'tests' }
LDXmlReaderTest >> testSteps [

	self
		assert: (self stepsOf: '<?xml version="1.0"?><a><b c="1"/>x&lt;&#65;<![CDATA[<y>]]></a>')
		equals: #( '<a>' '<b>' '</b>' 'x<A<y>' '</a>' )
]
