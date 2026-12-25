"
I let a row pass when a test answers true. False and an error, which is nil, both stop it.
"
Class {
	#name : 'LDFilterStep',
	#superclass : 'LDStep',
	#instVars : [
		'test'
	],
	#category : 'RDF-SPARQL-Steps',
	#package : 'RDF-SPARQL',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
LDFilterStep class >> test: aBlock [

	^ self basicNew setTest: aBlock
]

{ #category : 'running' }
LDFilterStep >> run: aRow [

	(test value: aRow) == true ifTrue: [ next run: aRow ]
]

{ #category : 'running' }
LDFilterStep >> setTest: aBlock [

	test := aBlock
]
