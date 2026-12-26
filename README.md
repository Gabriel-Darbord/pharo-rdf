# RDF, SPARQL and SHACL for Pharo

[![Pharo 13–15](https://img.shields.io/badge/Pharo-13%20%7C%2014%20%7C%2015-informational)](https://pharo.org)
[![CI](https://github.com/Gabriel-Darbord/pharo-rdf/actions/workflows/ci.yml/badge.svg)](https://github.com/Gabriel-Darbord/pharo-rdf/actions/workflows/ci.yml)

Work with linked data inside a Pharo image. Read files of facts, ask questions
with SPARQL, change the facts, and check them against rules written in SHACL.

It is written in Pharo only. It needs no server and no other library.

## Example

```smalltalk
| graph people shapes |
graph := LDGraph fromTurtle: '
	PREFIX : <http://example.org/>
	:ana a :Person ; :name "Ana" ; :age 31 ; :knows :ben , :cleo .
	:ben a :Person ; :name "Ben" ; :age 17 ; :knows :cleo .
	:cleo a :Person ; :name "Cleo" .'.

people := graph query: '
	PREFIX : <http://example.org/>
	SELECT ?name (COUNT(?friend) AS ?friends) {
		?person :name ?name
		OPTIONAL { ?person :knows ?friend }
	} GROUP BY ?name ORDER BY ?name'.
people collect: [ :each | (each at: #name) value -> (each at: #friends) value ]. "{'Ana'->2. 'Ben'->1. 'Cleo'->0}"

shapes := LDShapes fromTurtle: '
	PREFIX sh: <http://www.w3.org/ns/shacl#>
	PREFIX : <http://example.org/>
	:PersonShape sh:targetClass :Person ;
		sh:property [ sh:path :age ; sh:minCount 1 ; sh:minInclusive 18 ] .'.
(shapes validate: graph) faults. "an Array(LDFault(:ben: 17 is not greater than or equal to 18.) LDFault(:cleo: There are 0 values for :age, and there must be at least 1.))"
```

Inspect a graph, an answer or a report to look around in it:

![The inspector on a report of faults, with one fault open](docs/images/report.png)

## Load

```smalltalk
Metacello new
	baseline: 'RDF';
	repository: 'github://Gabriel-Darbord/pharo-rdf:main/src';
	load
```

This loads everything but the tests. There are smaller groups:

| Group | What it loads |
| --- | --- |
| `Core` | the facts, and the readers and writers of files |
| `SPARQL` | `Core`, with queries and updates |
| `SHACL` | `SPARQL`, with the validation |
| `default` | `SHACL`, with the views in the inspector |
| `Tests` | `default`, with the tests |

In a baseline:

```st
spec baseline: 'RDF' with: [ spec repository: 'github://Gabriel-Darbord/pharo-rdf:main/src' ]
```

## What it does

- **Facts.** Graphs and datasets in memory, with an index that finds facts by
  any of their parts. It tells whether two graphs are the same when their blank
  nodes have other names.
- **Files.** It reads and writes Turtle, TriG, N-Triples, N-Quads and RDF/XML.
  An error gives the line and the column.
- **Queries.** All of SPARQL 1.1 Query. You write a query as text, or build it
  with Pharo messages. Answers can be written as JSON, XML, CSV and TSV.
- **Updates.** All of SPARQL 1.1 Update. An update that fails changes nothing.
- **Validation.** SHACL Core and SHACL-SPARQL. Each fault leads to its facts and
  to its shape.
- **Inspector.** Views on graphs, nodes, answers and reports.

The [test suites of the W3C](docs/tests.md) for RDF 1.1, SPARQL 1.0, SPARQL 1.1
and SHACL run in CI.

## What it does not cover

- It opens no connection. `SERVICE` and `LOAD` are refused, unless your program
  gives a block that does the work.
- It keeps the facts in memory only. It has no storage on disk, and it is no
  server.
- It draws no conclusions from an ontology in RDFS or OWL.
- It does not know RDF 1.2: no facts about facts, and no direction of a text.

[What is left out](docs/limits.md) has the whole list, with the reasons.

## Other projects

Clients, which send a query to a server and give back its answer:

- [SPARQL](https://github.com/hernanmd/SPARQL) by Hernán Morales Durand is good
  for public servers such as DBpedia. [This page](docs/clients.md) shows how to
  use it together with this project.
- [gtoolkit-sparql](https://github.com/feenkcom/gtoolkit-sparql) is good for a
  server of Apache Jena, from Glamorous Toolkit.
- [linkeddata](https://github.com/feenkcom/linkeddata) has a client, a reader of
  Turtle and classes for facts. It is good inside Glamorous Toolkit.

Other work on linked data in Smalltalk:

- [patternbuffer](https://github.com/capsulecorplab/patternbuffer) shows views on
  linked data. It queries a Turtle file with RDFLib, a library of Python, or it
  asks a server. It is good when you want ready views and have Python.
- [SmalltalkNTriples](https://github.com/codeZeilen/SmalltalkNTriples) reads
  N-Triples in Squeak.
- [StoneRDF](https://github.com/danja/StoneRDF) and
  [PharoRDF](https://github.com/casco/PharoRDF) are early starts.

Graphs and rules without the standards of linked data:

- [scopeo-store](https://github.com/scopeo-project/scopeo-store) is a small graph
  database, good for traces of programs.
- [pharo-datalog](https://github.com/Gabriel-Darbord/pharo-datalog) finds new
  facts with rules. It is good when the facts are about objects of the image.

## Documentation

- [First steps](docs/first-steps.md): read a file and ask it something
- [Facts, graphs and datasets](docs/facts.md)
- [Your own objects as facts](docs/objects.md)
- [Files](docs/files.md): formats, large files and errors
- [Queries](docs/queries.md): as text or built in Pharo, and what the code decides
- [Updates](docs/updates.md)
- [Validation with SHACL](docs/validation.md), also in SUnit
- [The inspector](docs/inspector.md)
- [With a client](docs/clients.md): ask a server
- [Speed](docs/speed.md)
- [What is left out](docs/limits.md)
- [Tests](docs/tests.md): the suites, and the comparison with other libraries
- [Changelog](CHANGELOG.md)

## Licence

MIT. The files in [`tests/w3c`](tests/README.md) come from the W3C and keep their
own licences.
