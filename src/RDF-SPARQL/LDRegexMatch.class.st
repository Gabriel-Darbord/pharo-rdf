"
I match an LDRegex with one text, from one place on.

When there are two ways to go on, I take the first and remember the other in #waiting. When a way fails, I go back to the last one remembered. #tried has a bit for each choice at each place of the text, because a choice that failed once at a place fails there always.

My marks are the places where each group begins and ends. The first two are for the whole match.
"
Class {
	#name : 'LDRegexMatch',
	#superclass : 'Object',
	#instVars : [
		'text',
		'steps',
		'step',
		'position',
		'waiting',
		'marks',
		'tried',
		'ignoresCase',
		'stepsLeft',
		'isDone'
	],
	#category : 'RDF-SPARQL-Functions',
	#package : 'RDF-SPARQL',
	#tag : 'Functions'
}

{ #category : 'private' }
LDRegexMatch >> beginChoice: aNumber [

	| bit byte mask |
	bit := aNumber - 1 * (text size + 1) + position - 1.
	byte := (bit bitShift: -3) + 1.
	mask := 1 bitShift: (bit bitAnd: 7).
	((tried at: byte) bitAnd: mask) = 0 ifFalse: [ ^ false ].
	tried at: byte put: ((tried at: byte) bitOr: mask).
	^ true
]

{ #category : 'private' }
LDRegexMatch >> countStep [

	stepsLeft := stepsLeft - 1.
	stepsLeft < 0 ifTrue: [ LDError signal: 'This regular expression takes too long for this text.' ]
]

{ #category : 'accessing' }
LDRegexMatch >> end [
	"The place after the last character of the match."

	^ marks at: 2
]

{ #category : 'steps' }
LDRegexMatch >> finish [

	marks at: 2 put: position.
	isDone := true.
	^ true
]

{ #category : 'private' }
LDRegexMatch >> goBack [

	[ waiting isEmpty ] whileFalse: [
			| place next |
			place := waiting removeLast.
			next := waiting removeLast.
			next > 0 ifTrue: [
					step := next.
					position := place.
					^ true ].
			marks at: next negated put: place ].
	^ false
]

{ #category : 'steps' }
LDRegexMatch >> goTo: aStep [

	step := aStep.
	^ true
]

{ #category : 'steps' }
LDRegexMatch >> goTo: aStep or: otherStep choice: aNumber [
	"Try the first way, and later the other one. Without references, each choice is tried once at each place."

	tried ifNil: [ self countStep ] ifNotNil: [ (self beginChoice: aNumber) ifFalse: [ ^ false ] ].
	waiting
		addLast: otherStep;
		addLast: position.
	step := aStep.
	^ true
]

{ #category : 'private' }
LDRegexMatch >> is: aCharacter like: otherCharacter [

	aCharacter = otherCharacter ifTrue: [ ^ true ].
	^ ignoresCase and: [
		  aCharacter asLowercase = otherCharacter asLowercase or: [ aCharacter asUppercase = otherCharacter asUppercase ] ]
]

{ #category : 'steps' }
LDRegexMatch >> isAtBeginning [

	^ position = 1
]

{ #category : 'steps' }
LDRegexMatch >> isAtEnd [

	^ position > text size
]

{ #category : 'steps' }
LDRegexMatch >> isAtLineBeginning [
	"After a line feed at the very end, no line begins."

	^ position = 1 or: [ position <= text size and: [ (text at: position - 1) = Character lf ] ]
]

{ #category : 'steps' }
LDRegexMatch >> isAtLineEnd [

	^ position > text size or: [ (text at: position) = Character lf ]
]

{ #category : 'steps' }
LDRegexMatch >> mark: anIndex [
	"A group begins or ends here. The place before is put back when this way fails."

	waiting
		addLast: anIndex negated;
		addLast: (marks at: anIndex).
	marks at: anIndex put: position.
	^ true
]

{ #category : 'matching' }
LDRegexMatch >> matchAfter: anIndex [
	"Look for the first match that begins here or later."

	anIndex to: text size + 1 do: [ :start | (self matchFrom: start) ifTrue: [ ^ true ] ].
	^ false
]

{ #category : 'matching' }
LDRegexMatch >> matchFrom: anIndex [
	"Look for a match that begins exactly here."

	step := 1.
	position := anIndex.
	isDone := false.
	marks atAllPut: nil.
	marks at: 1 put: anIndex.
	waiting removeAll.
	[ isDone ] whileFalse: [
			| action |
			action := steps at: step.
			step := step + 1.
			((action value: self) or: [ self goBack ]) ifFalse: [ ^ false ] ].
	^ true
]

{ #category : 'accessing' }
LDRegexMatch >> maxBits [
	"64 megabytes."

	^ 1 << 29
]

{ #category : 'accessing' }
LDRegexMatch >> maxSteps [
	"For a pattern with a reference to a group only."

	^ 1000000
]

{ #category : 'initialization' }
LDRegexMatch >> prepareTried: aNumber [

	| bits |
	bits := aNumber * (text size + 1).
	bits > self maxBits ifTrue: [ LDError signal: 'This text is too long for this regular expression.' ].
	tried := ByteArray new: bits // 8 + 1
]

{ #category : 'initialization' }
LDRegexMatch >> setText: aString regex: anLDRegex [

	text := aString.
	steps := anLDRegex steps.
	ignoresCase := anLDRegex ignoresCase.
	marks := Array new: anLDRegex groupCount + 1 * 2.
	waiting := OrderedCollection new.
	anLDRegex hasReferences
		ifTrue: [ stepsLeft := self maxSteps ]
		ifFalse: [ self prepareTried: anLDRegex splitCount ]
]

{ #category : 'steps' }
LDRegexMatch >> skipGroup: aNumber [
	"The same text as in the group must come. A group that has none is an empty text."

	| group end |
	self countStep.
	group := self textOfGroup: aNumber.
	end := position + group size.
	end > (text size + 1) ifTrue: [ ^ false ].
	group doWithIndex: [ :each :index | (self is: each like: (text at: position + index - 1)) ifFalse: [ ^ false ] ].
	position := end.
	^ true
]

{ #category : 'steps' }
LDRegexMatch >> skipIf: aCharacter [

	(position <= text size and: [ (text at: position) = aCharacter ]) ifFalse: [ ^ false ].
	position := position + 1.
	^ true
]

{ #category : 'steps' }
LDRegexMatch >> skipIfTrue: aBlock [

	(position <= text size and: [ aBlock value: (text at: position) ]) ifFalse: [ ^ false ].
	position := position + 1.
	^ true
]

{ #category : 'accessing' }
LDRegexMatch >> start [

	^ marks at: 1
]

{ #category : 'accessing' }
LDRegexMatch >> textOfGroup: aNumber [
	"The group 0 is the whole match."

	| start end |
	start := marks at: aNumber * 2 + 1 ifAbsent: [ nil ].
	end := marks at: aNumber * 2 + 2 ifAbsent: [ nil ].
	^ (start isNil or: [ end isNil or: [ end < start ] ])
		  ifTrue: [ '' ]
		  ifFalse: [ text copyFrom: start to: end - 1 ]
]
