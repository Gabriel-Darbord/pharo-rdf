"
I am a set of facts, in memory.

	| foaf ana graph |
	foaf := LDNamespace on: 'http://xmlns.com/foaf/0.1/'.
	ana := 'http://example.org/ana' asIri.
	graph := LDGraph new.
	graph add: { ana. foaf / 'name'. 'Ana' }.
	graph add: { ana. foaf / 'age'. 31 }.
	(graph node: ana) at: foaf / 'name'.
	graph triplesWithSubject: nil predicate: foaf / 'age' object: nil

A fact that I have already is not added again. I have three indexes, so that I find facts quickly by any part of them:

- bySubject: subject, then predicate, then objects.
- byPredicate: predicate, then object, then subjects.
- byObject: object, then subject, then predicates.

My order is not defined. Do not add or remove facts while you go through me.

I keep the prefixes of the file that I was read from, to write them again.
"
Class {
	#name : 'LDGraph',
	#superclass : 'Object',
	#instVars : [
		'size',
		'bySubject',
		'byPredicate',
		'byObject',
		'prefixes'
	],
	#category : 'RDF-Core-Graphs',
	#package : 'RDF-Core',
	#tag : 'Graphs'
}

{ #category : 'adding' }
LDGraph >> add: aTriple [
	"Add a fact: an LDTriple, or an array of three objects. An object that is no term becomes one, as 31 becomes a literal."

	| triple |
	triple := aTriple asRdfTriple.
	self addSubject: triple subject predicate: triple predicate object: triple object.
	^ aTriple
]

{ #category : 'adding' }
LDGraph >> addAll: triples [
	"Add the facts of a collection, or of another graph."

	triples do: [ :each | self add: each ].
	^ triples
]

{ #category : 'adding' }
LDGraph >> addList: aCollection [
	"Add an RDF list with these elements. Answer its first node."

	| node |
	node := LDRdf nil.
	aCollection reverseDo: [ :each |
			| cell |
			cell := LDBlankNode new.
			self add: {
					cell.
					LDRdf first.
					each }.
			self add: {
					cell.
					LDRdf rest.
					node }.
			node := cell ].
	^ node
]

{ #category : 'adding' }
LDGraph >> addSubject: aSubject predicate: aPredicate object: anObject [
	"Add the fact made of these terms. Answer whether it is new. The terms are not checked: #add: does that."

	| predicates objects larger |
	predicates := bySubject at: aSubject ifAbsentPut: [ LDTermMap new ].
	objects := predicates at: aPredicate ifAbsent: [ nil ].
	objects ifNil: [ predicates at: aPredicate put: anObject ] ifNotNil: [
			(objects leafIncludes: anObject) ifTrue: [ ^ false ].
			larger := objects leafAdding: anObject.
			larger == objects ifFalse: [ predicates at: aPredicate put: larger ] ].
	predicates addFact.
	self
		put: aSubject
		at: aPredicate
		at: anObject
		in: byPredicate.
	self
		put: aPredicate
		at: anObject
		at: aSubject
		in: byObject.
	size := size + 1.
	^ true
]

{ #category : 'adding' }
LDGraph >> addSubject: aSubject predicate: aPredicate object: anObject graph: aNameOrNil [
	"I have no named graphs. A reader sends this, so that it can fill a graph or a dataset."

	aNameOrNil ifNotNil: [ LDError signal: 'These facts are in named graphs. Read them into an LDDataset.' ].
	^ self addSubject: aSubject predicate: aPredicate object: anObject
]

{ #category : 'converting' }
LDGraph >> asDataset [
	"A dataset with me as its default graph."

	^ LDDataset new setDefaultGraph: self
]

{ #category : 'private' }
LDGraph >> countIn: anIndex at: firstKey [

	^ (anIndex at: firstKey ifAbsent: [ ^ 0 ]) factCount
]

{ #category : 'private' }
LDGraph >> countIn: anIndex at: firstKey at: secondKey [

	^ ((anIndex at: firstKey ifAbsent: [ ^ 0 ]) at: secondKey ifAbsent: [ ^ 0 ]) leafSize
]

{ #category : 'counting' }
LDGraph >> countSubject: aSubject predicate: aPredicate object: anObject [
	"How many facts have these terms. This takes no time, whatever my size is."

	aSubject ifNotNil: [
			aPredicate ifNotNil: [
					anObject ifNil: [ ^ self countIn: bySubject at: aSubject at: aPredicate ].
					^ (self includesSubject: aSubject predicate: aPredicate object: anObject)
						  ifTrue: [ 1 ]
						  ifFalse: [ 0 ] ].
			^ anObject ifNil: [ self countIn: bySubject at: aSubject ] ifNotNil: [ self countIn: byObject at: anObject at: aSubject ] ].
	aPredicate ifNotNil: [
		^ anObject
			  ifNil: [ self countIn: byPredicate at: aPredicate ]
			  ifNotNil: [ self countIn: byPredicate at: aPredicate at: anObject ] ].
	^ anObject ifNil: [ size ] ifNotNil: [ self countIn: byObject at: anObject ]
]

{ #category : 'enumerating' }
LDGraph >> do: aBlock [

	self
		matchSubject: nil
		predicate: nil
		object: nil
		do: [ :subject :predicate :object | aBlock value: (LDTriple new setSubject: subject predicate: predicate object: object) ]
]

{ #category : 'private' }
LDGraph >> in: anIndex at: firstKey at: secondKey do: aBlock [

	((anIndex at: firstKey ifAbsent: [ ^ self ]) at: secondKey ifAbsent: [ ^ self ]) leafDo: aBlock
]

{ #category : 'private' }
LDGraph >> in: anIndex at: firstKey do: aBlock [

	(anIndex at: firstKey ifAbsent: [ ^ self ]) keysAndValuesDo: [ :second :leaf |
		leaf leafDo: [ :third | aBlock value: second value: third ] ]
]

{ #category : 'testing' }
LDGraph >> includes: aTriple [

	| triple |
	triple := aTriple asRdfTriple.
	^ self includesSubject: triple subject predicate: triple predicate object: triple object
]

{ #category : 'testing' }
LDGraph >> includesNode: aTerm [
	"Whether the term is the subject or the object of a fact."

	^ (bySubject at: aTerm ifAbsent: [ byObject at: aTerm ifAbsent: [ nil ] ]) isNotNil
]

{ #category : 'testing' }
LDGraph >> includesSubject: aSubject predicate: aPredicate object: anObject [

	^ ((bySubject at: aSubject ifAbsent: [ ^ false ]) at: aPredicate ifAbsent: [ ^ false ]) leafIncludes: anObject
]

{ #category : 'initialization' }
LDGraph >> initialize [

	super initialize.
	self removeAll
]

{ #category : 'testing' }
LDGraph >> isEmpty [

	^ size = 0
]

{ #category : 'comparing' }
LDGraph >> isIsomorphicTo: aGraph [
	"Whether both have the same facts, when their blank nodes can have other names."

	^ size = aGraph size and: [ (LDIsomorphism from: self to: aGraph) mapping isNotNil ]
]

{ #category : 'testing' }
LDGraph >> isNotEmpty [

	^ size > 0
]

{ #category : 'accessing' }
LDGraph >> list: aTerm [
	"The elements of the RDF list that begins at the term. Signal an error when it is not a well-formed list."

	| elements visited node |
	elements := OrderedCollection new.
	visited := Set new.
	node := aTerm.
	[ node = LDRdf nil ] whileFalse: [
			| firsts rests |
			firsts := self objectsOf: node predicate: LDRdf first.
			rests := self objectsOf: node predicate: LDRdf rest.
			(firsts size = 1 and: [ rests size = 1 and: [ (visited includes: node) not ] ]) ifFalse: [
				LDError signal: 'This is not a well-formed list: ' , aTerm printString ].
			visited add: node.
			elements add: firsts first.
			node := rests first ].
	^ elements
]

{ #category : 'enumerating' }
LDGraph >> matchSubject: aSubject predicate: aPredicate object: anObject do: aBlock [
	"Give the three terms of each fact that has these terms to the block. Nil stands for any term."

	aSubject ifNotNil: [
			aPredicate ifNotNil: [
					^ self
						  subject: aSubject
						  predicate: aPredicate
						  object: anObject
						  do: aBlock ].
			^ anObject
				  ifNil: [ self in: bySubject at: aSubject do: [ :predicate :object | aBlock value: aSubject value: predicate value: object ] ]
				  ifNotNil: [
						  self
							  in: byObject
							  at: anObject
							  at: aSubject
							  do: [ :predicate | aBlock value: aSubject value: predicate value: anObject ] ] ].
	aPredicate ifNotNil: [
			^ anObject
				  ifNil: [
				  self in: byPredicate at: aPredicate do: [ :object :subject | aBlock value: subject value: aPredicate value: object ] ]
				  ifNotNil: [
						  self
							  in: byPredicate
							  at: aPredicate
							  at: anObject
							  do: [ :subject | aBlock value: subject value: aPredicate value: anObject ] ] ].
	anObject ifNotNil: [
		^ self in: byObject at: anObject do: [ :subject :predicate | aBlock value: subject value: predicate value: anObject ] ].
	bySubject keysAndValuesDo: [ :subject :predicates |
			predicates keysAndValuesDo: [ :predicate :objects |
				objects leafDo: [ :object | aBlock value: subject value: predicate value: object ] ] ]
]

{ #category : 'accessing' }
LDGraph >> node: aTerm [
	"Answer the term as seen in me: the facts about it can be read and written there."

	^ LDNode on: aTerm asRdfTerm in: self
]

{ #category : 'enumerating' }
LDGraph >> nodesDo: aBlock [
	"Each term that is a subject or an object, once."

	bySubject keysDo: aBlock.
	byObject keysDo: [ :each | (bySubject at: each ifAbsent: [ nil ]) ifNil: [ aBlock value: each ] ]
]

{ #category : 'counting' }
LDGraph >> objectCount [

	^ byObject size
]

{ #category : 'counting' }
LDGraph >> objectCountOf: aPredicate [
	"How many different objects the facts with this predicate have."

	^ (byPredicate at: aPredicate ifAbsent: [ ^ 0 ]) size
]

{ #category : 'enumerating' }
LDGraph >> objectsOf: aSubject predicate: aPredicate [

	| found |
	found := OrderedCollection new.
	self
		in: bySubject
		at: aSubject
		at: aPredicate
		do: [ :object | found add: object ].
	^ found
]

{ #category : 'copying' }
LDGraph >> postCopy [

	| old |
	super postCopy.
	old := bySubject.
	self removeAll.
	prefixes := prefixes copy.
	old keysAndValuesDo: [ :subject :predicates |
			predicates keysAndValuesDo: [ :predicate :objects |
				objects leafDo: [ :object | self addSubject: subject predicate: predicate object: object ] ] ]
]

{ #category : 'counting' }
LDGraph >> predicateCount [

	^ byPredicate size
]

{ #category : 'enumerating' }
LDGraph >> predicatesDo: aBlock [
	"Each term that is a predicate, once."

	byPredicate keysDo: aBlock
]

{ #category : 'enumerating' }
LDGraph >> predicatesOf: aSubject do: aBlock [
	"Each predicate of the facts about the subject, once."

	(bySubject at: aSubject ifAbsent: [ ^ self ]) keysDo: aBlock
]

{ #category : 'accessing' }
LDGraph >> prefixes [

	^ prefixes ifNil: [ prefixes := LDPrefixes new ]
]

{ #category : 'printing' }
LDGraph >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPutAll: ' (';
		print: size;
		nextPutAll: (size = 1
				 ifTrue: [ ' fact)' ]
				 ifFalse: [ ' facts)' ])
]

{ #category : 'private' }
LDGraph >> put: aTerm at: firstKey at: secondKey in: anIndex [
	"Add a term that is not there yet."

	| map leaf larger |
	map := anIndex at: firstKey ifAbsentPut: [ LDTermMap new ].
	leaf := map at: secondKey ifAbsent: [ nil ].
	larger := leaf ifNil: [ aTerm ] ifNotNil: [ leaf leafAdding: aTerm ].
	larger == leaf ifFalse: [ map at: secondKey put: larger ].
	map addFact
]

{ #category : 'enumerating' }
LDGraph >> quadsDo: aBlock [
	"Give the subject, the predicate, the object and nil for the default graph."

	self
		matchSubject: nil
		predicate: nil
		object: nil
		do: [ :subject :predicate :object |
				aBlock
					value: subject
					value: predicate
					value: object
					value: nil ]
]

{ #category : 'removing' }
LDGraph >> remove: aTriple [
	"Remove the fact, if I have it."

	| triple |
	triple := aTriple asRdfTriple.
	self removeSubject: triple subject predicate: triple predicate object: triple object.
	^ aTriple
]

{ #category : 'removing' }
LDGraph >> removeAll [

	size := 0.
	bySubject := LDTermMap new.
	byPredicate := LDTermMap new.
	byObject := LDTermMap new
]

{ #category : 'removing' }
LDGraph >> removeSubject: aSubject predicate: aPredicate object: anObject [
	"Answer whether the fact was there."

	(self includesSubject: aSubject predicate: aPredicate object: anObject) ifFalse: [ ^ false ].
	self
		take: anObject
		at: aSubject
		at: aPredicate
		from: bySubject.
	self
		take: aSubject
		at: aPredicate
		at: anObject
		from: byPredicate.
	self
		take: aPredicate
		at: anObject
		at: aSubject
		from: byObject.
	size := size - 1.
	^ true
]

{ #category : 'initialization' }
LDGraph >> setPrefixes: anLDPrefixes [

	prefixes := anLDPrefixes
]

{ #category : 'accessing' }
LDGraph >> size [

	^ size
]

{ #category : 'private' }
LDGraph >> subject: aSubject predicate: aPredicate object: anObject do: aBlock [

	^ anObject
		  ifNil: [
				  self
					  in: bySubject
					  at: aSubject
					  at: aPredicate
					  do: [ :object | aBlock value: aSubject value: aPredicate value: object ] ]
		  ifNotNil: [
				  (self includesSubject: aSubject predicate: aPredicate object: anObject) ifTrue: [
					  aBlock value: aSubject value: aPredicate value: anObject ] ]
]

{ #category : 'counting' }
LDGraph >> subjectCount [
	"How many terms are the subject of a fact."

	^ bySubject size
]

{ #category : 'enumerating' }
LDGraph >> subjectsDo: aBlock [
	"Each term that is a subject, once."

	bySubject keysDo: aBlock
]

{ #category : 'enumerating' }
LDGraph >> subjectsOf: aPredicate object: anObject [

	| found |
	found := OrderedCollection new.
	self
		in: byPredicate
		at: aPredicate
		at: anObject
		do: [ :subject | found add: subject ].
	^ found
]

{ #category : 'private' }
LDGraph >> take: aTerm at: firstKey at: secondKey from: anIndex [

	| map leaf |
	map := anIndex at: firstKey ifAbsent: [ ^ self ].
	leaf := (map at: secondKey ifAbsent: [ ^ self ]) leafRemoving: aTerm.
	leaf ifNil: [ map removeKey: secondKey ] ifNotNil: [ map at: secondKey put: leaf ].
	map removeFact.
	map factCount = 0 ifTrue: [ anIndex removeKey: firstKey ]
]

{ #category : 'enumerating' }
LDGraph >> triples [

	^ self triplesWithSubject: nil predicate: nil object: nil
]

{ #category : 'enumerating' }
LDGraph >> triplesWithSubject: aSubject predicate: aPredicate object: anObject [
	"The facts with these terms. Nil stands for any term."

	| found |
	found := OrderedCollection new.
	self
		matchSubject: aSubject
		predicate: aPredicate
		object: anObject
		do: [ :subject :predicate :object | found add: (LDTriple new setSubject: subject predicate: predicate object: object) ].
	^ found
]
