### Composite Framework
The following UML class diagram shows a high-level view of the composite component classes.
![Composite Framework](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/CompositeFramework.png)

The abstract classes are Italicized with a yellow background, the utility classes have a green background, and the concrete composite classes have a blue background. Notice that there is an abstract `bali.Collection` composite class which has concrete subclasses shown with a purple background. The collection classes are covered in more detail [here](Collections).

### Composite Components
The [`bali.Composite`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Composite.js) class provides the foundation for all classes that consist of subcomponents.

### Composite Details
The following UML class diagram shows the details for the main composite classes.
![Bali Composite Details](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/CompositeDetails.png)

