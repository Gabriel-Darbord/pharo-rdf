"
I am COPY: the target loses its own facts.

	LDCopy from: nil to: 'http://example.org/backup' asIri
"
Class {
	#name : 'LDCopy',
	#superclass : 'LDTransfer',
	#category : 'RDF-SPARQL-Updates',
	#package : 'RDF-SPARQL',
	#tag : 'Updates'
}

{ #category : 'running' }
LDCopy >> transfer: aGraph in: anUpdateRun [

	anUpdateRun
		makeGraph: target;
		clearGraph: target.
	super transfer: aGraph in: anUpdateRun
]

{ #category : 'writing' }
LDCopy >> word [

	^ 'COPY'
]
