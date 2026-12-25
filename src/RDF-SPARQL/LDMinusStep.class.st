"
I stop a row when a solution of an LDTable fits it and has the value of one variable, at least, in common with it. This is the MINUS of SPARQL.
"
Class {
	#name : 'LDMinusStep',
	#superclass : 'LDStep',
	#instVars : [
		'frame',
		'table',
		'places',
		'isCertain',
		'indexedRows',
		'index'
	],
	#category : 'RDF-SPARQL-Steps',
	#package : 'RDF-SPARQL',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
LDMinusStep class >> frame: aFrame table: aTable isCertain: aBoolean [
	"The table has the variables of both sides only. They are certain when they have a value in each solution of both sides."

	^ self basicNew setFrame: aFrame table: aTable isCertain: aBoolean
]

{ #category : 'running' }
LDMinusStep >> does: aSolution remove: aRow [
	"A parameter is no variable any more, so it is not in common."

	| hasCommon |
	hasCommon := false.
	places doWithIndex: [ :place :index |
			(aSolution at: index) ifNotNil: [ :value |
					(aRow at: place) ifNotNil: [ :other |
							value = other ifFalse: [ ^ false ].
							(frame base at: place) ifNil: [ hasCommon := true ] ] ] ].
	^ hasCommon
]

{ #category : 'running' }
LDMinusStep >> removes: aRow [

	self updateIndex.
	isCertain ifTrue: [ ^ index includes: (places collect: [ :each | aRow at: each ]) ].
	^ index anySatisfy: [ :each | self does: each remove: aRow ]
]

{ #category : 'running' }
LDMinusStep >> run: aRow [

	(self removes: aRow) ifFalse: [ next run: aRow ]
]

{ #category : 'running' }
LDMinusStep >> setFrame: aFrame table: aTable isCertain: aBoolean [

	frame := aFrame.
	table := aTable.
	places := aTable places.
	isCertain := aBoolean
]

{ #category : 'running' }
LDMinusStep >> updateIndex [

	| rows |
	rows := table rows.
	rows == indexedRows ifTrue: [ ^ self ].
	index := rows asSet.
	indexedRows := rows
]
