"
I run the examples of the README and of the pages in docs. An example is a block of code marked smalltalk. A line that ends with a comment, after its full stop, says what the expression prints:

	3 + 4. ""7""

A quote in the result is written twice, as the comment is one of Pharo. A block without such a line is not run, but it must compile.

	LDExamplesTest suite run
"
Class {
	#name : 'LDExamplesTest',
	#superclass : 'TestCase',
	#category : 'RDF-Conformance-Tests-Support',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Support'
}

{ #category : 'private' }
LDExamplesTest >> examplesIn: aString [
	"The lines of each block marked as smalltalk."

	| blocks lines |
	blocks := OrderedCollection new.
	lines := nil.
	aString lines do: [ :line |
			line = '```smalltalk'
				ifTrue: [ blocks add: (lines := OrderedCollection new) ]
				ifFalse: [
						line = '```' ifTrue: [ lines := nil ].
						lines ifNotNil: [ lines add: line ] ] ].
	^ blocks
]

{ #category : 'private' }
LDExamplesTest >> resultIn: aLine [
	"What is between the quotes at the end of the line, or nil."

	| start |
	(aLine endsWith: '"') ifFalse: [ ^ nil ].
	start := aLine indexOfSubCollection: '. "'.
	^ start = 0 ifFalse: [ (aLine copyFrom: start + 3 to: aLine size - 1) copyReplaceAll: '""' with: '"' ]
]

{ #category : 'running' }
LDExamplesTest >> runExample: lines from: aSource [
	"Each result is that of all the lines before it, as a reader would run them. Answers how many results were checked."

	| count code |
	count := 0.
	code := ''.
	lines do: [ :line |
			code := code , line , String cr.
			(self resultIn: line) ifNotNil: [ :result |
					count := count + 1.
					self assert: aSource -> line -> (self class compiler evaluate: code) printString equals: aSource -> line -> result ] ].
	self class compiler compile: 'example' , String cr , code.
	^ count
]

{ #category : 'running' }
LDExamplesTest >> runExamplesInFile: aFileReference [

	^ (self examplesIn: aFileReference contents)
		  inject: 0
		  into: [ :count :lines | count + (self runExample: lines from: aFileReference basename) ]
]

{ #category : 'tests' }
LDExamplesTest >> testPages [

	| pages |
	pages := (LDRepository fileAt: 'docs') files select: [ :each | each extension = 'md' ].
	self assert: (pages inject: 0 into: [ :count :each | count + (self runExamplesInFile: each) ]) > 30
]

{ #category : 'tests' }
LDExamplesTest >> testReadme [

	self assert: (self runExamplesInFile: (LDRepository fileAt: 'README.md')) > 0
]
