# With a client

This project opens no connection. A client asks a server, and this project reads
what comes back. The example takes
[SPARQL](https://github.com/hernanmd/SPARQL) by Hernán Morales Durand, which asks
public servers such as DBpedia:

```st
Metacello new
	baseline: 'SPARQL';
	repository: 'github://hernanmd/SPARQL/repository';
	load
```

It answers the text that the server sent. Ask it for JSON, and read this text:

```st
| text answer |
text := DBPediaSearch new
	setJsonFormat;
	timeout: 10000;
	query: 'SELECT ?city { ?city a <http://dbpedia.org/ontology/City> } LIMIT 10';
	execute.
answer := LDResultFormat json read: text.
answer valuesOf: #city
```

`answer` is the same kind of object as the answer of a query in the image. This
example has the text of a server in it, so it runs without one:

```smalltalk
| text answer |
text := '{ "head": { "vars": [ "city" ] }, "results": { "bindings": [
	{ "city": { "type": "uri", "value": "http://dbpedia.org/resource/Oslo" } } ] } }'.
answer := LDResultFormat json read: text.
(answer valuesOf: #city) collect: [ :each | each localName ]. "#('Oslo')"
```

## A server inside a query

`SERVICE` in a query asks a server for a part of the answer. Give the options a
block that does it. The block takes the IRI of the server and the inner query, and
it answers the solutions:

```st
| options |
options := LDQueryOptions new serveWith: [ :server :query |
	LDResultFormat json read: (DBPediaSearch new
		setJsonFormat;
		query: query asSparql;
		execute) ].
(LDQuery fromString: '
	PREFIX : <http://example.org/>
	SELECT ?person ?people {
		?person :livesIn ?city
		SERVICE <https://dbpedia.org/sparql> { ?city <http://dbpedia.org/ontology/populationTotal> ?people }
	}') runOn: graph options: options
```

The block can look at `server`, and refuse those it does not know. The inner query
goes to the server as it is, without the values that the outer one has found. So
ask for little there.

In a test, the block can run the inner query on a graph of the image:

```smalltalk
| own far options |
own := LDGraph fromTurtle: 'PREFIX : <http://example.org/> :ana :livesIn :oslo .'.
far := LDGraph fromTurtle: 'PREFIX : <http://example.org/> :oslo :people 700000 .'.
options := LDQueryOptions new serveWith: [ :server :query | query runOn: far ].
((LDQuery fromString: 'PREFIX : <http://example.org/>
	SELECT ?n { :ana :livesIn ?city SERVICE :server { ?city :people ?n } }') runOn: own options: options) valuesOf: #n. "an Array(""700000""^^<http://www.w3.org/2001/XMLSchema#integer>)"
```

## Fetch a file

Pharo itself can fetch a file from the web. This reads Turtle from an address:

```st
LDGraph fromTurtle: (ZnClient new accept: 'text/turtle'; get: 'https://www.w3.org/ns/shacl.ttl')
```

`FROM` and `LOAD` do so with a block:

```st
LDQueryOptions new fetchGraphsWith: [ :iri | LDGraph fromTurtle: (ZnClient new get: iri value) ]
```

A query from someone else can then make your image open any address, also one in
your own network. Let the block check the address first.

## Other clients

A client that gives the text of the answer works in the same way. For XML, use
`LDResultFormat xml`. The answer of a `CONSTRUCT` or a `DESCRIBE` is a file of
facts: read it with `LDGraph new read: text as: (LDFormat forMediaType: aType)`.
