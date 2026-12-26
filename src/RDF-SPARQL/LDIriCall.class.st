"
I call a function that has an IRI for name: a conversion such as xsd:integer, or a function that the program gives. A function that nobody knows gives an error for each solution.
"
Class {
	#name : 'LDIriCall',
	#superclass : 'LDOperation',
	#instVars : [
		'iri'
	],
	#category : 'RDF-SPARQL-Expressions',
	#package : 'RDF-SPARQL',
	#tag : 'Expressions'
}

{ #category : 'instance creation' }
LDIriCall class >> on: anIri with: aCollection [

	^ self basicNew
		  setIri: anIri;
		  setArguments: aCollection
]

{ #category : 'accessing' }
LDIriCall >> iri [

	^ iri
]

{ #category : 'initialization' }
LDIriCall >> setIri: anIri [

	iri := anIri
]

{ #category : 'accessing' }
LDIriCall >> text [

	^ iri value
]

{ #category : 'evaluating' }
LDIriCall >> valueBlockIn: aScope [

	| blocks function |
	function := aScope functions blockFor: iri with: arguments size.
	blocks := arguments collect: [ :each | each valueBlockIn: aScope ].
	^ [ :row | (aScope valuesOf: blocks for: row) ifNotNil: [ :terms | function value: terms ] ]
]

{ #category : 'writing' }
LDIriCall >> writeOn: aSparqlWriter [

	aSparqlWriter
		writeNode: iri;
		writeArguments: arguments
]
