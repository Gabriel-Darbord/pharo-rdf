"
I give each row to several chains, one after the other. They all go on with the same next step.
"
Class {
	#name : 'LDUnionStep',
	#superclass : 'LDStep',
	#instVars : [
		'chains',
		'branches'
	],
	#category : 'RDF-SPARQL-Steps',
	#package : 'RDF-SPARQL',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
LDUnionStep class >> on: chains [

	^ self basicNew setChains: chains
]

{ #category : 'running' }
LDUnionStep >> next: aStep [

	super next: aStep.
	branches := chains collect: [ :each | each linkedTo: aStep ]
]

{ #category : 'running' }
LDUnionStep >> run: aRow [

	branches do: [ :each | each run: aRow ]
]

{ #category : 'running' }
LDUnionStep >> setChains: aCollection [

	chains := aCollection
]
