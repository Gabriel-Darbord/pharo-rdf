"
I let a row pass when two of its places hold the same term. A pattern with one variable two times, such as ?x :knows ?x, needs me.
"
Class {
	#name : 'LDSameStep',
	#superclass : 'LDStep',
	#instVars : [
		'place',
		'otherPlace'
	],
	#category : 'RDF-SPARQL-Steps',
	#package : 'RDF-SPARQL',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
LDSameStep class >> place: anInteger and: otherInteger [

	^ self basicNew setPlace: anInteger and: otherInteger
]

{ #category : 'running' }
LDSameStep >> run: aRow [

	(aRow at: place) = (aRow at: otherPlace) ifTrue: [ next run: aRow ]
]

{ #category : 'running' }
LDSameStep >> setPlace: anInteger and: otherInteger [

	place := anInteger.
	otherPlace := otherInteger
]
