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
				package: 'RDF-SPARQL' with: [ spec requires: #( 'RDF-Formats' ) ];
				package: 'RDF-SHACL' with: [ spec requires: #( 'RDF-SPARQL' ) ];
				package: 'RDF-Inspector' with: [ spec requires: #( 'RDF-SHACL' ) ];
				package: 'RDF-Tests' with: [ spec requires: #( 'RDF-SHACL' 'RDF-Inspector' ) ];
				package: 'RDF-Conformance-Tests' with: [ spec requires: #( 'RDF-SHACL' ) ];
				package: 'RDF-Benchmarks' with: [ spec requires: #( 'RDF-SPARQL' ) ].
			spec
				group: 'Core' with: #( 'RDF-Core' 'RDF-Formats' );
				group: 'SPARQL' with: #( 'Core' 'RDF-SPARQL' );
				group: 'SHACL' with: #( 'SPARQL' 'RDF-SHACL' );
				group: 'Inspector' with: #( 'SHACL' 'RDF-Inspector' );
				group: 'default' with: #( 'Inspector' );
				group: 'Tests' with: #( 'default' 'RDF-Tests' 'RDF-Conformance-Tests' );
				group: 'Benchmarks' with: #( 'default' 'RDF-Benchmarks' ) ]
]
