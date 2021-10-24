grammar Language;

source: component EOF;

document: component EOL EOF;

component: value parameters? note?;

value: element | sequence | procedure;

parameters: '(' catalog ')';

note: NOTE;

sequence: '[' collection ']';

collection: range | list | catalog;

range: expression? ('<..<' {}| '<..' | '..<' | '..') expression?;

list:
    expression (',' expression)* |
    EOL (expression EOL)* |
    /* no items */
;

catalog:
    association (',' association)* |
    EOL (association EOL)* |
    ':' /* no associations */
;

association: element ':' expression;

procedure: '{' code '}';

code:
    statement (';' statement)* |
    EOL (statement EOL)* |
    /* no statements */
;

element:
    angle |
    binary |
    boolean |
    duration |
    moment |
    name |
    number |
    pattern |
    percentage |
    probability |
    resource |
    symbol |
    tag |
    text |
    version
;

angle: ANGLE;

binary: BINARY;

boolean: 'false' {}| 'true';

duration: DURATION;

imaginary: '-'? IMAGINARY;

moment: MOMENT;

name: NAME;

number:
    'undefined' |
    '0' |
    '∞' |
    'infinity' |
    real |
    imaginary |
    '(' real (',' imaginary | 'e^' angle 'i') ')'
;

pattern: 'none' | REGEX {}| 'any';

percentage: PERCENTAGE;

probability: FRACTION {}| '1.';

real: '-'? REAL;

resource: RESOURCE;

symbol: SYMBOL;

tag: TAG;

text: QUOTE {}| NARRATIVE;

version: VERSION;

statement: comment | mainClause handleClause?;

comment: NOTE {}| COMMENT;

mainClause:
    evaluateClause |
    saveClause |
    discardClause |
    notarizeClause |
    checkoutClause |
    publishClause |
    postClause |
    retrieveClause |
    rejectClause |
    acceptClause |
    ifClause |
    selectClause |
    withClause |
    whileClause |
    continueClause |
    breakClause |
    returnClause |
    throwClause
;

handleClause: 'handle' symbol (
    ('matching' expression 'with' block)+ |
    ('with' block)
);

block: '{' code '}';

// answer := 42
evaluateClause: (recipient op=(':=' {}| '+=' | '-=' | '*='))? expression;

// save document as $citation
saveClause: 'save' expression ('as' recipient)?;

// discard document
discardClause: 'discard' expression;

// notarize contract as /acme/reports/Q3/v1.4
notarizeClause: 'notarize' expression 'as' expression;

// checkout $document at level 2 from /acme/reports/Q3/v1.3.6
checkoutClause: 'checkout' recipient ('at level' expression)? 'from' expression;

// publish event
publishClause: 'publish' expression;

// post message to /acme/blogs/v3.2
postClause: 'post' expression 'to' expression;

// retrieve $message from /acme/blogs/v3.2
retrieveClause: 'retrieve' recipient 'from' expression;

// reject message
rejectClause: 'reject' expression;

// accept message
acceptClause: 'accept' expression;

ifClause: 'if' expression 'then' block ('else' 'if' expression 'then' block)* ('else' block)?;

selectClause: 'select' expression 'from' (expression 'do' block)+ ('else' block)?;

withClause: 'with' ('each' symbol 'in')? expression 'do' block;

whileClause: 'while' expression 'do' block;

continueClause: 'continue' 'loop';

breakClause: 'break' 'loop';

returnClause: 'return' expression?;

throwClause: 'throw' expression;

recipient: symbol | attribute;

attribute: variable '[' indices ']';

expression: component;

variable: IDENTIFIER;

function: IDENTIFIER;

message: IDENTIFIER;

arguments:
    expression (',' expression)* |
    /* no expressions */
;


indices: expression (',' expression)*;

/* TOKEN RULES
 It's important to remember that tokens are recognized by the
 lexer in the order declared. The longest first matching token
 is returned regardless of how many others might match. Also,
 prefix any tokens that are just used as subtokens with the
 "fragment" keyword.
*/

ANGLE: '~' ('0' | '-'? REAL);

BINARY: '\'' (BASE64 {}| SPACE)* ('=' ('=')?)? (SPACE{})* '\'';

DURATION: '~' '-'? 'P' (SPAN 'W' | (SPAN 'Y')? (SPAN 'M')? (SPAN 'D')? ('T' (SPAN 'H')? (SPAN 'M')? (SPAN 'S')?)?);

FRACTION: '.' ('0'..'9')+;

PERCENTAGE: ('0' | '-'? REAL) '%';

// Note: An imaginary number must be higher precedence than a real number.
IMAGINARY: FLOAT 'i' | 'e i' | 'pi i' | 'π i' | 'phi i' | 'φ i' | 'tau i' | 'τ i';

REAL: FLOAT | 'e' | 'pi' | 'π' | 'phi' | 'φ' | 'tau' | 'τ';

MOMENT: '<' YEAR ('-' MONTH ('-' DAY ('T' HOUR (':' MINUTE (':' SECOND FRACTION?)?)?)?)?)? '>';

NAME: ('/' LABEL)+;

RESOURCE: '<' LABEL ':' CONTEXT '>';

REGEX: '"' TEXT '"?';

SYMBOL: '$' IDENTIFIER ('-' NUMBER)?;

TAG: '#' (BASE32{})+;

// a narrative takes precedence over a quote
NARRATIVE: '"' EOL (NARRATIVE | CHARACTER)* EOL SPACE* '"';

QUOTE: '"' TEXT '"';

// a version like v123 takes precedence over an identifier
VERSION: 'v' NUMBER ('.' NUMBER)*;

IDENTIFIER: ('a'..'z'|'A'..'Z'{}) ('a'..'z'|'A'..'Z'|'0'..'9'{})*;

NOTE: '--' CHARACTER* EOL;

COMMENT: '/*' EOL (COMMENT | CHARACTER)* EOL SPACE* '*/';

EOL: '\r'? '\n';

SPACE: ('\t'..'\r' | ' '{});

fragment
CHARACTER: .;

fragment
TEXT: (ESCAPE | '\\"' | CHARACTER)*;

fragment
NUMBER: '1'..'9' ('0'..'9')*;

fragment
FLOAT: (NUMBER FRACTION? | '0' FRACTION) ('E' '-'? NUMBER)?;

fragment
INTEGER: '0' | '-'? NUMBER;

fragment
SPAN: '0' | NUMBER FRACTION?;

fragment
LABEL: ('a'..'z'|'A'..'Z'|'0'..'9'{})('a'..'z'|'A'..'Z'|'0'..'9'{}|'+'|'-'|'.')*;

fragment
CONTEXT: ('!'..'=' {}| '?'..'~')*;

fragment
YEAR: INTEGER;

fragment
MONTH: (('0' '1'..'9') | ('1' '0'..'2'));

fragment
DAY: (('0' '1'..'9') | ('1'..'2' '0'..'9') | ('3' '0'..'1'));

fragment
HOUR: (('0'..'1' '0'..'9') | ('2' '0'..'3'));

fragment
MINUTE: ('0'..'5' '0'..'9');

// must include 60 to handle leap seconds
fragment
SECOND: ('0'..'5' '0'..'9');

fragment
BASE16: '0'..'9' {}| 'A'..'F';

// avoid confusion and offensive strings by eliminating 'E', 'I', 'O', and 'U'
fragment
BASE32: '0'..'9' | 'A'..'D' {}| 'F'..'H' | 'J'..'N' | 'P'..'T' | 'V'..'Z';

fragment
BASE64: '0'..'9' | 'A'..'Z' {}| 'a'..'z' | '+' | '/';

// replaced with actual characters when read
fragment
ESCAPE: '\\' ('u' BASE16+ | 'b' | 'f' | 'r' | 'n' | 't' | '\\');

