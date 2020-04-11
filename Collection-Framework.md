<img src="https://craterdog.com/images/CraterDogLogo.png" width="50%">

### Collection Framework
Collection components contain zero or more items, each of which is also a component.
Items can be added and removed from a collection. In fact, an item may be contained in multiple
collections at the same time. The lifetime of an item is not necessarily tied to the lifetime of
a collection that contains it.

The following UML class diagram shows a high-level view of the collection component types (gray)
and the utility classes (green), and structure classes (blue) with which they interact.
![Collection Framework](docs/images/CollectionFramework.png)

Abstract type names are _italicized_ whereas concrete type names are not.

### Collection Classes

##### Catalog
A catalog maintains a sequence of associations between _key_ components and _value_ components. The
order of the associations within the catalog will be the same order in which they were added to
the catalog, but the associations can be sorted into their
[natural order](https://en.wikipedia.org/wiki/Natural_sort_order) if desired.

##### List
A list maintains a sequence of component items. The order of the items within the list will be
the same order in which they were added to the list, but the items can be sorted into their
[natural order](https://en.wikipedia.org/wiki/Natural_sort_order) if desired.

##### Queue
A queue maintains a sequence of items that are added to and removed from the queue using "first in,
first out" (aka [FIFO](https://en.wikipedia.org/wiki/Queue_(abstract_data_type))) semantics. It
behaves like a line of people waiting to be served.  The first person in line is served first.

##### Range
A range is a collection that is derived from the items in another collection. The range specifies
the first and last items from the collection to be included in the range. The collection may be
an explicit collection of items or an implicit collection like the integers (e.g. `2..5`) or
alphabetic characters (e.g. `k..t`).

##### Set
A set maintains an ordered sequence of items that are automatically placed in their
[natural order](https://en.wikipedia.org/wiki/Natural_sort_order) by the set. A set does not allow
duplicate items to be added.

##### Stack
A stack maintains a sequence of items that are added to and removed from the stack using "last in,
first out" (aka [LIFO](https://en.wikipedia.org/wiki/Stack_(abstract_data_type))) semantics. It
behaves like a dish stack in a cafeteria where all dishes are added and removed from the top of
the stack.

##### Tree
A tree maintains a sequence of subtrees where each subtree may be an arbitrary type. Trees are
used extensively in the Bali Component Framework™ to model the procedural aspects of the Bali
Document Notation™.

### Structure Classes

##### Association
An association maintains a binding between a key component and a value component. It is used by
the catalog collection as its item type.

### Utility Classes

##### Iterator
An iterator, not surprisingly, is used to iterate over the items in a collection. It can move
forward or backwards through the items. The iterator is positioned in the _slots_ between items
starting with the slot before the first item and ending in the slot after the last item. From a
specific slot it can either retrieve the next item or the previous item. After retrieving the item
the iterator moves to the next (or previous) slot.

##### Comparator
A comparator is used to compare two components (often items in a collection) to determine their
ordering. A function implementing a comparison algorithm may be specified when creating the
comparator. The default comparison algorithm determines the
[natural ordering](https://en.wikipedia.org/wiki/Natural_sort_order) of the two components.

##### Sorter
A sorter implements a specific sorting algorithm that can be used to sort a _sortable_ collection
like a list or catalog. The sorting algorithm used by the Bali Component Framework™ is a
[merge sort](https://en.wikipedia.org/wiki/Merge_sort).
