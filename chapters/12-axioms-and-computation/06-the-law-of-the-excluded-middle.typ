#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "12.6. 排中律")

#metadata(none) <the-law-of-the-excluded-middle>

排中律如下所示：

#link("https://en.wikipedia.org/wiki/Diaconescu%27s_theorem")[迪亚科内斯库定理] 表明 选择公理足以导出排中律。更确切地说，它表明排中律源自于 `Classical.choice
`， `propext
` 和 `funext
`。我们概述了标准库中的证明。

首先，我们导入必要的公理，并定义两个谓词 `U` 和 `V`：

当 `p` 为真时，`Prop
` 的所有元素既在 `U` 中又在 `V` 中。 当 `p` 为假时，`U` 是单元素的 `True`，`V` 是单元素的 `False`。

接下来，我们使用 `choose` 从 `U` 和 `V` 中各选取一个元素：

`U` 和 `V` 都是析取，所以 `u_def` 和 `v_def` 表示四种情况。 在其中一种情况下，`u = True` 且 `v = False`，在所有其他情况下， `p` 为真。因此我们有：

另一方面，若 `p` 为真，则由函数的外延性和命题的外延性，可得 `U` 和 `V` 相等。 根据 `u` 和 `v` 的定义，这蕴含了它们也相等。

将最后两个事实放在一起可以得出期望的结论：

排除中律的推论包括双重否定消除、分情况证明和反证法， 所有这些都在#cross-link("/chapters/03-propositions-and-proofs/05-classical-logic.typ")[经典逻辑一节]中描述。 排除中律和命题外延性律蕴含了命题完备性：

有了选择公理，我们也能得到一个更强的原则，即每个命题都是可判定的。 回想一下 `Decidable
` 可判定性命题集定义如下：

与 `p ∨ ¬ p
` 不同，它只能消去到 `Prop
`，类型 `Decidable p
` 等效于和类型 `Sum p (¬ p)`，它可以消除至任何类型。 这就是编写“if-then-else（若-则-否则）”表达式所需的数据。

作为经典推理的一个示例，我们使用 `choose
` 来证明，若 `f : α → β` 是单射的， 且 `α
` 是可居的，则 `f
` 是左逆的。为了定义左逆 `linv`，我们使用一个依值的 if-then-else 表达式。回忆一下，`if h : c then t else e
` 是 `dite c (fun h : c => t) (fun h : ¬ c => e)
` 的记法。在 `linv` 的定义中， 选择公理使用了两次：首先，为了证明 `(∃ a : α, f a = b)` 是“可判定的”， 需要选择一个 `a`，使得 `f a = b`。请注意，`propDecidable
` 是一个作用域实例， 它通过 `open Classical` 命令激活。我们使用此实例来证明 `if`-`then`-`else` 表达式。 （还可以参阅 #cross-link("/chapters/10-type-classes/08-decidable-propositions.typ")[可判命题一节] 中的讨论）。

```lean
open Classical
```

从经典逻辑的视角来看，`linv` 是一个函数。而从构造性视角来看， 它是不可接受的；由于没有实现这样一种函数的通用方法，因此该构造不具备信息量。
