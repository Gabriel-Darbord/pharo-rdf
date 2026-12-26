"
I am a dictionary from terms to anything, for the indexes of a graph. My table has each key next to its value, so a small map is one array and no association. I also count the facts below me, which tells a query which part of a graph is small.

	| map |
	map := LDTermMap new.
	map at: LDRdf type put: 1.
	map at: LDRdf type ifAbsent: [ 0 ]
"
Class {
	#name : 'LDTermMap',
	#superclass : 'Object',
	#instVars : [
		'tally',
		'table',
		'factCount'
	],
	#category : 'RDF-Core-Graphs',
	#package : 'RDF-Core',
	#tag : 'Graphs'
}

{ #category : 'accessing' }
LDTermMap >> addFact [

	factCount := factCount + 1
]

{ #category : 'accessing' }
LDTermMap >> at: aTerm ifAbsent: aBlock [

	^ (table at: (self indexOf: aTerm) + 1) ifNil: [ aBlock value ]
]

{ #category : 'accessing' }
LDTermMap >> at: aTerm ifAbsentPut: aBlock [

	^ self at: aTerm ifAbsent: [ self at: aTerm put: aBlock value ]
]

{ #category : 'accessing' }
LDTermMap >> at: aTerm put: anObject [

	| index |
	index := self indexOf: aTerm.
	(table at: index) ifNil: [
			table at: index put: aTerm.
			tally := tally + 1 ].
	table at: index + 1 put: anObject.
	"The table stays at most three quarters full."
	tally * 8 > (table size * 3) ifTrue: [ self grow ].
	^ anObject
]

{ #category : 'private' }
LDTermMap >> clear: anIndex [

	table
		at: anIndex put: nil;
		at: anIndex + 1 put: nil
]

{ #category : 'accessing' }
LDTermMap >> factCount [

	^ factCount
]

{ #category : 'private' }
LDTermMap >> grow [

	| old |
	old := table.
	table := Array new: old size * 2.
	1 to: old size by: 2 do: [ :each | (old at: each) ifNotNil: [ :key | self store: key value: (old at: each + 1) ] ]
]

{ #category : 'private' }
LDTermMap >> indexOf: aTerm [
	"The index of the key in the table, or of the free place where it goes. Keys are at odd indexes."

	| mask index key |
	mask := table size - 1.
	index := ((aTerm hash bitShift: 1) bitAnd: mask) + 1.
	[
		key := table at: index.
		key isNil or: [ key == aTerm or: [ key = aTerm ] ] ] whileFalse: [ index := (index + 1 bitAnd: mask) + 1 ].
	^ index
]

{ #category : 'initialization' }
LDTermMap >> initialize [

	super initialize.
	tally := 0.
	factCount := 0.
	table := Array new: 4
]

{ #category : 'enumerating' }
LDTermMap >> keysAndValuesDo: aBlock [

	1 to: table size by: 2 do: [ :each | (table at: each) ifNotNil: [ :key | aBlock value: key value: (table at: each + 1) ] ]
]

{ #category : 'enumerating' }
LDTermMap >> keysDo: aBlock [

	1 to: table size by: 2 do: [ :each | (table at: each) ifNotNil: [ :key | aBlock value: key ] ]
]

{ #category : 'accessing' }
LDTermMap >> removeFact [

	factCount := factCount - 1
]

{ #category : 'removing' }
LDTermMap >> removeKey: aTerm [
	"Take the key away, then put back the keys after it, which may have been pushed further by it."

	| index mask key moved |
	index := self indexOf: aTerm.
	(table at: index) ifNil: [ ^ self ].
	tally := tally - 1.
	self clear: index.
	mask := table size - 1.
	[
		index := (index + 1 bitAnd: mask) + 1.
		key := table at: index.
		key isNil ] whileFalse: [
			moved := table at: index + 1.
			self clear: index.
			self store: key value: moved ]
]

{ #category : 'accessing' }
LDTermMap >> size [

	^ tally
]

{ #category : 'private' }
LDTermMap >> store: aTerm value: anObject [

	| index |
	index := self indexOf: aTerm.
	table
		at: index put: aTerm;
		at: index + 1 put: anObject
]
