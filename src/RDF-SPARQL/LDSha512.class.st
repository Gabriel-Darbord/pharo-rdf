"
I am the hash functions SHA-512 and SHA-384 of the standard FIPS 180-4. SPARQL has both, and Pharo has only the shorter ones.

	(LDSha512 hash512: 'abc' utf8Encoded) hex

The constants of the standard are the first bits of roots of the first prime numbers, so I compute them.
"
Class {
	#name : 'LDSha512',
	#superclass : 'Object',
	#instVars : [
		'state'
	],
	#classInstVars : [
		'constants'
	],
	#category : 'RDF-SPARQL-Functions',
	#package : 'RDF-SPARQL',
	#tag : 'Functions'
}

{ #category : 'constants' }
LDSha512 class >> constants [
	"The first 64 bits after the point of the cube roots."

	^ constants ifNil: [ constants := self primes collect: [ :each | (each << 192 nthRootTruncated: 3) bitAnd: self mask ] ]
]

{ #category : 'hashing' }
LDSha512 class >> hash384: aByteArray [

	^ ((self new setState: (self squareRootsOf: (self primes copyFrom: 9 to: 16))) hash: aByteArray) first: 48
]

{ #category : 'hashing' }
LDSha512 class >> hash512: aByteArray [

	^ (self new setState: (self squareRootsOf: (self primes first: 8))) hash: aByteArray
]

{ #category : 'constants' }
LDSha512 class >> mask [

	^ 16rFFFFFFFFFFFFFFFF
]

{ #category : 'constants' }
LDSha512 class >> primes [
	"The first 80."

	^ (Integer primesUpTo: 410) first: 80
]

{ #category : 'constants' }
LDSha512 class >> squareRootsOf: anArray [
	"The first 64 bits after the point."

	^ anArray collect: [ :each | (each << 128) sqrtFloor bitAnd: self mask ]
]

{ #category : 'private' }
LDSha512 >> addBlockOf: aByteArray at: anIndex [
	"The names are those of the standard."

	| words constants a b c d e f g h |
	words := self wordsOf: aByteArray at: anIndex.
	constants := self class constants.
	a := state at: 1.
	b := state at: 2.
	c := state at: 3.
	d := state at: 4.
	e := state at: 5.
	f := state at: 6.
	g := state at: 7.
	h := state at: 8.
	1 to: 80 do: [ :index |
			| one two |
			one := (((self rotate: e by: 14) bitXor: (self rotate: e by: 18)) bitXor: (self rotate: e by: 41))
			       + ((e bitAnd: f) bitXor: ((e bitXor: self class mask) bitAnd: g)) + h + (constants at: index) + (words at: index).
			two := (((self rotate: a by: 28) bitXor: (self rotate: a by: 34)) bitXor: (self rotate: a by: 39))
			       + (((a bitAnd: b) bitXor: (a bitAnd: c)) bitXor: (b bitAnd: c)).
			h := g.
			g := f.
			f := e.
			e := d + one bitAnd: self class mask.
			d := c.
			c := b.
			b := a.
			a := one + two bitAnd: self class mask ].
	state := state
		         with: {
				         a.
				         b.
				         c.
				         d.
				         e.
				         f.
				         g.
				         h }
		         collect: [ :old :new | old + new bitAnd: self class mask ]
]

{ #category : 'hashing' }
LDSha512 >> hash: aByteArray [

	| bytes |
	bytes := self padded: aByteArray.
	1 to: bytes size by: 128 do: [ :start | self addBlockOf: bytes at: start ].
	^ ByteArray streamContents: [ :stream |
		  state do: [ :word | 8 to: 1 by: -1 do: [ :index | stream nextPut: (word byteAt: index) ] ] ]
]

{ #category : 'private' }
LDSha512 >> numberIn: aByteArray at: anIndex [
	"Eight bytes, the greatest first."

	| number |
	number := 0.
	anIndex to: anIndex + 7 do: [ :index | number := (number bitShift: 8) + (aByteArray at: index) ].
	^ number
]

{ #category : 'private' }
LDSha512 >> padded: aByteArray [
	"A bit, then zeros, then the number of bits in 16 bytes."

	| size result bits |
	size := aByteArray size + 17 + 127 // 128 * 128.
	result := ByteArray new: size.
	result
		replaceFrom: 1
		to: aByteArray size
		with: aByteArray
		startingAt: 1.
	result at: aByteArray size + 1 put: 16r80.
	bits := aByteArray size * 8.
	1 to: 8 do: [ :index | result at: size + 1 - index put: (bits byteAt: index) ].
	^ result
]

{ #category : 'private' }
LDSha512 >> rotate: anInteger by: aCount [

	^ (anInteger bitShift: aCount negated) bitOr: ((anInteger bitShift: 64 - aCount) bitAnd: self class mask)
]

{ #category : 'initialization' }
LDSha512 >> setState: anArray [

	state := anArray copy
]

{ #category : 'private' }
LDSha512 >> wordsOf: aByteArray at: anIndex [
	"The 16 numbers of the block, and 64 made from them."

	| words |
	words := Array new: 80.
	1 to: 16 do: [ :index | words at: index put: (self numberIn: aByteArray at: index - 1 * 8 + anIndex) ].
	17 to: 80 do: [ :index |
			| early late |
			early := words at: index - 15.
			late := words at: index - 2.
			early := ((self rotate: early by: 1) bitXor: (self rotate: early by: 8)) bitXor: (early bitShift: -7).
			late := ((self rotate: late by: 19) bitXor: (self rotate: late by: 61)) bitXor: (late bitShift: -6).
			words at: index put: ((words at: index - 16) + early + (words at: index - 7) + late bitAnd: self class mask) ].
	^ words
]
