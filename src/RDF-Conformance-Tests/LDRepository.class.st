"
I find the files of the repository that are not code, such as the tests of the W3C in tests/w3c.

I look in the repositories this package was loaded from. When the files are elsewhere, say where the repository is:

	LDRepository directory: 'path/to/pharo-rdf' asFileReference

I signal an error when I find nothing: a test without its files must not pass.
"
Class {
	#name : 'LDRepository',
	#superclass : 'Object',
	#classInstVars : [
		'directory'
	],
	#category : 'RDF-Conformance-Tests-Support',
	#package : 'RDF-Conformance-Tests',
	#tag : 'Support'
}

{ #category : 'accessing' }
LDRepository class >> directory [

	^ directory ifNil: [ directory := self findDirectory ]
]

{ #category : 'accessing' }
LDRepository class >> directory: aFileReference [

	directory := aFileReference
]

{ #category : 'accessing' }
LDRepository class >> fileAt: aPath [
	"The path is that from the directory of the repository, with slashes."

	| file |
	file := self directory resolve: (RelativePath from: aPath).
	file exists ifFalse: [ ^ self error: 'There is no file ' , file fullName ].
	^ file
]

{ #category : 'private' }
LDRepository class >> findDirectory [

	self sourceDirectories do: [ :each |
			{
				each.
				each parent } do: [ :root | (root / 'tests' / 'w3c') exists ifTrue: [ ^ root ] ] ].
	^ self error: 'No repository of this package has the files of the tests. Give it to LDRepository class>>directory:.'
]

{ #category : 'private' }
LDRepository class >> sourceDirectories [
	"The directories this package may have been loaded from: those of its Monticello repositories, then those of Iceberg."

	| repositories |
	repositories := self package mcWorkingCopy repositoryGroup repositories select: [ :each | each isKindOf: MCDirectoryRepository ].
	^ (repositories collect: [ :each | each directory asFileReference ]) , (IceRepository registry
		   select: [ :each | each location isNotNil and: [ each includesPackageNamed: self package name ] ]
		   thenCollect: [ :each | each location asFileReference ])
]
