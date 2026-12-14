#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "3.6. 命题有效性的例子")

#metadata(none) <examples-of-propositional-validities>

Lean 的标准库包含许多命题逻辑有效陈述的证明，你可以自由地在自己的证明中使用所有这些证明。以下列表包括许多常见的恒等式。

交换律：

+ `p ∧ q ↔ q ∧ p
  `
+ `p ∨ q ↔ q ∨ p
  `

结合律：

+ `(p ∧ q) ∧ r ↔ p ∧ (q ∧ r)
  `
+ `(p ∨ q) ∨ r ↔ p ∨ (q ∨ r)
  `

分配律：

+ `p ∧ (q ∨ r) ↔ (p ∧ q) ∨ (p ∧ r)
  `
+ `p ∨ (q ∧ r) ↔ (p ∨ q) ∧ (p ∨ r)
  `

其他性质：

+ `(p → (q → r)) ↔ (p ∧ q → r)
  `
+ `((p ∨ q) → r) ↔ (p → r) ∧ (q → r)
  `
+ `¬(p ∨ q) ↔ ¬p ∧ ¬q
  `
+ `¬p ∨ ¬q → ¬(p ∧ q)
  `
+ `¬(p ∧ ¬p)
  `
+ `p ∧ ¬q → ¬(p → q)
  `
+ `¬p → (p → q)
  `
+ `(¬p ∨ q) → (p → q)
  `
+ `p ∨ False ↔ p
  `
+ `p ∧ False ↔ False
  `
+ `¬(p ↔ ¬p)
  `
+ `(p → q) → (¬q → ¬p)
  `

这些需要经典推理：

+ `(p → r ∨ s) → ((p → r) ∨ (p → s))
  `
+ `¬(p ∧ q) → ¬p ∨ ¬q
  `
+ `¬(p → q) → p ∧ ¬q
  `
+ `(p → q) → (¬p ∨ q)
  `
+ `(¬q → ¬p) → (p → q)
  `
+ `p ∨ ¬p
  `
+ `(((p → q) → p) → p)
  `

`sorry
` 标识符神奇地产生任何东西的证明，或者提供任何数据类型的对象。当然，作为一种证明方法，它是不可靠的（例如，你可以用它来证明 `False
`）当文件使用或导入依赖于它的定理时，Lean 会产生严重的警告。但它对于增量构建长证明非常有用。从上到下开始编写证明，使用 `sorry
` 填充子证明。确保 Lean 接受带有所有 `sorry
` 的项；如果没有，则说明你需要更正错误。然后回去用实际的证明替换每个 `sorry
`，直到没有剩余。

这里有另一个有用的技巧。你可以使用下划线 `_` 作为占位符，而不是使用 `sorry
`。回想一下，这告诉 Lean 参数是隐式的，应该自动填充。如果 Lean 尝试这样做但失败了，它会返回一条错误消息“don't know how to synthesize placeholder”（不知道如何合成占位符），后面跟着它期望的项的类型，以及上下文中可用的所有对象和假设。换句话说，对于每个未解决的占位符，Lean 报告在该点需要填充的子目标。然后，你可以通过增量填充这些占位符来构造证明。

作为参考，这里有两个取自上面列表的有效性证明示例。

```lean
open Classical
```
