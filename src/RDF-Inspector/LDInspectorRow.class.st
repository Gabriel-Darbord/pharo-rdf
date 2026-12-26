"
I am a row of a table in the inspector. My texts stand in the columns, and the inspector opens my target when the row is selected.

	LDInspectorRow texts: #( 'name' 'Ana' ) target: (LDGraph new node: 'http://example.org/ana' asIri)
"
Class {
	#name : 'LDInspectorRow',
	#superclass : 'Object',
	#instVars : [
		'texts',
		'target'
	],
	#category : 'RDF-Inspector-Rows',
	#package : 'RDF-Inspector',
	#tag : 'Rows'
}

{ #category : 'tables' }
LDInspectorRow class >> tableOn: aBuilder titles: titles rows: rows [
	"A Spec table for these rows."

	| table |
	table := aBuilder newTable.
	titles doWithIndex: [ :title :index |
			table addColumn: ((SpStringTableColumn title: title evaluated: [ :row | row texts at: index ])
					 beSortable;
					 yourself) ].
	^ table
		  beResizable;
		  items: rows asOrderedCollection;
		  yourself
]

{ #category : 'instance creation' }
LDInspectorRow class >> texts: aBlockOrCollection target: anObject [
	"A block makes the texts only when the row is on the screen. A long table opens faster with it."

	^ self new setTexts: aBlockOrCollection target: anObject
]

{ #category : 'converting' }
LDInspectorRow >> asInspectorModel [
	"The inspector sends this when I am selected."

	^ target asInspectorModel
]

{ #category : 'printing' }
LDInspectorRow >> printOn: aStream [

	super printOn: aStream.
	aStream << '(' << (texts joinUsing: ' ') << ')'
]

{ #category : 'initialization' }
LDInspectorRow >> setTexts: aBlockOrCollection target: anObject [

	texts := aBlockOrCollection.
	target := anObject
]

{ #category : 'accessing' }
LDInspectorRow >> target [

	^ target
]

{ #category : 'accessing' }
LDInspectorRow >> texts [

	^ texts := texts value
]
