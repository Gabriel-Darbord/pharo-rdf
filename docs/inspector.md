# The inspector

Inspect any of these objects, and look at its tabs. A click on a line opens what it
is about, to the right.

| Object | Tabs |
| --- | --- |
| a graph | **Facts**: a table of all facts. **Nodes**: each node, with the number of its facts. |
| a dataset | **Facts**: all facts, with their graph. **Graphs**: each graph, with its size. |
| a node | **Facts from it**, and **Facts to it** |
| an answer of `SELECT` | a table with one column for each variable |
| a query, an update | **SPARQL**: its text, also when it was built in Pharo |
| a report | **Faults**: the node, the path, the value, the message, the severity and the shape |
| a fault | **Fault**, **Facts**: the facts that are wrong, and **Why**: the faults inside it |
| shapes | **Shapes** |

![The inspector on a report, with one fault open](images/report.png)

To walk through a graph, open **Nodes**, take a node, and take one of its facts:
the node at the other end opens with its own facts.

The tables make short names with the prefixes of the graph. Set your own with
`aGraph prefixes at: 'foaf' put: 'http://xmlns.com/foaf/0.1/'`.

The tables show a line when you scroll to it, so a large graph opens fast too.

The views are in the package `RDF-Inspector`. The group `SHACL` loads the rest
without them.
