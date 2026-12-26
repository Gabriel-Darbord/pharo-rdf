# Tests

Load the group `Tests`, and run the packages `RDF-Tests` and
`RDF-Conformance-Tests`. CI runs both on every version of Pharo that the README
names.

The tests of `RDF-Conformance-Tests` read files of this repository. They find them
by the place that Iceberg or Metacello loaded the project from.

## The suites of the W3C

The files are in [`tests/w3c`](../tests/README.md), at a pinned commit.

| Suite | Tests | Class |
| --- | --- | --- |
| Turtle | 313 | `LDTurtleW3cTest` |
| TriG | 357 | `LDTriGW3cTest` |
| N-Triples | 70 | `LDNTriplesW3cTest` |
| N-Quads | 87 | `LDNQuadsW3cTest` |
| RDF/XML | 166 | `LDRdfXmlW3cTest` |
| RDF/XML, turned off in the manifest | 7 | `LDRdfXmlDisabledW3cTest` |
| SPARQL 1.0 | 485 | `LDSparql10W3cTest` |
| SPARQL 1.1 queries | 353 | `LDSparql11QueryW3cTest` |
| SPARQL 1.1 updates | 157 | `LDSparql11UpdateW3cTest` |
| SPARQL 1.1 formats of results | 11 | `LDSparql11ResultsW3cTest` |
| SPARQL 1.1 `SERVICE` | 10 | `LDSparql11FederatedW3cTest` |
| SHACL Core | 98 | `LDShaclCoreW3cTest` |
| SHACL-SPARQL | 23 | `LDShaclSparqlW3cTest` |

For SHACL, the whole report is compared, not only whether the graph conforms.

The tests for `SERVICE` need no server: a block answers from the files of the test.

### Tests that are not run

One test is skipped, and its class says why in `skippedTests`:

- `dawg-optional-filter-005-simplified`, of SPARQL 1.0. The manifest leaves it out
  of its own list. It wants the older of two readings of the standard, and
  `dawg-optional-filter-005-not-simplified` wants the one of SPARQL 1.1.

`LDW3cListTest` checks that each entry of a manifest has its test, that each suite
has its full number, and that a skipped test still fails.

The tests on protocols, on the description of services and on entailment are not
copied. They are about things that this project [leaves out](limits.md).

### Make the tests again

```sh
scripts/update-w3c-tests.sh
```

copies the files, at the commits that are named in the script. Then

```smalltalk
LDTestGenerator generateAll
```

writes one method for each entry of the manifests, and removes those whose entry is
gone.

## Random graphs and damaged files

`LDRoundTripTest` makes 10,000 random graphs. It writes each of them in every
format, reads it again, and compares the two graphs. It also damages files of each
format: it removes, repeats, moves and changes parts of them. Each damaged file
must be read, or give an `LDSyntaxError`, within a limit of time. `LDQueryTest`,
`LDUpdateTest` and `LDShaclTest` do the same with queries, updates and shapes.

All have a seed, so a failure can be repeated.

## Another judge

[`scripts/random-queries.py`](../scripts/random-queries.py) makes 3,000 random
queries over random graphs, and asks [Oxigraph](https://github.com/oxigraph/oxigraph)
and [RDFLib](https://github.com/RDFLib/rdflib) for the answers. `LDComparisonTest`
then compares them with those of this project. Python is needed for this test only.

```sh
pip install pyoxigraph==0.5.14 rdflib==7.6.0
python3 scripts/random-queries.py cases.json --count 3000 --seed 1
```

Start Pharo with the environment variable `RDF_COMPARISON_FILE` set to the full
name of `cases.json`, and run `LDComparisonTest`. Without the variable the test is
skipped. CI runs it on one version of Pharo.

An answer must be the same as that of one of the two libraries. Where it is like
neither, `LDComparisonTest>>explained` names the case and the reason. A case that
is on this list without need also fails the test.

### Where the answers differ, and why

The numbers are the paragraphs of the
[standard](https://www.w3.org/TR/sparql11-query/).

| What | What the standard says | What the others do |
| --- | --- | --- |
| `COUNT` of an expression that has errors | It leaves out the rows with an error (18.5.1.2). | Oxigraph gives no value. RDFLib counts the rows. |
| `<=` between two IRIs | No operator takes them, so it is an error (17.3). | They compare the texts of the IRIs. |
| `=` between literals that no operator can compare, as in `1 IN (false)` | An error, when the two are not the same term (17.4.1.7). | The answer is false. |
| `MAX` when a row has no value | No value comes before any value, so `MAX` does not take it (15.1, 18.5.1.6). | Oxigraph gives no value. RDFLib gives the text of an IRI in place of the IRI. |
| The order of `"a"@en` and `"b"` | It is open (15.1). | They take the other one first. |
| `(:q\|:q)` as a path | It is a union, so each way counts (18.4). | One way counts. |
| `"a"@en` as a condition | A text that is not empty is true (17.2.2). | It is an error. |
| A path of length zero to a literal | It fits (18.4). | There is no answer. |
| `AVG` of a text | It is an error, so there is no value (18.5.1.4). | RDFLib gives 0. |

The last three come up with other seeds than the first.

Before the comparison, the script changes some queries for one library, where its
known faults would hide the rest. It says so where it does.

## Planted faults

A check is worth something only when it finds faults. `LDPlantedFaultTest` puts
faults into the code, runs the checks, and wants them to fail:

- the filter of an `OPTIONAL` is in the wrong place,
- two blank nodes are taken for one, in the comparison and in a file,
- a path counts one way twice.

The code is as before after each test.

## The examples

`LDExamplesTest` runs the examples of the README and of these pages. In a block
marked `smalltalk`, a comment at the end of a line is what the line must print.
Blocks marked `st` are not run.
