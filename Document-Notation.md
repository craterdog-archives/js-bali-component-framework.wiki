![Logo](docs/images/CraterDogLogo.png)

### Bali Document Notation™
The follow sections define the formal language specification for the _Bali Document Notation™_.

#### Document
This section defines the rule that is used to define a _document_. For a graphical view of this rule click [here](https://docs.google.com/viewer?url=https://github.com/craterdog-bali/js-bali-component-framework/wiki/docs/models/DocumentSyntaxDiagram.pdf).

```
document: EOL* component EOL* EOF;
```

#### Components
This section defines the rules that are used to define _components_. For a graphical view of these rules click [here](https://docs.google.com/viewer?url=https://github.com/craterdog-bali/js-bali-component-framework/wiki/docs/models/ComponentSyntaxDiagrams.pdf).

```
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
```

#### Statements
This section defines the rules that are used to define _statements_. For a graphical view of these rules click [here](https://docs.google.com/viewer?url=https://github.com/craterdog-bali/js-bali-component-framework/wiki/docs/models/StatementSyntaxDiagrams.pdf).

```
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
```

#### Expressions
This section defines the rules that are used to define _expressions_. For a graphical view of these rules click [here](https://docs.google.com/viewer?url=https://github.com/craterdog-bali/js-bali-component-framework/wiki/docs/models/ExpressionSyntaxDiagrams.pdf).

```
expression:                  // Precedence (highest to lowest)
    component                                                      #componentExpression     |
    variable                                                       #variableExpression      |
    function arguments                                             #functionExpression      |
    '(' expression ')'                                             #precedenceExpression    |
    '@' expression                                                 #dereferenceExpression   |
    expression '.' message arguments                               #messageExpression       |
    expression indices                                             #subcomponentExpression  |
    expression '&' expression                                      #concatenationExpression |
    expression '!'                                                 #factorialExpression     |
    <assoc=right> expression '^' expression                        #exponentialExpression   |
    op=('-' | '*') expression                                      #inversionExpression     |
    expression op=('*' | '/' | '//' | '+' | '-') expression        #arithmeticExpression    |
    '|' expression '|'                                             #magnitudeExpression     |
    expression op=('<' | '=' | '>' | 'is' | 'matches') expression  #comparisonExpression    |
    'not' expression                                               #complementExpression    |
    expression op=('and' | 'sans' | 'xor' | 'or') expression       #logicalExpression       |
    expression '?' expression                                      #defaultExpression
;

variable: IDENTIFIER;

function: IDENTIFIER;

message: IDENTIFIER;

arguments: '(' list ')';

indices: '[' keys ']';

keys: range | list;

```

#### Elements
This section defines the rules that are used to define _elements_. For a graphical view of these rules click [here](https://docs.google.com/viewer?url=https://github.com/craterdog-bali/js-bali-component-framework/wiki/docs/models/ElementSyntaxDiagrams.pdf).

```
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
    reserved |
    symbol |
    tag |
    text |
    version
;

angle: ANGLE;

binary: BINARY;

duration: DURATION;

pattern: 'none' | REGEX | 'any';

moment: MOMENT;

name: NAME;

number:
    'undefined' |
    'infinity' |
    '∞' |
    REAL |
    IMAGINARY |
    '(' REAL (',' IMAGINARY | 'e^' ANGLE 'i') ')'
;

percent: PERCENT;

probability: 'false' | FRACTION | 'true';

reference: RESOURCE;

reserved: RESERVED;

symbol: SYMBOL;

tag: TAG;

text: TEXT | TEXT_BLOCK;

version: VERSION;
```

#### Tokens
This section defines the rules that are used to define _tokens_. For a graphical view of these rules click [here](https://docs.google.com/viewer?url=https://github.com/craterdog-bali/js-bali-component-framework/wiki/docs/models/TokenSyntaxDiagrams.pdf).

```
/* TOKEN RULES
 It's important to remember that tokens are recognized by the
 lexer in the order declared. The longest first matching token
 is returned regardless of how many others might match. Also,
 prefix any tokens that are just used as subtokens with the
 "fragment" keyword.
*/

ANGLE: '~' REAL;

BINARY: '\'' (BASE64 | SPACE)* ('=' ('=')?)? SPACE* '\'';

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

TAG: '#' BASE32*;

// a text block takes precedence over a regular text string
TEXT_BLOCK: '"' EOL CHARACTER*? EOL SPACE* '"';

TEXT: '"' (ESCAPE | '\\"' | ~["\r\n])*? '"';

// a version like v123 takes precedence over an identifier
VERSION: 'v' NUMBER ('.' NUMBER)*;

IDENTIFIER: ('a'..'z'|'A'..'Z') ('a'..'z'|'A'..'Z'|'0'..'9')*;

EOL: '\r'? '\n';

SPACE: ('\t'..'\r' | ' ') -> channel(HIDDEN);

COMMENT_BLOCK: '/*' (COMMENT_BLOCK | CHARACTER)*? '*/' -> channel(HIDDEN);

COMMENT: '--' CHARACTER*? '\n' -> channel(HIDDEN);

fragment
CHARACTER: .;

fragment
NUMBER: '1'..'9' ('0'..'9')*;

fragment
FLOAT: '-'? (NUMBER FRACTION? | '0' FRACTION) ('E' '-'? NUMBER)?;

fragment
SPAN: ('0' | '-'? NUMBER) FRACTION?;

fragment
SCHEME: ('a'..'z'|'A'..'Z') ('a'..'z'|'A'..'Z'|'0'..'9'|'+'|'-'|'.')*;

fragment
CONTEXT: ('!'..'=' | '?'..'~')*;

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
BASE16: '0'..'9' | 'A'..'F';

// avoid confusion and offensive strings by eliminating 'E', 'I', 'O', and 'U'
fragment
BASE32: '0'..'9' | 'A'..'D' | 'F'..'H' | 'J'..'N' | 'P'..'T' | 'V'..'Z';

fragment
BASE64: '0'..'9' | 'A'..'Z' | 'a'..'z' | '+' | '/';

// replaced with actual characters when read
fragment
ESCAPE: '\\' ('u' BASE16+ | 'b' | 'f' | 'r' | 'n' | 't' | '\\');
```
