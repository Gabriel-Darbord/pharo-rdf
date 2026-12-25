"
I load RDF, SPARQL and SHACL for Pharo.

	Metacello new
		baseline: 'RDF';
		repository: 'github://Gabriel-Darbord/pharo-rdf:main/src';
		load

The group Core has the facts and the files, SPARQL adds queries and updates, SHACL adds validation. The group default has all of these and the views in the inspector. The group Tests adds the tests.
"
Class {
	#name : 'BaselineOfRDF',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfRDF',
	#package : 'BaselineOfRDF'
}

{ #category : 'baselines' }
BaselineOfRDF >> baseline: spec [

	<baseline>
	spec for: #common do: [
			spec
				package: 'RDF-Core';
				package: 'RDF-Formats' with: [ spec requires: #( 'RDF-Core' ) ];
				package: 'RDF-Tests' with: [ spec requires: #( 'RDF-Formats' ) ];
				package: 'RDF-Conformance-Tests' with: [ spec requires: #( 'RDF-Formats' ) ].
			spec
				group: 'Core' with: #( 'RDF-Core' 'RDF-Formats' );
				group: 'default' with: #( 'Core' );
				group: 'Tests' with: #( 'default' 'RDF-Tests' 'RDF-Conformance-Tests' ) ]
]
