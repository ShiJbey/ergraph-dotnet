# ERGraph: Graph Database for Games

ERGraph (Entity-Relationship Graph) is a graph database designed for games. It is best suited for social simulation games where game logic needs to search for relationship patterns between one or more characters.

```text
// mutual crush, both above 0.5, canonical order
[:find ?a ?b
 :where [(?a, ?b) :crush ?intensity_1]
        [(?b, ?a) :crush ?intensity_2]
        [(> ?intensity_1 0.5)]
        [(> ?intensity_2 0.5)]
        [(< ?a ?b)]]

// anyone who strongly dislikes someone, ignoring who
[:find ?a
 :where [(?a, _) :dislikes ?v]
        [(> ?v 7.0)]]
```

## C# Reference

TBD.

## Query Reference

### Queries

```text

```

### Rules

```text

```

### Pull Expressions

TBD.

### Comments

ERGraph supports C-style single-line and block comments.

```text
// This is a line comment

/*

This is a block comment
that spans multiple lines.

*/

// This is a block
// comment composed of
// multiple single-line
// comments
```

## Development

### Installing Dependencies

Project dependencies are split between dotnet and Python. Dotnet handles dependencies required for building the class library and test suite. Python handles developer dependencies for generating query language parser code. Therefore it is recommended that you create a virtual environment for this project if you intend on making changes to the query language.

Below is an example workflow for setting a virtual environment and installing development tools using Pip.

```commandline
# Step 1: Clone Repository and change into project directory
git clone https://github.com/ShiJbey/ERGraph.git
cd ERGraph

# Step 2 (MacOS/Linux): Create and activate a Python virtual environment
python3 -m venv venv
source ./venv/bin/activate

# Step 2 (Windows): Create and activate a Python virtual environment
python -m venv venv
.\venv\Scripts\Activate

# Step 3: Install minerva and dependencies
python -m pip install -r requirements.txt
```

### Generating the Parser

This project provides a bash script (`./Scripts/generate_parser.sh`) that calls ANTLR 4 to generate the parser code. Executing this script ensures that parser code is generated in the proper directory with the expected namespacing.

```commandline
./Scripts/generate_parser.sh
```

### Running the Test Suite

Unit tests covering most of the codebase are included in `ERGraph.Test`. They can be ran using VS Code or the terminal via calling `dotnet test` at the root-level of the project.

## License

This project is licensed under the [MIT License](./LICENSE.md).
