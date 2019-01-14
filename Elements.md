### Element Framework
The following UML class diagram shows a high-level view of the elemental component classes.
![Element Framework](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/ElementFramework.png)

The abstract classes are Italicized with a yellow background and the concrete element classes have a pink background.

### Common Elements
Just like the elements in the periodic table, some elements are more commonly used than others. The Bali Component Framework™ supports all of the common elemental types supported by most programming languages:
 * **Booleans** - The [`bali.Probability`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Probability.js) element not only supports the traditional boolean values of `false` and `true`, it also supports fuzzy logic by allowing any probability in the range [0..1] where `false` has a value of zero and `true` has a value of one.
 * **Numbers** - The [`bali.Number`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Complex.js) element supports multiple types of numbers including integers, real numbers, imaginary numbers, and even complex numbers.
 * **Strings** - The [`bali.Text`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Text.js) element supports both inline text strings and format preserving blocks of text.
 * **Timestamps** - The [`bali.Moment`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Moment.js) element represents a "moment in time" and may be parameterized with the location of where the moment in time occurred.
 * **URLs** - The [`bali.Reference`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Reference.js) element represents any _universal resource identifier_ (URI) including email addresses, web addresses, and Bali documents stored in the Bali Nebula™.
