<img src="https://craterdog.com/images/CraterDogLogo.png" width="50%">

### Structure Framework
Structure components consist of one or more subcomponents that define attributes of its state.
Unlike elements, the state of a structure component may be modified. In general, an attribute
that is part of a structure component belongs to that component exclusively. When the component
is destroyed, all of its attributes are destroyed as well.

The following UML class diagram shows a high-level view of the structure component types (gray)
and the utility classes (green), and structure classes (blue) with which they interact.
![Structure Framework](docs/images/StructureFramework.jpg)

Abstract type names are _italicized_ whereas concrete type names are not.

### Structure Classes

#### Association
An association maintains a binding between a key component and a value component. It is used by
the catalog collection as its item type.

#### Range
A range `first..last` captures the first and last elements in an implicit or explicit sequence
of elements.  An implicit range of integers can be iterated over using an iterator. Either the
first or last element of the range may be omitted in which case either all elements from the
beginning of the sequence or all elements to the end of the sequence are included respectively.

#### Procedure
A procedure captures the procedural aspects of the Bali Document Notation™ in a tree structure
containing a sequence of statements that may be compiled and executed on the Bali Nebula™
virtual machine.

#### Exception
An exception captures the attributes associated with a run-time exception in a way that it may
be treated as a catalog component. By turning on a debug level greater than `0` all exceptions
will be printed out to the error console.
