# Speed

These are times for one graph of 100,000 facts, on a laptop with an Apple M
processor, in Pharo 14. Each one is the best of three runs. Another computer gives
other numbers, so take them as a rough size, and measure again on yours:

```smalltalk
Metacello new
	baseline: 'RDF';
	repository: 'github://Gabriel-Darbord/pharo-rdf:main/src';
	load: 'Benchmarks'.
(Smalltalk at: #LDBenchmark) run
```

The graph is made with a seed, so it is always the same. It has 10,000 people with a
name, an age, a city, a team and people they know. Half of them have an address for
mail.

## Files

| Format | Read | Write |
| --- | --- | --- |
| Turtle | 254 ms | 158 ms |
| TriG | 255 ms | 163 ms |
| N-Triples | 357 ms | 211 ms |
| N-Quads | 374 ms | 213 ms |
| RDF/XML | 1166 ms | 266 ms |

The text is in memory for these. The time to read has the time to put the facts in
the index in it.

## Queries

| Question | Query | Time | Rows |
| --- | --- | --- | --- |
| All facts about one person | `SELECT ?p ?o { <person/77> ?p ?o }` | under 1 ms | 10 |
| The names in one city | `SELECT ?name { ?x a :Person ; :name ?name ; :city <city/7> }` | under 1 ms | 53 |
| The ten oldest people | `SELECT ?x ?age { ?x :age ?age } ORDER BY DESC(?age) ?x LIMIT 10` | 76 ms | 10 |
| The number of people for each city | `SELECT ?city (COUNT(*) AS ?n) { ?x :city ?city } GROUP BY ?city` | 3 ms | 200 |
| Mail, when there is one | `SELECT ?name ?mail { ?x :team <team/7> ; :name ?name OPTIONAL { ?x :mail ?mail } }` | under 1 ms | 8 |
| Pairs that know each other | `SELECT ?x ?y { ?x :knows ?y . ?y :knows ?x }` | 16 ms | 35 |
| All that one person can reach | `SELECT (COUNT(?y) AS ?n) { <person/77> :knows+ ?y }` | 15 ms | 1 |
| People without mail over 80 | `SELECT ?x { ?x :age ?age FILTER (?age > 80) FILTER NOT EXISTS { ?x :mail ?mail } }` | 9 ms | 532 |
| Names that contain a text | `SELECT ?x { ?x :name ?name FILTER CONTAINS(?name, "777") }` | 12 ms | 19 |
| The mean age of each team | `SELECT ?team (AVG(?age) AS ?mean) { ?x :team ?team ; :age ?age } GROUP BY ?team ORDER BY DESC(?mean)` | 43 ms | 1000 |

## Why it is quick

- A graph has three indexes: by subject, by predicate and by object. Any known part
  of a fact leads straight to the facts.
- The index also knows how many facts a pattern has. The query starts with the
  pattern that has the fewest, and goes on with one that uses what is known by then.
- A filter runs as soon as its variables have values.
- The rows go one by one from pattern to pattern. Only `ORDER BY`, `DISTINCT` and
  groups keep them.

## What is slow

- A path with `*` or `+` between two variables starts at every node.
- Two patterns that share no variable give all pairs.
- A filter that compares two variables of such patterns looks at all pairs too. Let
  the patterns share a variable where you can.
