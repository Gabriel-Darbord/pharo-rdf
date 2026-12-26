Extension { #name : 'LDPrefixes' }

{ #category : '*RDF-Inspector' }
LDPrefixes >> withCommon [
	"A copy that has also the usual prefixes, where another one has not taken their names."

	| all |
	all := self class new
		       addCommon;
		       at: 'sh' put: LDShacl prefix;
		       yourself.
	^ all
		  addAll: self;
		  yourself
]
