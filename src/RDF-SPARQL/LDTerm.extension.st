Extension { #name : 'LDTerm' }

{ #category : '*RDF-SPARQL' }
LDTerm >> dividedBy: aTerm [

	^ nil
]

{ #category : '*RDF-SPARQL' }
LDTerm >> effectiveBoolean [
	"True or false, or nil for a term that is no condition in SPARQL."

	^ nil
]

{ #category : '*RDF-SPARQL' }
LDTerm >> isNumeric [

	^ false
]

{ #category : '*RDF-SPARQL' }
LDTerm >> isPath [

	^ false
]

{ #category : '*RDF-SPARQL' }
LDTerm >> isText [

	^ false
]

{ #category : '*RDF-SPARQL' }
LDTerm >> isValueLessThan: aTerm [
	"SPARQL cannot order IRIs and blank nodes with <, so this is an error."

	^ nil
]

{ #category : '*RDF-SPARQL' }
LDTerm >> isVariable [

	^ false
]

{ #category : '*RDF-SPARQL' }
LDTerm >> minus: aTerm [

	^ nil
]

{ #category : '*RDF-SPARQL' }
LDTerm >> negatedNumber [

	^ nil
]

{ #category : '*RDF-SPARQL' }
LDTerm >> plus: aTerm [
	"Nil, an error for SPARQL: only numbers can be added."

	^ nil
]

{ #category : '*RDF-SPARQL' }
LDTerm >> times: aTerm [

	^ nil
]
