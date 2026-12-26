# Files

| Format | End of the name | Read a text | Write a text |
| --- | --- | --- | --- |
| Turtle | `.ttl` | `LDGraph fromTurtle:` | `aGraph asTurtle` |
| N-Triples | `.nt` | `LDGraph fromNTriples:` | `aGraph asNTriples` |
| RDF/XML | `.rdf`, `.owl`, `.xml` | `LDGraph fromRdfXml:` | `aGraph asRdfXml` |
| TriG | `.trig` | `LDDataset fromTriG:` | `aDataset asTriG` |
| N-Quads | `.nq` | `LDDataset fromNQuads:` | `aDataset asNQuads` |

TriG and N-Quads are for datasets. The other three have one graph only.

`fromFile:` and `writeToFile:` find the format by the end of the name. `LDFormat`
has the formats as objects, for when the name does not say it:

```smalltalk
| graph |
graph := LDGraph new.
graph read: '<http://example.org/a> <http://example.org/b> "c" .' as: LDFormat nTriples.
graph size. "1"
(LDFormat forMediaType: 'text/turtle') name. "'Turtle'"
LDFormat rdfXml mediaType. "'application/rdf+xml'"
```

`read:as:` adds to what the graph has. It takes a text or a stream, so a graph can
have the facts of many files. Blank nodes of two files are never the same, also
when they have one label.

A dataset can read every format. A graph refuses a file with named graphs, as it
would lose their names.

## Large files

A file is read as a stream, and it is never in memory as a whole. The facts are.
When you do not need them all, take a reader and look at each fact as it comes:

```smalltalk
| count |
count := 0.
(LDTurtleReader on: '<http://example.org/a> <http://example.org/age> 1 , 2 , 3 .' readStream)
	quadsDo: [ :subject :predicate :object :graph | object value > 1 ifTrue: [ count := count + 1 ] ].
count. "2"
```

## Errors

A damaged file gives an `LDSyntaxError`, with the line and the column:

```smalltalk
[ LDGraph fromTurtle: '<http://example.org/a>
	<http://example.org/age> , .' ] on: LDSyntaxError do: [ :error | error line -> error column ]. "2->27"
```

The facts before the error are in the graph when you use `read:as:`. The messages
`fromTurtle:` and the like then answer no graph.

Brackets and lists can be nested to a depth that no true file reaches. Deeper than
that, the reader signals an error, so that a damaged file cannot fill the memory.
In RDF/XML, entities have such limits too, and external ones are never fetched.

## What is written

What is written reads back as the same graph. The tests check this for many random
graphs in every format.

- Facts are written in a sorted order, so that two versions of a file are easy to
  compare.
- Prefixes come from the file that was read, or from
  `aGraph prefixes at: 'foaf' put: 'http://xmlns.com/foaf/0.1/'`.
- RDF/XML cannot write every graph. Its predicates must be names of XML, and it
  has no way to write a few characters, such as the one with the number 0. The
  writer signals an `LDError` for such a graph.

When a graph cannot be written, `writeToFile:` leaves the file that was there as it
was.

## Addresses inside a file

A file can have short addresses, such as `<#me>`. They are read against the `@base`
of the file. Without one, `fromFile:` takes the address of the file itself.
`LDFormat>>read:into:base:` takes another one.
