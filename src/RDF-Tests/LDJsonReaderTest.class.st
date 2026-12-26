"
I test that JSON is read by the letter of its standard.
"
Class {
	#name : 'LDJsonReaderTest',
	#superclass : 'TestCase',
	#category : 'RDF-Tests-Formats',
	#package : 'RDF-Tests',
	#tag : 'Formats'
}

{ #category : 'tests' }
LDJsonReaderTest >> assertRefused: aText [

	self should: [ self read: aText ] raise: LDSyntaxError
]

{ #category : 'tests' }
LDJsonReaderTest >> read: aStringOrBytes [

	^ (LDJsonReader on: aStringOrBytes) read
]

{ #category : 'tests' }
LDJsonReaderTest >> testDepth [

	| brackets |
	brackets := String new: 9000 withAll: $[.
	self assert: (self read: brackets , (String new: 9000 withAll: $])) size equals: 1.
	self assertRefused: (String new: 100000 withAll: $[)
]

{ #category : 'tests' }
LDJsonReaderTest >> testNameTwice [

	| error |
	error := [ self read: '{"a": 1,' , String lf , ' "a": 2}' ]
		         on: LDSyntaxError
		         do: [ :each | each ].
	self assert: error line equals: 2.
	self assert: error column equals: 2.
	self assert: error problem equals: 'The name "a" is there twice.'
]

{ #category : 'tests' }
LDJsonReaderTest >> testNumbers [

	#( '0' '-0' '12' '-1.50' '1e3' '2.5E-07' '10E+2' ) do: [ :each | self assert: (self read: each) lexical equals: each ].
	#( '-' '01' '+1' '.5' '1.' '1e' '1e+' '1.e3' '0x1' '- 1' ) do: [ :each | self assertRefused: each ]
]

{ #category : 'tests' }
LDJsonReaderTest >> testStrings [

	self
		assert: (self read: '"\"\\\/\b\f\n\r\t\u00e9\u00E9"')
		equals: '"\/' , (#( 8 12 10 13 9 233 233 ) collect: [ :each | Character value: each ] as: String).
	self assert: (self read: '"\uD83D\ude00"') equals: '😀'.
	self assert: (self read: '"é😀"' utf8Encoded) equals: 'é😀'.
	{
		'"a'.
		'"\x"'.
		'"\'.
		'"\u12"'.
		'"\uD83D"'.
		'"\uD83D\u0041"'.
		'"\uDE00"'.
		('"a' , String tab , 'b"') } do: [ :each | self assertRefused: each ]
]

{ #category : 'tests' }
LDJsonReaderTest >> testValues [

	| object |
	object := self read: ' {"a": [ ], "b" :{ }, "":[true,false , null, "x"]} ' , String crlf.
	self assert: object size equals: 3.
	self assert: (object at: 'a') equals: #(  ).
	self assertEmpty: (object at: 'b').
	self assert: (object at: '') equals: #( true false nil 'x' )
]

{ #category : 'tests' }
LDJsonReaderTest >> testWhatIsNoJson [
	"The reader of Pharo takes the last ones."

	#( '' ' ' '[1,]' '{"a":1,}' '[1 2]' '[,1]' '{"a" 1}' '{a:1}' '[1}' '{"a":1' '[' 'True' 'nil' '[1] 2' '{} {}' 'true]' '[] // x'
	   '''a''' '#a' '{#a:1}' 'Object{}' 'OrderedCollection[1]' '[[1],@2]' ) do: [ :each | self assertRefused: each ]
]
