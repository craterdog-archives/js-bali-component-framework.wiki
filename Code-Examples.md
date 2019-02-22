### A Quick Example
The following nodeJS session shows a simple example covering some of the more common components in the _Bali Component Framework™_.
```
const bali = require('bali-component-framework');

const transaction = bali.catalog({
    $transactionId: bali.tag(),  // generate a new unique tag
    $timestamp: bali.moment(),  // now
    $consumer: bali.text('Derk Norton'),
    $merchant: bali.reference('https://www.starbucks.com/'),
    $amount: bali.parse('4.95($USD)')
});

console.log('transaction: ' + transaction);
transaction: [
    $transactionId: #KXTXMM5ZTGNV3DD8FZP4MFMDR8WQBJ6Y
    $timestamp: <2019-02-22T15:20:32.465>
    $consumer: "Derk Norton"
    $merchant: <https://www.starbucks.com/>
    $amount: 4.95($USD)
]

const list = bali.list(transaction.getKeys());

console.log('list: ' + list);
list: [
    $transactionId
    $timestamp
    $consumer
    $merchant
    $amount
]

const set = bali.set(list);  // automatically ordered

console.log('set: ' + set);
set: [
    $amount
    $consumer
    $merchant
    $timestamp
    $transactionId
]($type: $Set)

list.sortItems();

console.log('list: ' + list);
list: [
    $amount
    $consumer
    $merchant
    $timestamp
    $transactionId
]

transaction.sortItems();

console.log('transaction: ' + transaction);
transaction: [
    $amount: 4.95($USD)
    $consumer: "Derk Norton"
    $merchant: <https://www.starbucks.com/>
    $timestamp: <2019-02-22T15:20:32.465>
    $transactionId: #KXTXMM5ZTGNV3DD8FZP4MFMDR8WQBJ6Y
]

transaction.getKeys().isEqualTo(list);
true
```

In a nutshell, we created a `catalog` component that captures the attributes associated with a payment transaction. Then we extracted the keys from the catalog as a `list` component that preserves the order of the keys in the catalog. We used the list to create a `set` component which automatically orders the items in their natural (alphabetical) order. And finally we sorted the items in both the list and the catalog alphabetically and showed that the sorted list is equal to the sorted keys from the catalog.

