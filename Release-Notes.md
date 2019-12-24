![Logo](docs/images/CraterDogLogo.png)

### [Version 2.4.3](https://www.npmjs.com/package/bali-component-framework/v/2.4.3)
 * Added a meta tag to the header for the HTML formatted output that sets the character set to UTF-8.
 * Added an explicit link reference to the favicon.

### [Version 2.4.2](https://www.npmjs.com/package/bali-component-framework/v/2.4.2)
 * Having the repository service serve up the static content for the HTML formatter was too slow.
It is now served up by a seperate API Gateway instance that connects directly to the S3 bucket
holding the content.  This required a change to the URI for the static content. It is now
`https://bali-nebula.net/static/*`.

### [Version 2.4.1](https://www.npmjs.com/package/bali-component-framework/v/2.4.1)
 * Fixed error in the location of the static resources for the HTML formatter, the correct path is 
`https://bali-nebula.net/repository/statics/`.

### [Version 2.4.0](https://www.npmjs.com/package/bali-component-framework/v/2.4.0)
 * Changed the location of the static resources for the HTML formatter to be in
`https://bali-nebula.net/statics/`.

### [Version 2.3.3](https://www.npmjs.com/package/bali-component-framework/v/2.3.3)
 * Added a check for a configurator directory that does not end with `/` and fixes it if necessary.

### [Version 2.3.1](https://www.npmjs.com/package/bali-component-framework/v/2.3.1)
 * Changed "Powered By" logo and style sheet for HTML formatting to use the Bali Nebula™ site.

### [Version 2.3.0](https://www.npmjs.com/package/bali-component-framework/v/2.3.0)
 * Fixed bug in language grammar definition for `name` that rejected digits following a slash.
 * Removed `Component.format()` and `Component.html()` methods that were deprecated.

### [Version 2.2.4](https://www.npmjs.com/package/bali-component-framework/v/2.2.4)
 * Added a missing `this` pointer to anonymous functions that attempt to reference `this.debug`.

### [Version 2.2.3](https://www.npmjs.com/package/bali-component-framework/v/2.2.3)
 * Changed font family for HTML style sheet to be Roboto to address formatting issues.

### [Version 2.2.2](https://www.npmjs.com/package/bali-component-framework/v/2.2.2)
 * Deprecated `Component.format()` and `Component.html()`, and replaced them with 'Component.toBDN()'
 and 'Component.toHTML()'.

### [Version 2.2.1](https://www.npmjs.com/package/bali-component-framework/v/2.2.1)
 * Cleaned up some formatting issues with the new HTML formatter class.

### [Version 2.2.0](https://www.npmjs.com/package/bali-component-framework/v/2.2.0)
 * Fixed a bugs in the language grammar for Bali Document Notation™ that allowed components to be used as endpoints in a range instead of restricting them to just element types.
 * Added a new `HTML` utility class and a `Component.html(style)` method that returns a static web page for the component using the specified link to a CSS style sheet.

### [Version 2.1.1](https://www.npmjs.com/package/bali-component-framework/v/2.1.1)
 * Fixed bugs in the language grammar for Bali Document Notation™ that allowed expressions to be used as values
 in structural components. The structural components cannot contain expressions since they are declarative and
 there is no virtual machine to evaluate them.

### [Version 2.1.0](https://www.npmjs.com/package/bali-component-framework/v/2.1.0)
 * Added language grammar support to the Bali Document Notation™ for the symbols `∞`, `π`, `φ`, and `τ`, the
 last being equivalent to the value of `2π` per the [Tau Manifesto](https://tauday.com/tau-manifesto). The new
 symbols map to the existing values defined for the language:
  * `∞`: `infinity`
  * `π`: `pi`
  * `φ`: `phi`
  * `τ`: `2 * pi`

### [Version 2.0.0](https://www.npmjs.com/package/bali-component-framework/v/2.0.0)
 * This is the first release of `v2` of the framework. The framework is ready for general use.
 * It's public interfaces should now be stable, though it is far from bug-free.
 * From here on out, a minor release (e.g. `v2.x`) should only add new functionality and bug fixes, it should
 not break existing code that uses it.
 * Each dot release (e.g. `v2.x.y`) will be for urgent bug fixes.
 * There will be `v2` releases for the rest of the Bali Nebula™ repositories that depend on the Bali Component
 Framework™ over the next few months.

NOTE: To view the release notes from `v1` of the framework, click [here](V1-Release-Notes).
