#!/bin/bash

pushd "ERGraph/QL" > /dev/null

antlr4 -Dlanguage=CSharp -package ERGraph.QL -visitor -no-listener ERGraphQLParser.g4 ERGraphQLLexer.g4

popd > /dev/null
