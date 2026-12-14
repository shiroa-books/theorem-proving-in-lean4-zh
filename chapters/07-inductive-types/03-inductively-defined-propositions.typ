#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "7.3. 归纳定义的命题")

#metadata(none) <inductively-defined-propositions>

归纳定义的类型可以存在于任何类型宇宙中，包括最底层的 `Prop
`。事实上，这正是逻辑连接词的定义方式。

你应该思考这些是如何产生你已经看到的引入和消去规则的。有一些规则管理归纳类型的消去器可以消去 _到_ 什么， 也就是说，什么样的类型可以是递归器的目标。粗略地说，`Prop
` 中归纳类型的特征是，人们只能消去到 `Prop
` 中的其他类型。 这与如果 `p : Prop`，则元素 `hp : p` 不携带数据的理解是一致的。 然而，这个规则有一个小的例外，我们将在下面的 #cross-link("/chapters/07-inductive-types/07-inductive-families.typ")[归纳族] 中讨论。

甚至存在量词也是归纳定义的：

请记住，符号 `∃ x : α, p
` 是 `Exists (fun x : α => p)
` 的语法糖。

`False
`、`True
`、`And
` 和 `Or
` 的定义与 `Empty
`、`Unit
`、 `Prod
` 和 `Sum
` 的定义完全类似。区别在于第一组产生 `Prop
` 的元素， 而第二组产生某个 `u` 的 `Type u
` 的元素。类似地，`∃ x : α, p` 是 `Σ x : α, β
` 的 `Prop
` 值变体。

这里适合提及另一种归纳类型，记作 `{x : α // p}
`，它是 `∃ x : α, p
` 和 `Σ x : α, β
` 的一种混合体。

事实上，在 Lean 中，`Subtype` 是使用 structure 命令定义的：

符号 `{x : α // p x}
` 是 `Subtype (fun x : α => p x)
` 的语法糖。 它模仿了集合论中的子集符号：其思想是 `{x : α // p x}` 表示 `α` 中具有属性 `p` 的元素集合。
