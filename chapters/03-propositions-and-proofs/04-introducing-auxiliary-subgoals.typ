#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "3.4. 引入辅助子目标")

#metadata(none) <introducing-auxiliary-subgoals>

这是一个介绍 Lean 提供的另一个帮助构建长证明的工具的好地方，即 `have` 构造，它在证明中引入了一个辅助子目标。这是一个改编自上一节的小例子：

在内部，表达式 `have h : p := s; t
` 产生项 `(fun (h : p) => t) s
`。换句话说，`s
` 是 `p
` 的证明，`t
` 是假设 `h : p` 的情况下所需结论的证明，两者通过 lambda 抽象和应用结合在一起。这个简单的工具在构建长证明时非常有用，因为我们可以使用中间的 `have` 作为通向最终目标的垫脚石。

Lean 还支持一种从目标向后推理的结构化方式，这模仿了普通数学中的“足以证明（suffices to show）”结构。下一个例子只是交换了前一个证明中的最后两行。

写下 `suffices hq : q` 给我们留下了两个目标。首先，我们必须证明它确实足以证明 `q
`，方法是用额外的假设 `hq : q` 证明 `q ∧ p` 的原始目标。最后，我们必须证明 `q`。
