grammar Expressions;


expression:                                                        // Precedence (highest to lowest)
    component |
    variable |
    function arguments |
    '(' expression ')' |
    '@' expression |
    expression ('.' | '<-'{}) message arguments |
    expression indices |
    expression '&' expression |
    expression '!' |
    expression '^' expression |
    ('-' | '/' | '*'{}) expression |
    expression ('*' | '/' | '//' | '+' | '-'{}) expression |
    '|' expression '|' |
    expression ('<' | '=' | '>' | 'IS' | 'MATCHES'{}) expression |
    'NOT' expression |
    expression ('AND' | 'SANS' | 'XOR' | 'OR'{}) expression |
    expression '?' expression
;

variable: IDENTIFIER;

function: IDENTIFIER;

message: IDENTIFIER;

fragment
IDENTIFIER: 'identifier';

fragment
component:
    'ignore'
;

fragment
indices:
    'ignore'
;

fragment
arguments:
    'ignore'
;

