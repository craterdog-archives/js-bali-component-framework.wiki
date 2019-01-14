### Composite Framework
The following UML class diagram shows a high-level view of the composite component types.
![Composite Framework](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/CompositeFramework.png)

The abstract types are Italicized with a yellow background, the utility types have a green background, and the concrete composite types have a blue background. Notice that there is an abstract `bali.Collection` composite type which has concrete subtypes shown with a purple background. The collection types and their associated utility types are covered in more detail [here](Collections).

### Collection Components
The [`bali.Collection`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Collection.js) type provides the foundation for all types that maintain a dynamic sequence of items where each item is also a component. Since a collection is a subtype of composite it allows its items to be _iterated_ over using the [`bali.Iterator`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/utilities/Iterator.js) utility type. The following enumerates the concrete collection types:
 * [`bali.Catalog`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/Catalog.js) - The catalog collection type is use to maintain a list of [`bali.Association`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/composites/Association.js)s between _keys_ and _values_. The order of the associations within a catalog can be changed or sorted as needed using the [`bali.Sorter`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/utilities/Sorter.js) utility type.
 * [`bali.List`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/List.js) - The list collection type is use to maintain a list of items where each item is a component. The order of the items within a list can be changed or sorted as needed using the [`bali.Sorter`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/utilities/Sorter.js) utility type.
 * [`bali.Queue`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/Queue.js) - The queue collection type is a sequence of items that are added and removed from the queue sequentially and strictly enforces the "**first** in, first out" (aka FIFO) ordering.
 * [`bali.Set`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/Set.js) - The set collection type is an ordered collection that automatically orders its items using the [`bali.Comparator`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/utilities/Comparator.js) utility type and does not allow duplicate items to be added.
 * [`bali.Stack`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/Stack.js) - The stack collection type is a sequence of items that are added and removed from the stack sequentially and strictly enforces the "**last** in, first out" (aka LIFO) ordering.


There are also several types of helper classes that work with collections to perform specific tasks:
 * [**`bali.Iterator`**](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/components/Iterator.js) - An iterator component moves over a collection allowing a program to look at the items in the collection one at a time in order, either moving forwards through the collection or backwards through the collection.
 * [**`bali.Sorter`**](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/components/Sorter.js) - A sorter component implements a specific sorting algorithm and can be used to sort any sortable collection like a [`bali.List`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/List.js) or [`bali.Catalog`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/Catalog.js). The default sorting algorithm is a merge sort.
 * [**`bali.Comparator`**](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/components/Comparator.js) - A comparator component can be used to compare two other components (usually items in a collection) for their ordering. The default comparator determines the "natural" ordering of the two components.

A sorter may be passed a specific comparator which it will then use to compare items while sorting them. Similarly, a collection can be passed a specific sorter when asking it to sort its items.
 
### Collection Details
The following UML class diagram shows the details for the abstract collection classes.
![Bali Collection Details](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/CollectionDetails.png)
