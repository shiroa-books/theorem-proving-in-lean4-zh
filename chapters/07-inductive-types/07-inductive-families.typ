#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "7.7. 归纳族")

#metadata(none) <inductive-families>

我们几乎已经描述完了 Lean 接受的所有归纳定义。到目前为止，你已经看到 Lean 允许你引入具有任意数量递归构造子的归纳类型。 事实上，单个归纳定义可以引入一个索引的归纳类型 _族_，我们现在将描述这种方式。

归纳族是由以下形式的同时归纳定义的索引类型族：

```
inductive foo : ... → Sort u where
  | constructor₁ : ... → foo ...
  | constructor₂ : ... → foo ...
  ...
  | constructorₙ : ... → foo ...
```

注意，`cons` 构造子接收 `Vect α n` 的一个元素，并返回 `Vect α (n + 1)` 的一个元素，从而使用家族中的一个成员的元素来构建另一个成员的元素。

一个更奇特的例子是由 Lean 中相等类型的定义：

对于每个固定的 `α : Sort u` 和 `a : α`，这个定义构造了一个类型族 `Eq a x
`，由 `x : α` 索引。 值得注意的是，只有一个构造子 `refl`，它是 `Eq a a` 的一个元素。 直观地说，构造 `Eq a x
` 的证明的唯一方法是使用自反性，即在 `x
` 为 `a
` 的情况下。 请注意，`Eq a a
` 是类型族 `Eq a x
` 中唯一有居留元的类型。Lean 生成的消去原理如下：

```lean
universe u v
```

一个显著的事实是，所有关于相等的基本公理都来自构造子 `refl` 和消去器 `Eq.rec`。 然而，相等的定义是不典型的，参见 #cross-link("/chapters/07-inductive-types/08-axiomatic-details.typ")[公理化细节] 一节的讨论。

递归器 `Eq.rec` 也被用来定义代换：

你也可以使用 `match` 定义 `subst`。

实际上，Lean 使用基于生成的辅助函数（如 `Eq.casesOn` 和 `Eq.ndrec`）的定义来编译 `match` 表达式， 而这些辅助函数本身是使用 `Eq.rec` 定义的。

```lean
set_option pp.all true
#print subst.match_1_1
```

使用递归器或 `match` 处理 `h₁ : a = b`，我们可以假设 `a` 和 `b` 是相同的， 在这种情况下，`p b` 和 `p a` 是相同的。

证明 `Eq` 是对称的和传递的并不难。 在下面的例子中，我们证明 `symm`，并将定理 `trans` 和 `congr`（同余）留作练习。

在类型论文献中，有对归纳定义的进一步推广，例如，_归纳-递归（induction-recursion）_ 和 _归纳-归纳（induction-induction）_ 的原则。这些 Lean 并不支持。
