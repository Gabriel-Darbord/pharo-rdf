# Test suites of others

The files in `w3c` are not ours, and nobody changes them by hand. `scripts/update-w3c-tests.sh` copies them from the two repositories below, at the commits it names. The script takes the mail addresses of the authors out of the comments, and changes nothing else.

| Folder | From | Licence |
| --- | --- | --- |
| `w3c/rdf-tests` | [w3c/rdf-tests](https://github.com/w3c/rdf-tests) at commit `d50a2682`: the tests of RDF 1.1, SPARQL 1.0 and SPARQL 1.1 | [W3C Test Suite License and W3C 3-clause BSD License](w3c/rdf-tests/LICENSE.md) |
| `w3c/data-shapes` | [w3c/data-shapes](https://github.com/w3c/data-shapes) at commit `81ce3541`: the tests of SHACL | [W3C Software and Document License](w3c/data-shapes/LICENSE.md) |

[docs/tests.md](../docs/tests.md) says how the tests use them, and what is not copied.
