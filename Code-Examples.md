### Contents
 * [Common Elements](#common-elements)
   * [Probabilities](#probabilities)
   * [Numbers](#numbers)
   * [Text Strings](#text-strings)
   * [Moments in Time](#moments-in-time)
   * [References](#references)
 * [Less Common Elements](#less-common-elements)
   * [Angles](#angles)
   * [Binary Strings](#binary-strings)
   * [Time Durations](#time-durations)
   * [Patterns](#patterns)
   * [Percentages](#percentages)
   * [Symbols](#symbols)
   * [Unique Tags](#unique-tags)
   * [Version Strings](#version-strings)
 * [Composites](#composites)
   * [Catalogs](#catalogs)
   * [Lists](#lists)
   * [Queues](#queues)
   * [Ranges](#ranges)
   * [Sets](#sets)
   * [Stacks](#stacks)

### Common Elements

#### Probabilities
```
// import the framework module
const bali = require('bali-component-framework');

// constructors
const p1 = bali.Probability.fromLiteral('true');
const p2 = new bali.Probability(1);
const p3 = new bali.Probability(0.75);
const p4 = bali.Probability.fromLiteral('false');
const p5 = bali.Probability.fromLiteral('.25');  // no leading zero for probabilities
const p6 = bali.Probability.not(p3);  // p5 = 1 - 0.75 = 0.25

// conversions
p1.toNumber();  // returns 1
p2.toLiteral();  // returns 'true'
p3.toBoolean();  // returns true since 0.75 >= 0.5
p4.toNumber();  // returns 0
p5.toBoolean();  // returns false since 0.25 < 0.5
p6.toLiteral();  // returns '.25' because probabilities don't have a leading zero

// comparisons
p1.isEqualTo(p2);  // returns true because true is the same as the probability one
p3.comparedTo(p2);  // returns -1 because 0.75 < 1 (true)
p4.comparedTo(p1);  // returns -1 because 0 (false) < 1 (true)
p5.isEqualTo(p6);  // returns true

// weighted coin tosses
bali.Probability.coinToss(p2);  // returns true 100% of the time
bali.Probability.coinToss(p3);  // returns true 75% of the time
bali.Probability.coinToss(p4);  // returns false 100% of the time

// logical operations
bali.Probability.not(p1).isEqualTo(p4);  // returns true since not true = false
bali.Probability.and(p3, p6).toNumber();  // returns 0.75 * 0.25 = 0.19
bali.Probability.sans(p3, p6).toNumber();  // returns 0.75 * (1 - 0.25) = 0.56
bali.Probability.or(p3, p6).toNumber();  // returns 0.75 + 0.25 - 0.75 * 0.25 = 0.81
bali.Probability.xor(p3, p6).toNumber();  // returns 0.75 + 0.25 - 2*(0.75 * 0.25) = 0.62
```

#### Numbers

#### Text Strings

#### Moments in Time

#### References

### Less Common Elements

#### Angles

#### Binary Strings

#### Time Durations

#### Patterns

#### Percentages

#### Symbols

#### Unique Tags

#### Version Strings

### Composites

#### Catalogs

#### Lists

#### Queues

#### Ranges

#### Sets

#### Stacks
