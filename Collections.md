## Bali Collections
The [`bali.Collection`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Collection.js) class provides the foundation for the collection classes in the Bali Component Framework™. Collections are groups of subcomponents referred to as _items_ that are maintained and ordered following different rules depending on the specific collection type.

### Collection Framework
The following UML class diagram shows a high-level view of both the abstract and concrete collection classes.
![Bali Collection Framework](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/CollectionFramework.png)

Each concrete collection class enforces different rules for managing its items:
 * [**`bali.List`**](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/List.js) - A list is a collection that maintains its items in the order in which they were added, but also allows its items to be sorted if desired using a [`bali.Comparator`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/components/Comparator.js) component.
 * [**`bali.Range`**](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/composites/Range.js) - A range is a collection that constrains another collection to a specific subset of its items by specifying the first and last item to be included in the range.
 * [**`bali.Set`**](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/Set.js) - A set is an ordered collection that automatically orders its items in their natural order and does not allow duplicate items.
 * [**`bali.Queue`**](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/Queue.js) - A queue is a collection of items that are added and removed sequentially and strictly enforces the "first in, first out" (aka FIFO) ordering.
 * [**`bali.Stack`**](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/Stack.js) - A stack is a collection of items that are added and removed sequentially and strictly enforces the "last in, first out" (aka LIFO) ordering.
 * [**`bali.Catalog`**](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/Catalog.js) - A catalog is like a list collection whose items are [`bali.Association`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/composites/Association.js) components each containing a key that is mapped to a value, both of which are also components. A catalog collection may also be sorted based on its keys if desired.
 * [**`bali.Tree`**](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/composites/Tree.js) - A tree maintains a collection of child components that are kept in the order in which they were added. Each node in the tree has a specified type which defines the semantics of the node and the allowed types of each of its children nodes.

There are also several types of helper classes that work with collections to perform specific tasks:
 * [**`bali.Iterator`**](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/components/Iterator.js) - An iterator component moves over a collection allowing a program to look at the items in the collection one at a time in order, either moving forwards through the collection or backwards through the collection.
 * [**`bali.Sorter`**](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/components/Sorter.js) - A sorter component implements a specific sorting algorithm and can be used to sort any sortable collection like a [`bali.List`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/List.js) or [`bali.Catalog`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/Catalog.js). The default sorting algorithm is a merge sort.
 * [**`bali.Comparator`**](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/components/Comparator.js) - A comparator component can be used to compare two other components (usually items in a collection) for their ordering. The default comparator determines the "natural" ordering of the two components.

A sorter may be passed a specific comparator which it will then use to compare items while sorting them. Similarly, a collection can be passed a specific sorter when asking it to sort its items.
 
### Collection Details
The following UML class diagram shows the details for the abstract collection classes.
![Bali Collection Details](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/CollectionDetails.png)

### Composite Collection Details
And the next UML class diagram shows the details for the composite collection classes.
![Bali Sequential Collection Details](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/CompositeCollectionDetails.png)

### Ordered Collection Details
The next UML class diagram shows the details for the ordered collection classes.
![Bali Ordered Collection Details](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/OrderedCollectionDetails.png)

### Sortable Collection Details
And the last UML class diagram shows the details for the sortable collection classes.
![Bali Sortable Collection Details](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/SortableCollectionDetails.png)

