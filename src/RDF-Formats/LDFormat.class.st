"
I am a format of files with facts: its name, its media type, the ends of its file names, its reader and its writer.

	LDFormat turtle mediaType.
	(LDFormat forFileName: 'people.nq') name

I read into a graph or a dataset, and write one:

	| graph |
	graph := LDGraph new.
	LDFormat turtle read: '<http://example.org/a> a <http://example.org/B> .' into: graph base: nil.
	String streamContents: [ :stream | LDFormat nTriples write: graph on: stream ]
"
Class {
	#name : 'LDFormat',
	#superclass : 'Object',
	#instVars : [
		'name',
		'mediaType',
		'extensions',
		'readerClass',
		'writerClass'
	],
	#classInstVars : [
		'all'
	],
	#category : 'RDF-Formats-Formats',
	#package : 'RDF-Formats',
	#tag : 'Formats'
}

{ #category : 'accessing' }
LDFormat class >> all [
	"Turtle first, because it is the one to prefer."

	^ all ifNil: [
			  all := {
				         (self
					          named: 'Turtle'
					          mediaType: 'text/turtle'
					          extensions: #( 'ttl' 'turtle' )
					          reader: LDTurtleReader
					          writer: LDTurtleWriter).
				         (self
					          named: 'TriG'
					          mediaType: 'application/trig'
					          extensions: #( 'trig' )
					          reader: LDTriGReader
					          writer: LDTriGWriter).
				         (self
					          named: 'N-Triples'
					          mediaType: 'application/n-triples'
					          extensions: #( 'nt' )
					          reader: LDNTriplesReader
					          writer: LDNTriplesWriter).
				         (self
					          named: 'N-Quads'
					          mediaType: 'application/n-quads'
					          extensions: #( 'nq' )
					          reader: LDNQuadsReader
					          writer: LDNQuadsWriter).
				         (self
					          named: 'RDF/XML'
					          mediaType: 'application/rdf+xml'
					          extensions: #( 'rdf' 'owl' 'xml' )
					          reader: LDRdfXmlReader
					          writer: LDRdfXmlWriter) } ]
]

{ #category : 'accessing' }
LDFormat class >> forFileName: aString [
	"The format that the end of the name tells. Signal an error when it tells none."

	| extension |
	extension := (aString copyAfterLast: $.) asLowercase.
	^ self all
		  detect: [ :each | each extensions includes: extension ]
		  ifNone: [ LDError signal: ('No format of facts has files with the extension "{1}".' format: { extension }) ]
]

{ #category : 'accessing' }
LDFormat class >> forMediaType: aString [
	"The parameters, as in text/turtle; charset=utf-8, are ignored."

	| type |
	type := (aString copyUpTo: $;) trimBoth asLowercase.
	^ self all
		  detect: [ :each | each mediaType = type ]
		  ifNone: [ LDError signal: ('No format of facts has the media type "{1}".' format: { type }) ]
]

{ #category : 'class initialization' }
LDFormat class >> initialize [
	"The list is made again when the code changes."

	<script>
	all := nil
]

{ #category : 'accessing' }
LDFormat class >> nQuads [

	^ self named: 'N-Quads'
]

{ #category : 'accessing' }
LDFormat class >> nTriples [

	^ self named: 'N-Triples'
]

{ #category : 'accessing' }
LDFormat class >> named: aName [

	^ self all detect: [ :each | each name = aName ]
]

{ #category : 'accessing' }
LDFormat class >> named: aName mediaType: aMediaType extensions: someExtensions reader: aReaderClass writer: aWriterClass [

	^ self new
		  setName: aName
		  mediaType: aMediaType
		  extensions: someExtensions
		  reader: aReaderClass
		  writer: aWriterClass
]

{ #category : 'accessing' }
LDFormat class >> rdfXml [

	^ self named: 'RDF/XML'
]

{ #category : 'accessing' }
LDFormat class >> triG [

	^ self named: 'TriG'
]

{ #category : 'accessing' }
LDFormat class >> turtle [

	^ self named: 'Turtle'
]

{ #category : 'accessing' }
LDFormat >> extensions [

	^ extensions
]

{ #category : 'accessing' }
LDFormat >> mediaType [

	^ mediaType
]

{ #category : 'accessing' }
LDFormat >> name [

	^ name
]

{ #category : 'printing' }
LDFormat >> printOn: aStream [

	aStream nextPutAll: name
]

{ #category : 'reading' }
LDFormat >> read: aStringOrStream into: aGraphOrDataset base: anIriOrNil [
	"Add the facts of the text, and its prefixes."

	| reader |
	reader := self readerOn: aStringOrStream base: anIriOrNil.
	reader quadsDo: [ :subject :predicate :object :graph |
			aGraphOrDataset
				addSubject: subject
				predicate: predicate
				object: object
				graph: graph ].
	aGraphOrDataset prefixes addAll: reader prefixes.
	^ aGraphOrDataset
]

{ #category : 'reading' }
LDFormat >> readFile: aFileReference into: aGraphOrDataset [
	"The address of the file is the base of its relative IRIs."

	^ aFileReference binaryReadStreamDo: [ :stream |
		  self read: stream into: aGraphOrDataset base: aFileReference asZnUrl printString ]
]

{ #category : 'reading' }
LDFormat >> readerOn: aStringOrStream base: anIriOrNil [

	^ (readerClass on: aStringOrStream)
		  base: anIriOrNil;
		  yourself
]

{ #category : 'initialization' }
LDFormat >> setName: aString mediaType: aMediaType extensions: someExtensions reader: aReaderClass writer: aWriterClass [

	name := aString.
	mediaType := aMediaType.
	extensions := someExtensions.
	readerClass := aReaderClass.
	writerClass := aWriterClass
]

{ #category : 'writing' }
LDFormat >> stringOf: aGraphOrDataset [

	^ String streamContents: [ :stream | self write: aGraphOrDataset on: stream ]
]

{ #category : 'writing' }
LDFormat >> write: aGraphOrDataset on: aStream [
	"The stream takes characters. A file needs one that encodes them in UTF-8, as #write:toFile: makes."

	(writerClass on: aStream) write: aGraphOrDataset
]

{ #category : 'writing' }
LDFormat >> write: aGraphOrDataset toFile: aFileReference [
	"Replace the file when it exists. The text goes to another file first, so the old one stays when the graph cannot be written."

	| new |
	new := aFileReference parent / (aFileReference basename , '.' , UUID new asString36).
	[
		new writeStreamEncoded: 'utf8' do: [ :stream | self write: aGraphOrDataset on: stream ].
		aFileReference ensureDelete.
		new renameTo: aFileReference basename ] ifCurtailed: [ new ensureDelete ]
]
