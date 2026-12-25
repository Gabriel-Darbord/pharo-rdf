"
I am one step of a query that runs. I get a row, and I run the next step once for each way to go on.

A row is one array for the whole chain: I put values in it, run the next step, and take my values out again. So a row that must stay is copied by the step that keeps it.

My subclasses implement #run:.
"
Class {
	#name : 'LDStep',
	#superclass : 'Object',
	#instVars : [
		'next'
	],
	#category : 'RDF-SPARQL-Steps',
	#package : 'RDF-SPARQL',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
LDStep class >> link: steps to: aStep [
	"Tell each step which one comes after it. Answer the first."

	^ steps reversed inject: aStep into: [ :following :each |
			  each
				  next: following;
				  yourself ]
]

{ #category : 'running' }
LDStep >> next [

	^ next
]

{ #category : 'running' }
LDStep >> next: aStep [

	next := aStep
]

{ #category : 'running' }
LDStep >> run: aRow [
	"Give values to my variables, and run the next step once for each way to do so. Afterwards the row is as it was."

	self subclassResponsibility
]

{ #category : 'running' }
LDStep >> runNextWith: values at: places in: aRow [
	"Go on when the values fit the row: no place has another value already. A value or a place can be nil."

	| changed |
	places doWithIndex: [ :place :index |
		(values at: index) ifNotNil: [ :value | (aRow at: place) ifNotNil: [ :other | value = other ifFalse: [ ^ self ] ] ] ].
	changed := 0.
	places doWithIndex: [ :place :index |
			(values at: index) ifNotNil: [ :value |
					(aRow at: place) ifNil: [
							aRow at: place put: value.
							changed := changed bitAt: index put: 1 ] ] ].
	next run: aRow.
	changed = 0 ifTrue: [ ^ self ].
	places doWithIndex: [ :place :index | (changed bitAt: index) = 1 ifTrue: [ aRow at: place put: nil ] ]
]
