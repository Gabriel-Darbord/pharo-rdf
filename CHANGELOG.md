# Changelog

## Unreleased

- Facts in memory: IRIs, literals with types and languages, blank nodes, graphs and
  datasets, with an index that finds facts by any of their parts.
- Compare two graphs whose blank nodes have other names.
- Read and write Turtle, TriG, N-Triples, N-Quads and RDF/XML. Files are read as a
  stream, and errors give the line and the column.
- Run SPARQL 1.1 queries, from a text or built with Pharo messages.
- Read answers as JSON, XML and TSV, and write them as JSON, XML, CSV and TSV.
- Run SPARQL 1.1 updates. An update that fails changes nothing.
- Check graphs with SHACL Core and SHACL-SPARQL. Each fault leads to its facts and
  to its shape.
- Views in the inspector for graphs, datasets, nodes, answers, queries, shapes,
  reports and faults.
