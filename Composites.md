### Composite Framework
The following UML class diagram shows a high-level view of the composite component types.
![Composite Framework](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/CompositeFramework.png)

The abstract types are Italicized with a yellow background, the utility types have a green background, and the concrete composite types have a blue background. Notice that there is an abstract `bali.Collection` composite type which has concrete subtypes shown with a purple background. The collection types are covered in more detail [here](Collections).

### Composite Components
The [`bali.Composite`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Composite.js) type provides the foundation for all types that consist of subcomponents. It allows its subcomponents to be _iterated_ over in a general way using the [`bali.Iterator`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/utilities/Iterator.js) utility type. The following concrete composite types are worth pointing out in more detail:
 * [`bali.Association`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/composites/Association.js) - The association composite type is used to bind a _key_ to a _value_ within a `bali.Catalog` collection. Both the key and value are also components.
 * [`bali.Parameters`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/composites/Parameters.js) - The parameters composite type is used to represent an immutable list of parameter values (and optional keys) that are used to parameterize another component or are passed to a function or with a message to another component residing in the Bali Nebula™.
 * [`bali.Range`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/composites/Range.js) - The range composite type captures the first and last elements in a collection and is used to constrain the collection to only the elements from the first to last element.

### Composite Details
The following UML class diagram shows the details for the main composite types.
![Bali Composite Details](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/CompositeDetails.png)

