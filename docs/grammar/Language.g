grammar Language;

document: EOL* component EOL* EOF;

component: value parameters?;

value: element | collection | procedure;

collection: '[' sequence ']';

sequence: range | list | catalog;

parameters: '(' catalog ')';

range: expression '..' expression;

list:
    expression (',' expression)* |
    EOL (expression EOL)* |
    /* empty list */
;

catalog:
    association (',' association)* |
    EOL (association EOL)* |
    ':' /* empty catalog */
;

association: component ':' expression;

procedure: '{' statements '}';

statements:
    statement (';' statement)* |
    EOL (statement EOL)* |
    /* no statements */
;

statement: mainClause handleClause*;

mainClause:
    evaluateClause |
    checkoutClause |
    saveClause |
    discardClause |
    commitClause |
    publishClause |
    queueClause |
    waitClause |
    ifClause |
    selectClause |
    withClause |
    whileClause |
    continueClause |
    breakClause |
    returnClause |
    throwClause
;

handleClause: 'handle' symbol 'matching' expression 'with' block;

block: '{' statements '}';

evaluateClause: (recipient ':=')? expression;

checkoutClause: 'checkout' recipient 'from' expression;

saveClause: 'save' expression 'to' expression;

discardClause: 'discard' expression;

commitClause: 'commit' expression 'to' expression;

publishClause: 'publish' expression;

queueClause: 'queue' expression 'on' expression;

waitClause: 'wait' 'for' recipient 'from' expression;

ifClause: 'if' expression 'then' block ('else' 'if' expression 'then' block)* ('else' block)?;

selectClause: 'select' expression 'from' (expression 'do' block)+ ('else' block)?;

withClause: 'with' ('each' symbol 'in')? expression 'do' block;

whileClause: 'while' expression 'do' block;

continueClause: 'continue' 'loop';

breakClause: 'break' 'loop';

returnClause: 'return' expression?;

throwClause: 'throw' expression;

recipient: symbol | subcomponent;

subcomponent: variable indices;

expression: component;

variable: IDENTIFIER;

function: IDENTIFIER;

message: IDENTIFIER;

arguments: '(' list ')';

indices: '[' keys ']';

keys: range | list;

element:
    angle |
    binary |
    duration |
    moment |
    name |
    number |
    pattern |
    percent |
    probability |
    reference |
    symbol |
    tag |
    text |
    version
;

angle: ANGLE;

binary: BINARY;

duration: DURATION;

pattern: 'none' | REGEX {}| 'any';

moment: MOMENT;

name: NAME;

number:
    'undefined' |
    '∞' |
    'infinity' |
    REAL |
    IMAGINARY |
    '(' REAL (',' IMAGINARY | 'e^' ANGLE 'i') ')'
;

percent: PERCENT;

probability: 'false' | FRACTION {}| 'true';

reference: RESOURCE;

symbol: SYMBOL;

tag: TAG;

text: TEXT {}| TEXT_BLOCK;

version: VERSION;

ANGLE: '~' REAL;

BINARY: '\'' (BASE64 {}| SPACE)* ('=' ('=')?)? (SPACE {})* '\'';

DURATION:
    '~-P' SPAN 'W' |
    '~-P' (SPAN 'Y')? (SPAN 'M')? (SPAN 'D')? ('T' (SPAN 'H')? (SPAN 'M')? (SPAN 'S')?)? |
    '~P' SPAN 'W' |
    '~P' (SPAN 'Y')? (SPAN 'M')? (SPAN 'D')? ('T' (SPAN 'H')? (SPAN 'M')? (SPAN 'S')?)?
; 

FRACTION: '.' ('0'..'9')+;


IMAGINARY: FLOAT 'i' | 'e i' | 'pi i' | 'π i' | 'phi i' | 'φ i' | 'tau i' | 'τ i';

MOMENT: '<' YEARS ('-' MONTHS ('-' DAYS ('T' HOURS (':' MINUTES (':' SECONDS FRACTION?)?)?)?)?)? '>';

NAME: ('/' IDENTIFIER)+ ('/' VERSION)?;

PERCENT: REAL '%';

RESERVED: '$$' IDENTIFIER ('-' NUMBER)?;

RESOURCE: '<' SCHEME ':' CONTEXT '>';

// NOTE: We cannot define negative constants here because the scanner would scan
//       a negative variable like '-exponent' as a single '-e' token rather than
//       two tokens '-' and 'exponent'.
REAL: '0' | FLOAT | 'e' | 'pi' | 'π' | 'phi' | 'φ' | 'tau' | 'τ';

REGEX: TEXT '?';

SYMBOL: '$' IDENTIFIER;

TAG: '#' (BASE32 {})*;

// a text block takes precedence over a regular text string
TEXT_BLOCK: '"' EOL (CHARACTER {})* EOL (SPACE {})* '"';

TEXT: '"' (ESCAPE | '\\"' | CHARACTER)* '"';

// a version like v123 takes precedence over an identifier
VERSION: 'v' NUMBER ('.' NUMBER)*;

IDENTIFIER: ('a'..'z'{}|'A'..'Z') ('a'..'z'{}|'A'..'Z'|'0'..'9')*;

EOL: '\r'? '\n';

SPACE: ('\t'..'\r' {}| ' ');

COMMENT_BLOCK: '/*' (COMMENT_BLOCK | CHARACTER)* '*/';

COMMENT: '--' CHARACTER* '\n';

fragment
CHARACTER: .;

fragment
NUMBER: '1'..'9' ('0'..'9')*;

fragment
FLOAT: '-'? (NUMBER FRACTION? | '0' FRACTION) ('E' '-'? NUMBER)?;

fragment
SPAN: ('0' | '-'? NUMBER) FRACTION?;

fragment
SCHEME: ('a'..'z'{}|'A'..'Z') ('a'..'z'{}|'A'..'Z'|'0'..'9'|'+'|'-'|'.')*;

fragment
CONTEXT: ('!'..'=' {}| '?'..'~')*;

fragment
YEARS: '0' | '-'? NUMBER;

fragment
MONTHS: (('0' '0'..'9') | ('1' '0'..'2'));

fragment
DAYS: (('0'..'2' '0'..'9') | ('3' '0'..'1'));

fragment
HOURS: (('0'..'1' '0'..'9') | ('2' '0'..'3'));

fragment
MINUTES: ('0'..'5' '0'..'9');

// must include 60 to handle leap seconds
fragment
SECONDS: (('0'..'5' '0'..'9') | '60');

fragment
BASE16: '0'..'9' {}| 'A'..'F';

// avoid confusion and offensive strings by eliminating 'E', 'I', 'O', and 'U'
fragment
BASE32: '0'..'9' {}| 'A'..'D' | 'F'..'H' | 'J'..'N' | 'P'..'T' | 'V'..'Z';

fragment
BASE64: '0'..'9' {}| 'A'..'Z' | 'a'..'z' | '+' | '/';

// replaced with actual characters when read
fragment
ESCAPE: '\\' ('u' BASE16+ | 'b' | 'f' | 'r' | 'n' | 't' | '\\');

