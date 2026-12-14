#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "10.1. 链接实例")

#metadata(none) <chaining-instances>

以类型类推断的层面来看，它并不那么令人印象深刻； 它不过是一种为精细器存储实例列表的机制，用于在查询表中查找。 类型类推断变得强大的原因在于，它能够“链接（Chain）”实例。也就是说， 实例声明本身可以依赖类型类的隐式实例。 这导致类推断递归地通过实例进行链接，并在必要时回溯，就像 Prolog 中的搜索一样。

将它添加到先前的实例声明后，类型类实例就能推导了，例如 `Nat × Bool
` 的默认元素为：

与此类似，我们可以使用合适的常量函数使其居留到类型函数中：

作为练习，请尝试为其他类型定义默认实例，例如 `List
` 和 `Sum
` 类型。
