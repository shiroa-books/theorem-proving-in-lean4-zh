#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "7.5. 其他递归数据类型")

#metadata(none) <other-recursive-data-types>

让我们考虑更多归纳定义类型的例子。对于任何类型 `α`，库中定义了 `α` 元素的列表类型 `List α`。

```lean
namespace List

end List
```

`α` 类型的元素列表，要么是空列表 `nil`，要么是一个元素 `h : α`，后面是一个列表 `t : List α`。 第一个元素 `h`，通常被称为列表的“头”，剩余部分 `t`，被称为“尾”。

作为一个练习，请证明以下内容：

还可以尝试定义函数 `length : {α : Type u} → List α → Nat`，返回一个列表的长度，并证明它的行为符合预期（例如，`length (append as bs) = length as + length bs
`）。

另一个例子，我们可以定义二叉树的类型：

事实上，我们甚至可以定义可数多叉树的类型：

```lean
namespace CBTree

end CBTree
```
