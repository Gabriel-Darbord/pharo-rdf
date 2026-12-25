#!/bin/sh
# Copy the test suites of the W3C into tests/w3c, at the commits named here.
#
#   scripts/update-w3c-tests.sh [folder with the two unpacked repositories]
#
# Without an argument, the two archives are downloaded from GitHub.
# After a change of commit, make the Pharo tests again: see docs/tests.md.
set -eu

rdf_commit=d50a26826f57e04c356d5c30f47fc03125d2a370
shapes_commit=81ce3541fe862689146945a6b65abb50f60f2b00

root=$(cd "$(dirname "$0")/.." && pwd)
target=$root/tests/w3c

if [ $# -gt 0 ]; then
  from=$(cd "$1" && pwd)
else
  from=$(mktemp -d)
  trap 'rm -rf "$from"' EXIT
  curl -sSfL "https://github.com/w3c/rdf-tests/archive/$rdf_commit.tar.gz" | tar -xz -C "$from"
  curl -sSfL "https://github.com/w3c/data-shapes/archive/$shapes_commit.tar.gz" | tar -xz -C "$from"
fi

# Not copied, as no test reads them: reports of other programs, web pages, archives, notes.
copy() {
  mkdir -p "$2"
  rsync -a --delete --prune-empty-dirs \
    --exclude 'reports/' --exclude '*.html' --exclude '*.haml' --exclude '*.jsonld' \
    --exclude '*.gz' --exclude '*.zip' --exclude '*.rb' --exclude '*.earl' \
    --exclude 'README' --exclude 'README.md' --exclude '.gitattributes' --exclude '.htaccess' "$1/" "$2/"
}

rdf=$from/rdf-tests-$rdf_commit
for each in rdf-n-triples rdf-n-quads rdf-turtle rdf-trig rdf-xml; do
  copy "$rdf/rdf/rdf11/$each" "$target/rdf-tests/rdf/rdf11/$each"
done
copy "$rdf/sparql/sparql10" "$target/rdf-tests/sparql/sparql10"
copy "$rdf/sparql/sparql11" "$target/rdf-tests/sparql/sparql11"
# Protocols and entailment are not in this project.
for each in entailment graph-store-protocol http-rdf-update protocol service-description; do
  rm -rf "$target/rdf-tests/sparql/sparql11/$each"
done
cp "$rdf/LICENSE.md" "$target/rdf-tests/LICENSE.md"

shapes=$from/data-shapes-$shapes_commit
copy "$shapes/data-shapes-test-suite/tests" "$target/data-shapes/tests"
cp "$shapes/LICENSE.md" "$target/data-shapes/LICENSE.md"

# The comments of some files have the mail address of their author. It stays out of this repository.
grep -rlE '^ *Author: .*\(.*@.*\)' "$target" | while read -r file; do
  sed -E '/^ *Author: /s/ \([^()]*@[^()]*\)//' "$file" > "$file.new"
  mv "$file.new" "$file"
done
