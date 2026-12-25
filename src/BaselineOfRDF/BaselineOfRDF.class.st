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
				package: 'RDF-Tests' with: [ spec requires: #( 'RDF-Core' ) ].
			spec
				group: 'default' with: #( 'RDF-Core' );
				group: 'Tests' with: #( 'default' 'RDF-Tests' ) ]
]
