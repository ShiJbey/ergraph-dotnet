lexer grammar ERGraphQLLexer;

FIND: ':find';
WHERE: ':where;
L_SQR_BKT: '[';
R_SQR_BKT: ']';
L_PAREN: '(';
R_PAREN: ')';
EQ: '=';
NEQ: '!=';
LTE: '<=';
LT: '<';
GTE: '>=';
GT: '>';
DOT: '.';
NL: '\r\n' | '\r' | '\n';
COLON: ':';
R_ARROW: '->';
L_ARROW: '<-';

VARIABLE: '?' IDENTIFIER;

ATTR_IDENTIFIER: ':' IDENTIFIER;

INT_LITERAL: [-+]? [1-9][0-9]*;

FLOAT_LITERAL: [-+]? [0-9]* '.' [0-9]* [1-9];

STRING_LITERAL: '"' ( '\\"' | ~('"'))* '"';

SINGLE_LINE_COMMENT: '--' ~[\r\n]* (('\r'? '\n') | EOF) -> channel(HIDDEN);

MULTILINE_COMMENT: '/*' .*? '*/' -> channel(HIDDEN);

fragment IDENTIFIER: [a-z_\u007F-\uFFFF] [a-z_0-9\u007F-\uFFFF]*;

