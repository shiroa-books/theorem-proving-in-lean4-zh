#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "12.3. 函数外延性")

#metadata(none) <function-extensionality>

Similar to propositional extensionality, function extensionality asserts that any two functions of type `(x : α) → β x` that agree on all their inputs are equal:

与命题外延性类似，函数外延性断言任何两个类型为 `(x : α) → β x` 的函数，如果它们在所有输入上都一致，那么它们就是相等的：

从经典的集合论角度来看，这正是两个函数相等的确切含义。 它被称作函数的“外延性（Extensional）”视角。然而，从构造主义的角度来看， 有时把函数看作算法，或者以某种明确的方式给出的计算机程序要更加自然。 肯定存在这样的情况：两个计算机程序对每个输入都计算出相同的答案， 尽管它们在语法上非常不同。与此类似，你可能想要维护一种函数的视角， 它不会强迫你将具有相同输入/输出行为的两个函数认定为同样的。 这被称为函数的“内涵（Intensional）”视角。

实际上，函数外延性来自于商的存在，我们将在下一节中进行描述。 因此，在 Lean 标准库中，`funext` 通过#link("https://github.com/leanprover/lean4/blob/master/src/Init/Core.lean")[商的构造来证明]。

Suppose that for `α : Type u` we define the `Set ``α`` := α → Prop` to denote the type of subsets of `α`, essentially identifying subsets with predicates. By combining `funext` and `propext`, we obtain an extensional theory of such sets:

```lean
namespace Set

end Set
```

假设对于 `α : Type u`，我们定义 `Set ``α`` := α → Prop` 来表达 `α` 子集的类型， 本质上是用谓词来表示子集。通过组合 `funext` 和 `propext`， 我们得到了一个这样的集合的外延性理论：

然后我们可以继续定义空集和集合交集，例如，并证明集合恒等式：

以下是函数外延性如何阻碍 Lean 内核中计算的示例：

```lean
-- evaluates to 0
#eval val
-- 0
```

首先，我们使用函数外延性证明两个函数 `f` 和 `g` 相等， 然后我们通过在类型中将 `f` 替换为 `g` 来转换类型为 `Nat
` 的 `0`。 当然，这种转换是空洞的，因为 `Nat
` 不依赖于 `f`。但这足以造成破坏： 在系统的计算规则下，我们现在有一个 `Nat
` 的封闭项，它不会归约为一个数值。 在这种情况下，我们可能会试图将表达式归约为 `0
`。但在非平凡的例子中， 消除转换会改变项的类型，这可能会使周围的表达式类型不正确。 然而，虚拟机在将表达式求值为 `0
` 方面没有任何问题。 这是一个类似的人为示例，展示了 `propext
` 如何造成阻碍：

```lean
-- evaluates to 0
#eval val
-- 0
```

当前的研究项目，包括_观察类型论（Observational Type Theory）_和_立方类型论（Cubical Type Theory）_的工作， 旨在以允许涉及函数外延性、商等的转换进行归约的方式扩展类型论。 但解决方案并不那么明确，Lean 的底层演算规则也不支持这种归约。

然而，从某种意义上说，转换并不会改变表达式的含义。相反，它是一种推理表达式类型的机制。 给定适当的语义，以保留其含义的方式归约项是有意义的，忽略使归约类型正确所需的中间簿记。 在这种情况下，在 `Prop
` 中添加新公理并不重要；通过证明无关性， `Prop
` 中的表达式不携带任何信息，并且可以被归约过程安全地忽略。
