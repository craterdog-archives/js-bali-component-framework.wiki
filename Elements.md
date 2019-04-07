### Element Framework
The following UML class diagram shows a high-level view of the elemental component types.
![Element Framework](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/ElementFramework.png)

The abstract types are Italicized with a yellow background and the concrete element types have a pink background.

### Common Elements
Just like the elements in the periodic table, some elements are more commonly found than others. The Bali Component Framework™ supports all of the common elemental types supported by most programming languages:
 * **Booleans** - The [`bali.Probability`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Probability.js) element not only supports the traditional boolean values of `false` and `true`, it also supports [_fuzzy logic_](https://en.wikipedia.org/wiki/Fuzzy_logic) by allowing any probability in the range [0..1] where `false` has a value of zero and `true` has a value of one.
 * **Numbers** - The [`bali.Number`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Complex.js) element supports multiple types of numbers including integers, real numbers, imaginary numbers, and even complex numbers.
 * **Global Names** - The [`bali.Name`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Name.js) element defines global directories and documents using standard filesystem notation (e.g. `/bali/types/List/v1`).
 * **Text Strings** - The [`bali.Text`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Text.js) element supports both inline text strings and format preserving blocks of text embedded in **double** quotes.
 * **Timestamps** - The [`bali.Moment`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Moment.js) element represents a "moment in time" represented in ISO 8601 format and may be parameterized with the location of where the moment in time occurred.
 * **URLs** - The [`bali.Reference`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Reference.js) element represents any _universal resource identifier_ (URI) including email addresses, web addresses, and Bali documents stored in the Bali Nebula™.

### Less Common Elements
And as with the periodic table, some of the less common elements are still very important for sustaining life. The Bali Component Framework™ provides some less common but still useful elements to supplement the common elements listed above:
 * **Angles** - The [`bali.Angle`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Angle.js) element represents angular measurements in the range (-pi..pi] and supports the trigonometric functions associated with geometry and complex analysis.
 * **Binary Strings** - The [`bali.Binary`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Binary.js) element represents binary byte strings encoded in base 2, 16, 32 or 64 string format embedded within **single** quotes.
 * **Time Durations** - The [`bali.Duration`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Duration.js) element represents a "duration of time" represented in ISO 8601 format. A duration of time may be the difference between two moments in time, and a duration may be added or subtracted from a moment in time to give a new moment in time.
 * **Patterns** - The [`bali.Pattern`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Pattern.js) element captures a [_regular expression_](https://en.wikipedia.org/wiki/Regular_expression) string pattern or a composite component template pattern that can be used to match other components.
 * **Percentages** - The [`bali.Percent`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Percent.js) element represents a percentage of something.
 * **Symbols** - The [`bali.Symbol`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Symbol.js) element is used to refer to a symbol in the Bali Document Notation™.
 * **Unique Tags** - The [`bali.Tag`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Tag.js) element provides [_galactically unique_](https://github.com/craterdog/java-primitive-types/blob/master/docs/Power%20of%20Random%20Identifiers.pdf) identifier tags and guarantees that there will be no collisions between tags and makes the tags impossible to guess.
 * **Version Strings** - The [`bali.Version`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Version.js) element represents versions strings (e.g. v1.2.3) in a way that makes it easy to manipulate specific version levels and enforces ordinal numbering of levels (i.e. no zeros allowed).
