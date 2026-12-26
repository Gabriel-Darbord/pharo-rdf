"
I am sh:pattern with sh:flags: the text of each value fits a regular expression, an LDRegex.
"
Class {
	#name : 'LDPatternConstraint',
	#superclass : 'LDTextConstraint',
	#instVars : [
		'regex'
	],
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDPatternConstraint class >> parameter [

	^ #pattern
]

{ #category : 'checking' }
LDPatternConstraint >> acceptsText: aString [

	^ regex matches: aString
]

{ #category : 'explaining' }
LDPatternConstraint >> explanation [

	^ 'does not fit the pattern ' , parameter
]

{ #category : 'initialization' }
LDPatternConstraint >> setValue: aTerm from: aShapesReader [

	| flags |
	parameter := aShapesReader textFrom: aTerm for: #pattern.
	flags := (aShapesReader valueOf: #flags at: shape node)
		         ifNil: [ '' ]
		         ifNotNil: [ :found | aShapesReader textFrom: found for: #flags ].
	regex := [ LDRegex pattern: parameter flags: flags ]
		         on: LDError
		         do: [ :error |
				         LDError signal: 'In sh:pattern of {1}: {2}' format: {
						         shape node asNTriples.
						         error messageText } ]
]
