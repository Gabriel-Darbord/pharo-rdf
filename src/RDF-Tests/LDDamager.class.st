"
I damage texts and bytes by chance, from a seed: I cut them, take a part out, write a part twice, change characters, exchange two parts, or put many brackets.

	(LDDamager seed: 42) damage: '<a> <b> <c> .'
"
Class {
	#name : 'LDDamager',
	#superclass : 'Object',
	#instVars : [
		'random'
	],
	#category : 'RDF-Tests-Formats',
	#package : 'RDF-Tests',
	#tag : 'Formats'
}

{ #category : 'instance creation' }
LDDamager class >> seed: anInteger [

	^ self new setSeed: anInteger
]

{ #category : 'private' }
LDDamager >> change: aText [

	| changed characters |
	characters := '<>"''[](){}?$_:;,.@^#\/|*+-&=! é0aE'.
	changed := aText copy.
	(random nextInteger: 4) timesRepeat: [
			changed at: (random nextInteger: aText size) put: (aText isString
					 ifTrue: [ characters at: (random nextInteger: characters size) ]
					 ifFalse: [ (random nextInteger: 256) - 1 ]) ].
	^ changed
]

{ #category : 'private' }
LDDamager >> cut: aText [

	^ aText first: (random nextInteger: aText size) - 1
]

{ #category : 'damaging' }
LDDamager >> damage: aText [
	"One to three damages. The text can be a string or bytes."

	| damaged |
	damaged := aText.
	(random nextInteger: 3) timesRepeat: [
			damaged ifNotEmpty: [
					| kinds |
					kinds := #( #cut: #drop: #double: #change: #exchange: #repeat: ).
					damaged := self perform: (kinds at: (random nextInteger: kinds size)) with: damaged ] ].
	^ damaged
]

{ #category : 'private' }
LDDamager >> double: aText [

	^ self partOf: aText do: [ :before :part :after | before , part , part , after ]
]

{ #category : 'private' }
LDDamager >> drop: aText [

	^ self partOf: aText do: [ :before :part :after | before , after ]
]

{ #category : 'private' }
LDDamager >> exchange: aText [

	^ self partOf: aText do: [ :before :part :after | part , before , after ]
]

{ #category : 'private' }
LDDamager >> partOf: aText do: aBlock [
	"A short part, at any place."

	| start end |
	start := random nextInteger: aText size.
	end := start + (random nextInteger: 20) - 1 min: aText size.
	^ aBlock value: (aText first: start - 1) value: (aText copyFrom: start to: end) value: (aText allButFirst: end)
]

{ #category : 'private' }
LDDamager >> repeat: aText [
	"One character, many times."

	^ self partOf: aText do: [ :before :part :after |
		  before , (aText class new: (random nextInteger: 20000) withAll: (part ifEmpty: [ aText ] ifNotEmpty: [ part ]) first) , after ]
]

{ #category : 'initialization' }
LDDamager >> setSeed: anInteger [

	random := Random seed: anInteger
]
