"
I am one of the four formats for the answer of a query: JSON, XML, CSV and TSV. An answer is LDSolutions, or true or false.

	LDResultFormat json stringOf: true

CSV keeps only the text of each term, so what I write in it cannot be read back.
"
Class {
	#name : 'LDResultFormat',
	#superclass : 'Object',
	#instVars : [
		'name',
		'mediaType',
		'extensions',
		'readerClass',
		'writerClass'
	],
	#category : 'RDF-SPARQL-Results',
	#package : 'RDF-SPARQL',
	#tag : 'Results'
}

{ #category : 'accessing' }
LDResultFormat class >> all [

	^ {
		  self json.
		  self xml.
		  self csv.
		  self tsv }
]

{ #category : 'accessing' }
LDResultFormat class >> csv [

	^ self
		  named: 'CSV'
		  mediaType: 'text/csv'
		  extensions: #( 'csv' )
		  reader: nil
		  writer: LDCsvResultWriter
]

{ #category : 'accessing' }
LDResultFormat class >> forFileName: aString [

	| extension |
	extension := (aString copyAfterLast: $.) asLowercase.
	^ self all
		  detect: [ :each | each extensions includes: extension ]
		  ifNone: [ LDError signal: ('No format of results has files with the extension "{1}".' format: { extension }) ]
]

{ #category : 'accessing' }
LDResultFormat class >> forMediaType: aString [
	"The parameters after a semicolon are ignored."

	| type |
	type := (aString copyUpTo: $;) trimBoth asLowercase.
	^ self all
		  detect: [ :each | each mediaType = type ]
		  ifNone: [ LDError signal: ('No format of results has the media type "{1}".' format: { type }) ]
]

{ #category : 'accessing' }
LDResultFormat class >> json [

	^ self
		  named: 'JSON'
		  mediaType: 'application/sparql-results+json'
		  extensions: #( 'srj' 'json' )
		  reader: LDJsonResultReader
		  writer: LDJsonResultWriter
]

{ #category : 'instance creation' }
LDResultFormat class >> named: aName mediaType: aMediaType extensions: someExtensions reader: aReaderClass writer: aWriterClass [

	^ self new
		  setName: aName
		  mediaType: aMediaType
		  extensions: someExtensions
		  reader: aReaderClass
		  writer: aWriterClass
]

{ #category : 'accessing' }
LDResultFormat class >> tsv [

	^ self
		  named: 'TSV'
		  mediaType: 'text/tab-separated-values'
		  extensions: #( 'tsv' )
		  reader: LDTsvResultReader
		  writer: LDTsvResultWriter
]

{ #category : 'accessing' }
LDResultFormat class >> xml [

	^ self
		  named: 'XML'
		  mediaType: 'application/sparql-results+xml'
		  extensions: #( 'srx' 'xml' )
		  reader: LDXmlResultReader
		  writer: LDXmlResultWriter
]

{ #category : 'accessing' }
LDResultFormat >> extensions [

	^ extensions
]

{ #category : 'accessing' }
LDResultFormat >> mediaType [

	^ mediaType
]

{ #category : 'accessing' }
LDResultFormat >> name [

	^ name
]

{ #category : 'printing' }
LDResultFormat >> printOn: aStream [

	aStream nextPutAll: name
]

{ #category : 'reading' }
LDResultFormat >> read: aStringOrStream [
	"LDSolutions, or true or false. The stream or the string has characters, or bytes in UTF-8."

	readerClass ifNil: [ LDError signal: name , ' does not say what the terms are, so an answer cannot be read back from it.' ].
	^ readerClass new read: aStringOrStream
]

{ #category : 'initialization' }
LDResultFormat >> setName: aString mediaType: aMediaType extensions: someExtensions reader: aReaderClass writer: aWriterClass [

	name := aString.
	mediaType := aMediaType.
	extensions := someExtensions.
	readerClass := aReaderClass.
	writerClass := aWriterClass
]

{ #category : 'writing' }
LDResultFormat >> stringOf: anAnswer [

	^ String streamContents: [ :stream | self write: anAnswer on: stream ]
]

{ #category : 'writing' }
LDResultFormat >> write: anAnswer on: aStream [
	"The stream takes characters."

	(writerClass on: aStream) write: anAnswer
]
