"
I am sh:in: each value is one of my terms.
"
Class {
	#name : 'LDInConstraint',
	#superclass : 'LDValueConstraint',
	#category : 'RDF-SHACL-Constraints',
	#package : 'RDF-SHACL',
	#tag : 'Constraints'
}

{ #category : 'accessing' }
LDInConstraint class >> parameter [

	^ #in
]

{ #category : 'checking' }
LDInConstraint >> accepts: aTerm in: anLDValidation [

	^ parameter includes: aTerm
]

{ #category : 'explaining' }
LDInConstraint >> explanation [

	^ 'is not one of ' , (self namesOf: (parameter asArray sort: [ :a :b | a <= b ]))
]

{ #category : 'initialization' }
LDInConstraint >> setValue: aTerm from: aShapesReader [

	parameter := (aShapesReader graph list: aTerm) asSet
]
