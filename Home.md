![Components](https://raw.githubusercontent.com/craterdog-bali/js-bali-component-framework/master/docs/images/components.png)

## Overview
This project provides the foundation for the _Bali Cloud Environment™_. It contains a framework of JavaScript classes designed to run in both the cloud on NodeJS servers and in your browser. It defines the _Bali Document Notation™_ which allows your browser to communicate with the cloud services similar to the way _JSON_ based web services work. For the latest documentation on this project click [here](https://github.com/craterdog-bali/js-bali-component-framework/wiki).

_WARNING_
_This project is still in its early stages and the classes and interfaces to the classes are likely to change. Nevertheless, the project in its current state should work well as a better JSON solution for capturing information and rendering it in a human and computer readable way. A compiler for the procedural aspects of the Bali Document Notation™ and the full Bali Cloud Environment™ should be available sometime in 2019._

## Project Description
This project contains a JavaScript/NodeJS based implementation of the _Bali Component Framework™_. The framework is like JSON on steroids. It supports a much richer set of primitive types (13 in all) and collection types (6 in all) than JSON's five total types. It also provides powerful high-level programming constructs that integrate directly with the _Bali Cloud Environment™_. Everything in this framework is a Bali component and inherits from the [`bali.Component`](https://github.com/craterdog-bali/js-bali-component-framework/blob/master/src/abstractions/Component.js) class. Each component can be turned into a portable document format called the [Bali Document Notation™](https://github.com/craterdog-bali/bali-project-documentation/wiki/The-Bali-Reference-Guide:-Part-I). Similarly, a string containing Bali Document Notation™ can be parsed into its corresponding Bali components. This project provides all of the JavaScript/NodeJS modules that are required to work with Bali components and Bali Document Notation™ strings.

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

The document itself is fairly straight forward. It captures the information associated with a payment from a consumer to a merchant. The example is overly simple but should give you the gist of the power behind the Bali Component Framework™.

## Component Types
Each of the structures and attributes within the document maps to a Bali component type within the Bali Component Framework™. Click on each of the following links for details about specific types within the framework:
 * [Bali Components](#components)
 * [Bali Elements](#elements)
 * [Bali Collections](#collections)

## Getting Started
To install this NodeJS package and get started using it do the following:
```
npm install bali-component-framework
```
