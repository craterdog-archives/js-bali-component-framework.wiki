![Components](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/components.png)

_**WARNING:**_
_This project is still in its early stages and the classes and interfaces to the classes are likely to change._

### Overview
This project provides the foundation for the [_Bali Cloud Environment™_](https://github.com/craterdog-bali/bali-project-documentation/wiki). It defines a framework of JavaScript classes designed to run in both the cloud on NodeJS servers and in your browser. It also defines the [_Bali Document Notation™_](https://github.com/craterdog-bali/bali-project-documentation/wiki/The-Bali-Reference-Guide:-Part-I) which allows your browser to communicate with the cloud services similar to the way _JSON_ based web services work.

The Bali Component Framework™ is like JavaScript on steroids. It supports a much richer set of primitive types (13 in all) and collection types (6 in all) than JavaScript's five total types. It also provides powerful higher-level programming constructs that integrate directly with the _Bali Cloud Environment™_.

Everything in this framework is a Bali component and inherits from the [`bali.Component`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Component.js) class. Each component can be formatted as a portable document containing [Bali Document Notation™](https://github.com/craterdog-bali/bali-project-documentation/wiki/The-Bali-Reference-Guide:-Part-I) which is like _JSON_ on steroids. Similarly, a string containing Bali Document Notation™ can be parsed back into its corresponding Bali components.

This project provides all of the JavaScript/NodeJS modules that are required to work with Bali components and Bali Document Notation™ strings.

### Example Document
To whet your appetite here is a short example Bali document showing some of the capabilities of the Bali Document Notation™:
```
[
    $transactionId: #LYZ6PJ9GBABSF18MQMBSJDV7KAPV4MS7
    $timestamp: <2017-12-30T17:38:35.726>($city: "Madrid", $country: "Spain")
    $consumer: [
        $accountId: #SFNYCS6WTNCAVQ43DDS9HQJQX2A1XAPZ
        $email: <jane.smith@gmail.com>
    ]
    $merchant: [
        $accountId: #GYR0D0N7D7RGLAMM50TA7YYP9TRCYFF0
        $name: "Cool Deals R Us"
    ]
    $items: [
        [
            $name: "Hover Board"
            $version: v2.65
            $quantity: 1
            $price: 142.00($USD)
        ]
        [
            $name: "Hover Battery Packs"
            $version: v15.3.7
            $quantity: 2
            $price: 16.00($USD)
        ]
    ]
    $tax: 10.77($EUR)
    $total: 184.77($EUR)
]
```

The document itself is fairly straight forward. It captures the information associated with a payment from a consumer to a merchant. The example is overly simple but it should give you the gist of the power behind the Bali Component Framework™ and its associated Bali Document Notation™.

## Framework Classes
Each of the structures and attributes within the document maps to a Bali component class within the Bali Component Framework™. The classes are grouped by type. The Click on each of the following links for details about specific types of classes within the framework:
 * [Abstractions](Abstractions)
   * [`bali.Component`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Component.js)
   * [`bali.Visitor`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Visitor.js)
   * [`bali.Element`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Element.js)
   * [`bali.Composite`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Composite.js)
   * [`bali.Collection`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Collection.js)
 * [Elements](Elements)
   * [`bali.Angle`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Angle.js)
   * [`bali.Binary`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Binary.js)
   * [`bali.Complex`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Complex.js)
   * [`bali.Duration`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Duration.js)
   * [`bali.Moment`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Moment.js)
   * [`bali.Percent`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Percent.js)
   * [`bali.Probability`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Probability.js)
   * [`bali.Reference`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Reference.js)
   * [`bali.Symbol`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Symbol.js)
   * [`bali.Tag`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Tag.js)
   * [`bali.Template`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Template.js)
   * [`bali.Text`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Text.js)
   * [`bali.Version`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/elements/Version.js)
 * [Composites](Composites)
   * [`bali.Association`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/composites/Association.js)
   * [`bali.Block`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/composites/Block.js)
   * [`bali.Parameters`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/composites/Parameters.js)
   * [`bali.Procedure`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/composites/Procedure.js)
   * [`bali.Source`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/composites/Source.js)
 * [Collections](Collections)
   * [`bali.Catalog`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/Catalog.js)
   * [`bali.List`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/List.js)
   * [`bali.Range`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/Range.js)
   * [`bali.Set`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/Set.js)
   * [`bali.Stack`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/collections/Stack.js)
   * [`bali.Tree`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/composites/Tree.js)
 * [Utilities](Utilities)
   * [`bali.Comparator`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/utilities/Comparator.js)
   * [`bali.Formatter`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/utilities/Formatter.js)
   * [`bali.Iterator`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/utilities/Iterator.js)
   * [`bali.Parser`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/utilities/Parser.js)
   * [`bali.Sorter`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/utilities/Sorter.js)
