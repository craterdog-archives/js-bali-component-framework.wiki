### Element Framework
Elements are primitive components that cannot be broken down into subcomponents. Each element has
an immutable value. And although the value of an element cannot be changed, many elements provide
functions that operate on one or more elements to produce a new element.

The following UML class diagram shows a high-level view of the elemental component types (red).
![Element Framework](docs/images/ElementFramework.png)

Abstract type names are _italicized_ whereas concrete type names are not.

### Element Classes

##### Angle
An angle element represents an angular measurement in the range `(-pi..pi]` and supports the
trigonometric operations associated with geometry and complex analysis.

##### Binary String
A binary element represents a binary byte string encoded in base 2, 16, 32 or 64 string format
and embedded within **single** quotes. Binary elements can be iterated over and support bit-wise
logic operations and chaining.

##### Time Duration
A duration element represents a "duration of time" represented in
[ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) format. A time duration may be the difference
between two moments in time, and a duration may be added to or subtracted from a moment in time
to give a new moment in time. Duration elements are also scalable.

##### Moment in Time
A moment element represents a "moment in time" using [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601)
format and may be parameterized with the location of where the moment in time occurred.

##### Global Name
A name element resides in a global directory structure that uses standard filesystem
notation (e.g. `/bali/types/List/v1`) to reference documents stored in the Bali Nebula™ in
Bali Document Notation™. Name elements can be iterated over and support chaining.

##### Complex Number
A number element supports many types of numbers including integers, real and imaginary
numbers, and even complex numbers. A complex number can be in rectangular form or polar form in
which case the imaginary part of the complex number is an angle. Complex elements support scaling
and numerical operations.

##### Regular Expression Pattern
A pattern element captures a [_regular expression_](https://en.wikipedia.org/wiki/Regular_expression)
string pattern or a composite component template pattern that can be used to match other components.

##### Percent
A percent element represents a percentage of something. Percent elements support scaling operations.

##### Probability
A probability element supports both the traditional boolean values of `false` and `true`, as well
as all fractions in the range `(0..1)`. This allows the Bali Document Notation™ to support
[fuzzy logic](https://en.wikipedia.org/wiki/Fuzzy_logic) operations. Probability elements also support
all logic functions.

##### URI Reference
A reference element represents any _universal resource identifier_ including email addresses,
web addresses, and Bali documents stored in the Bali Nebula™.

##### Symbol
A symbol element is used to refer to a symbol in Bali Document Notation™. Symbol elements can be
iterated over.

##### Unique Tag
A tag element defines a potentially [_galactically unique_](docs/presos/PowerOfRandomIdentifiers.pdf)
identifier that guarantees there will be no collisions between it and other tags, and makes the
tags impossible to guess.

##### Text String
A text element supports both inline text strings and format preserving blocks of text
each embedded in **double** quotes. A block of text begins with a double quote followed by an
EOL character and is terminated by an EOL character followed by a double quote. Any character
including double quotes may be part of a text block. Text elements can be iterated over and support
chaining.

##### Version String
A version element represents a version string (e.g. `v1.2.3`) in a way that makes it easy to
manipulate specific version levels and enforces ordinal numbering of each level (i.e. no zeros allowed).
Version elements can be iterated over.
