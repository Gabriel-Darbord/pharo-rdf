# Validation with SHACL

[SHACL](https://www.w3.org/TR/shacl/) describes how facts must look. A **shape**
says which nodes it is about, and which rules they must follow. Shapes are facts
too, so you write them in Turtle.

```smalltalk
| shapes graph report fault |
shapes := LDShapes fromTurtle: '
	PREFIX sh: <http://www.w3.org/ns/shacl#>
	PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
	PREFIX : <http://example.org/>
	:PersonShape sh:targetClass :Person ;
		sh:property :NameShape , [ sh:path :knows ; sh:class :Person ] .
	:NameShape sh:path :name ; sh:minCount 1 ; sh:datatype xsd:string .'.
graph := LDGraph fromTurtle: '
	PREFIX : <http://example.org/>
	:ana a :Person ; :name 12 .
	:ben a :Person ; :name "Ben" ; :knows :ana .'.
report := shapes validate: graph.
report conforms. "false"

fault := report faults first.
fault focusNode. "<http://example.org/ana>"
fault value. """12""^^<http://www.w3.org/2001/XMLSchema#integer>"
fault explanation. "'12 is not a right literal of the datatype xsd:string.'"
fault shape. "a LDPropertyShape (:NameShape)"
fault component localName. "'DatatypeConstraintComponent'"
fault facts. "an Array(<http://example.org/ana> <http://example.org/name> ""12""^^<http://www.w3.org/2001/XMLSchema#integer> .)"
```

`fault messages` answers the texts of the shape, as literals. Without such a text, it
is the `explanation`, which the code writes in English for each fault.

`fault facts` answers the facts of the graph that are wrong, and `fault shape` the
shape that says so. `fault details` answers the faults inside this one, for a rule
that asks a node to follow another shape.

`report asGraph` answers the report of the standard, as a graph.
`shapes validate: aNode in: aGraph with: aShapeIri` checks one node only.

`LDShapes fromFile:` and `fromGraph:` take the shapes from a file or a graph. When
one graph has both the facts and the shapes, use `aGraph validateWith: aGraph`.

## A check in SUnit

Keep the shapes in one method, and let the test say what is wrong:

```st
BookTest >> shapes [

	^ LDShapes fromTurtle: '
		PREFIX sh: <http://www.w3.org/ns/shacl#>
		PREFIX schema: <http://schema.org/>
		[] sh:targetClass schema:Book ;
			sh:property
				[ sh:path schema:name ; sh:minCount 1 ; sh:maxCount 1 ] ,
				[ sh:path schema:numberOfPages ; sh:minExclusive 0 ] .'
]

BookTest >> testFactsOfABook [

	| graph |
	graph := LDGraph new.
	self book writeFactsTo: graph.
	self assertEmpty: (self shapes validate: graph) faults
]
```

`assertEmpty:` prints the faults, so the failed test says which node breaks which
rule. [Your own objects as facts](objects.md) shows `writeFactsTo:`.

A shape without a node to check passes. When a mistake in the export could give no
fact at all, also test that the graph has the nodes you expect.

## Rules in SPARQL

A rule can be a query that finds the wrong nodes, with `sh:sparql`:

```smalltalk
| shapes graph |
shapes := LDShapes fromTurtle: '
	PREFIX sh: <http://www.w3.org/ns/shacl#>
	PREFIX : <http://example.org/>
	:TripShape sh:targetClass :Trip ;
		sh:sparql [
			sh:message "The trip ends on day {?end}, before it starts." ;
			sh:select """SELECT $this ?end {
				$this <http://example.org/start> ?start ; <http://example.org/end> ?end
				FILTER (?end < ?start) }""" ] .'.
graph := LDGraph fromTurtle: 'PREFIX : <http://example.org/> :trip a :Trip ; :start 9 ; :end 7 .'.
(shapes validate: graph) faults collect: [ :each | each messages first value ]. "#('The trip ends on day 7, before it starts.')"
```

New kinds of rules, with `sh:ConstraintComponent`, work too.

`validate:options:` takes the options of [a query](queries.md#many-runs-of-one-query).
Your own functions can then stand in the rules.

## What the code decides

- A report conforms only when it has no fault at all. Warnings and notes are faults
  too: look at `severity` when you want to let them pass.
- The message of a fault is the one of the rule, then the one of the shape. Without
  both, it is the `explanation`.
- A shape can lead back to itself. A node that is being checked already is then
  taken as correct. When such a circle goes through `sh:property` only, it has no
  end, and it is an `LDError`.
- A broken shape is an `LDError`, also when no node uses it. A shape that nothing
  uses, and that has no target, is not read.
- Only the literal `true` counts as true for `sh:closed`, `sh:deactivated` and the
  like.
- Of a dataset, the default graph is checked.
- `owl:imports` is not followed. Read all the files into one graph first.
- `sh:entailment` is an `LDError`, as there is no reasoning here.
- A query in a shape must follow the limits of the standard: no `MINUS`, no
  `VALUES`, no `SERVICE`, and no `AS` with one of the names that SHACL gives. Its
  errors name the shape, and the line and the column in the query.
- The faults inside a fault are in `details`, but not in `asGraph`.
