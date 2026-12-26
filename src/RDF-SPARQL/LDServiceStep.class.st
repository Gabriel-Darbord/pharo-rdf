"
I ask another server for SERVICE ?server. The variable must have a value when a row reaches me. I use the block that the program gave in its LDQueryOptions, and I open no connection myself.
"
Class {
	#name : 'LDServiceStep',
	#superclass : 'LDStep',
	#instVars : [
		'pattern',
		'execution',
		'place',
		'columns',
		'places'
	],
	#category : 'RDF-SPARQL-Steps',
	#package : 'RDF-SPARQL',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
LDServiceStep class >> pattern: aServicePattern chain: aChain [

	^ self basicNew setPattern: aServicePattern chain: aChain
]

{ #category : 'running' }
LDServiceStep >> run: aRow [

	(execution rowsOf: columns fromService: pattern at: (aRow at: place)) do: [ :each | self runNextWith: each at: places in: aRow ]
]

{ #category : 'running' }
LDServiceStep >> setPattern: aServicePattern chain: aChain [

	pattern := aServicePattern.
	execution := aChain frame execution.
	place := aChain frame placeOf: aServicePattern name.
	columns := aServicePattern columns.
	places := columns collect: [ :each | aChain frame placeOf: each ]
]
