"
I am a regular expression as SPARQL and SHACL have them. The rules are those of XPath and XML Schema.

	(LDRegex pattern: '^(\d+)-(\w)' flags: 'i') matches: '12-B'.
	(LDRegex pattern: '(a)(b)' flags: '') replace: 'xaby' with: '$2$1'

The regular expressions that come with Pharo have other rules: they have no \p{Lu}, no \i and no subtraction of classes.

I am a list of steps. Each step is a block that takes an LDRegexMatch, and answers whether the match can go on. The time to match grows with the length of the text times the length of the pattern, and never faster, because no place is tried twice. Only a pattern with a reference to a group, as (a+)\1, cannot be matched that way. It has a limit of steps, and after it an LDError.

What is not known is a named block of characters, as \p{IsGreek}.
"
Class {
	#name : 'LDRegex',
	#superclass : 'Object',
	#instVars : [
		'steps',
		'splitCount',
		'groupCount',
		'hasReferences',
		'ignoresCase'
	],
	#category : 'RDF-SPARQL-Functions',
	#package : 'RDF-SPARQL',
	#tag : 'Functions'
}

{ #category : 'instance creation' }
LDRegex class >> pattern: aString [

	^ self pattern: aString flags: ''
]

{ #category : 'instance creation' }
LDRegex class >> pattern: aString flags: flags [
	"The flags are letters: i for any case, s when the point is also for the end of a line, m when ^ and $ are also for lines, x to leave out spaces of the pattern, q when the pattern is a plain text. Signal an LDError when the pattern is not right."

	^ (LDRegexReader on: aString flags: flags) read
]

{ #category : 'private' }
LDRegex >> escapedFrom: aStream [

	(aStream atEnd not and: [ '$\' includes: aStream peek ]) ifFalse: [
		LDError signal: 'In a replacement, only $ and \ can come after a backslash.' ].
	^ aStream next asString
]

{ #category : 'accessing' }
LDRegex >> groupCount [

	^ groupCount
]

{ #category : 'private' }
LDRegex >> groupFrom: aStream [
	"The digits after the dollar, as many as give the number of a group that I have."

	| number |
	(aStream atEnd not and: [ LDCharacters isAsciiDigit: aStream peek ]) ifFalse: [
		LDError signal: 'In a replacement, a number must come after $.' ].
	number := aStream next digitValue.
	[
	aStream atEnd not and: [ (LDCharacters isAsciiDigit: aStream peek) and: [ number * 10 + aStream peek digitValue <= groupCount ] ] ]
		whileTrue: [ number := number * 10 + aStream next digitValue ].
	^ number
]

{ #category : 'testing' }
LDRegex >> hasReferences [

	^ hasReferences
]

{ #category : 'testing' }
LDRegex >> ignoresCase [

	^ ignoresCase
]

{ #category : 'private' }
LDRegex >> matchOn: aString [

	^ LDRegexMatch new setText: aString regex: self
]

{ #category : 'matching' }
LDRegex >> matches: aString [
	"Whether a part of the text fits me. With ^ and $ it must be the whole text."

	^ (self matchOn: aString) matchAfter: 1
]

{ #category : 'private' }
LDRegex >> partsOf: aReplacement [
	"The strings and the numbers of the groups, in their order."

	| stream |
	stream := aReplacement readStream.
	^ Array streamContents: [ :parts |
			  [ stream atEnd ] whileFalse: [
					  | next |
					  next := stream next.
					  parts nextPut: (next = $$
							   ifTrue: [ self groupFrom: stream ]
							   ifFalse: [
									   next = $\
										   ifTrue: [ self escapedFrom: stream ]
										   ifFalse: [ next asString ] ]) ] ]
]

{ #category : 'replacing' }
LDRegex >> replace: aString with: aReplacement [
	"Replace each part that fits me. In the replacement, $1 is the text of the first group and $0 the whole part. A dollar or a backslash that stands for itself has a backslash before it."

	| parts next |
	(self matches: '') ifTrue: [ LDError signal: 'This regular expression fits an empty text, so it cannot be replaced.' ].
	parts := self partsOf: aReplacement.
	next := 1.
	^ String streamContents: [ :stream |
			  | match |
			  [
				  match := self matchOn: aString.
				  next <= aString size and: [ match matchAfter: next ] ] whileTrue: [
					  stream nextPutAll: (aString copyFrom: next to: match start - 1).
					  parts do: [ :each |
							  stream nextPutAll: (each isString
									   ifTrue: [ each ]
									   ifFalse: [ match textOfGroup: each ]) ].
					  next := match end ].
			  stream nextPutAll: (aString copyFrom: next to: aString size) ]
]

{ #category : 'initialization' }
LDRegex >> setSteps: anArray splitCount: anInteger groupCount: otherInteger hasReferences: aBoolean ignoresCase: otherBoolean [

	steps := anArray.
	splitCount := anInteger.
	groupCount := otherInteger.
	hasReferences := aBoolean.
	ignoresCase := otherBoolean
]

{ #category : 'accessing' }
LDRegex >> splitCount [

	^ splitCount
]

{ #category : 'accessing' }
LDRegex >> steps [

	^ steps
]
