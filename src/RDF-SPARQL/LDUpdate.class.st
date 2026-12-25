"
I am an update of SPARQL 1.1: operations that change a graph or a dataset, one after the other.

	| graph |
	graph := LDGraph fromTurtle: '@prefix : <http://example.org/> . :ana :age 31 .'.
	graph update: 'PREFIX : <http://example.org/> DELETE { ?x :age ?age } INSERT { ?x :age 32 } WHERE { ?x :age ?age }'

A program can make me without a text:

	| age |
	age := 'http://example.org/age' asIri.
	(LDUpdate of: { ((LDPattern facts: { { #x. age. #age } })
		delete: { { #x. age. #age } })
		insert: { { #x. age. 32 } } }) runOn: graph

All my operations are done, or none: after an error, the facts are as they were before. LOAD needs a block, see LDQueryOptions>>#fetchGraphsWith:.
"
Class {
	#name : 'LDUpdate',
	#superclass : 'Object',
	#traits : 'TLDEqualParts',
	#classTraits : 'TLDEqualParts classTrait',
	#instVars : [
		'operations',
		'prefixes',
		'base'
	],
	#category : 'RDF-SPARQL-Updates',
	#package : 'RDF-SPARQL',
	#tag : 'Updates'
}

{ #category : 'instance creation' }
LDUpdate class >> fromString: aString [
	"Read an update. Signal an LDSyntaxError, with the line and the column, when the text is not SPARQL."

	^ self fromString: aString base: nil
]

{ #category : 'instance creation' }
LDUpdate class >> fromString: aString base: anIriOrNil [
	"The base completes the relative IRIs of the text."

	^ (LDSparqlReader on: aString)
		  base: anIriOrNil;
		  readUpdate
]

{ #category : 'instance creation' }
LDUpdate class >> of: aCollection [
	"An update of these operations."

	^ self new
		  setOperations: aCollection;
		  yourself
]

{ #category : 'writing' }
LDUpdate >> asSparql [
	"My text, with my prefixes."

	^ String streamContents: [ :stream | (LDSparqlWriter on: stream) write: self ]
]

{ #category : 'accessing' }
LDUpdate >> base [
	"The LDIriReference that the function IRI completes a relative text with, or nil."

	^ base
]

{ #category : 'accessing' }
LDUpdate >> base: anLDIriReferenceOrNil [

	base := anLDIriReferenceOrNil
]

{ #category : 'initialization' }
LDUpdate >> initialize [

	super initialize.
	prefixes := LDPrefixes new
]

{ #category : 'accessing' }
LDUpdate >> operations [

	^ operations
]

{ #category : 'comparing' }
LDUpdate >> parts [

	^ { operations }
]

{ #category : 'accessing' }
LDUpdate >> prefixes [
	"They only make my text shorter."

	^ prefixes
]

{ #category : 'accessing' }
LDUpdate >> prefixes: anLDPrefixes [

	prefixes := anLDPrefixes
]

{ #category : 'printing' }
LDUpdate >> printOn: aStream [

	aStream << self class name << '(' << (LDSparqlWriter textOf: self) << ')'
]

{ #category : 'running' }
LDUpdate >> runOn: aGraphOrDataset [
	"Do all my operations, or none when one signals an error. Answer the graph or the dataset."

	^ self runOn: aGraphOrDataset options: LDQueryOptions new
]

{ #category : 'running' }
LDUpdate >> runOn: aGraphOrDataset options: anLDQueryOptions [

	| run |
	run := LDUpdateRun on: aGraphOrDataset asDataset options: anLDQueryOptions.
	run
		base: base;
		do: [ operations do: [ :each | each runIn: run ] ].
	^ aGraphOrDataset
]

{ #category : 'initialization' }
LDUpdate >> setOperations: aCollection [

	operations := aCollection asArray
]

{ #category : 'writing' }
LDUpdate >> writeOn: aSparqlWriter [

	operations do: [ :each | each writeOn: aSparqlWriter ] separatedBy: [
			aSparqlWriter
				nextPutAll: ' ;';
				newLine ]
]
