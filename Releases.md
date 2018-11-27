### [Version 1.4.4](https://www.npmjs.com/package/bali-component-framework/v/1.4.4)
 * Changed how the `bali.Parameters` class is parsed, formatted and accessed.
 * This makes it easier to access a specific key or value in a parameter list.

### [Version 1.4.3](https://www.npmjs.com/package/bali-component-framework/v/1.4.3)
 * Fixed a bug in the way parameters are parsed and formatted for parameterized `bali.Source` objects.
 * Added parameters to a source component in the unit tests to prove the problem was fixed.

### [Version 1.4.2](https://www.npmjs.com/package/bali-component-framework/v/1.4.2)
 * Reorganized the project structure and added a unit test of the index files.
 * Simplified some module and attribute names.
 * Moved the `indentation` parameter in the `bali.Formatter.formatComponent(component)` method to the `bali.Formatter(indentation)` constructor.
 * None of these changes should affect dependent modules.

### [Version 1.4.1](https://www.npmjs.com/package/bali-component-framework/v/1.4.1)
 * Removed unneeded constants from `src/abstractions/Types`.
 * Updated the package dependencies to the latests versions of each package.

### [Version 1.4.0](https://www.npmjs.com/package/bali-component-framework/v/1.4.0)
 * Simplified the Bali Document Notation™ grammar for a `document` to only allow a `component` and not a `procedure`. This makes the document model much clearer and less error prone.
 * Removed the `bali.Block` and `bali.Procedure` classes and used the `bali.Tree` class to implement them instead.
 * Modified the interface to the `bali.Parser` class by changing `parseComponent(source)` to `parseDocument(document)` and removed the other parse methods.

### [Version 1.3.0](https://www.npmjs.com/package/bali-component-framework/v/1.3.0)
 * Changed the `bali.Stack` class to inherit from the `bali.Collection` class.
 * Added a new `bali.Queue` collection class.
 * Modified the interface to the `bali.Comparator` class and improved the robustness of its implementation.

### [Version 1.2.1](https://www.npmjs.com/package/bali-component-framework/v/1.2.1)
 * Simplified the README file.

### [Version 1.2.0](https://www.npmjs.com/package/bali-component-framework/v/1.2.0)
 * Changed `bali.Component.toSource(indentation)` to `bali.Component.toDocument(indentation)` to avoid a naming conflict with the old JavaScript method of the same name.

### [Version 1.1.1](https://www.npmjs.com/package/bali-component-framework/v/1.1.1)
 * Removed a circular dependency from the `bali.Parser` class.

### [Version 1.1.0](https://www.npmjs.com/package/bali-component-framework/v/1.1.0)
 * Moved the `bali.Comparator`, `bali.Iterator`, `bali.Sorter` and the `bali.Visitor` classes into the `utilities` directory and removed them from the `bali.Component` inheritance tree.
 * Renamed `bali.ComponentFormatter` to `bali.Formatter` and converted it to a class.
 * Renamed `bali.ComponentParser` to `bali.Parser` and converted it to a class.

### [Version 1.0.0](https://www.npmjs.com/package/bali-component-framework/v/1.0.0)
 * This is the initial version of this package.
