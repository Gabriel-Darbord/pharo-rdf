"
I am one operation of an update. My subclasses say what I change.
"
Class {
	#name : 'LDUpdateOperation',
	#superclass : 'Object',
	#traits : 'TLDEqualParts',
	#classTraits : 'TLDEqualParts classTrait',
	#category : 'RDF-SPARQL-Updates',
	#package : 'RDF-SPARQL',
	#tag : 'Updates'
}

{ #category : 'printing' }
LDUpdateOperation >> printOn: aStream [

	aStream << self class name << '(' << (LDSparqlWriter textOf: self) << ')'
]

{ #category : 'running' }
LDUpdateOperation >> runIn: anUpdateRun [

	self subclassResponsibility
]

{ #category : 'writing' }
LDUpdateOperation >> writeOn: aSparqlWriter [

	self subclassResponsibility
]
