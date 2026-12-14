#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "8.5. 良基递归和归纳")

#metadata(none) <well-founded-recursion-and-induction>

当无法使用结构递归时，我们可以使用良基递归来证明终止。 我们需要一个良基关系，以及一个证明，证明每个递归应用相对于该关系都是递减的。 依赖类型理论足够强大，可以编码和证明良基递归。让我们从理解其工作原理所需的逻辑背景开始。

Lean 的标准库定义了两个谓词 `Acc r a
` 和 `WellFounded r
`，其中 `r
` 是类型 `α
` 上的二元关系， `a
` 是类型 `α
` 的元素。

第一个 `Acc` 是一个归纳定义的谓词。根据其定义，`Acc r x` 等价于 `∀ y, r y x → Acc r y`。 如果你认为 `r y x` 表示一种顺序关系 `y ≺ x`，那么 `Acc r x` 表示 `x` 是从下方可访问的， 即它的所有前驱都是可访问的。特别是，如果 `x` 没有前驱，它是可访问的。给定任何类型 `α`， 我们应该能够递归地为 `α` 的每个可访问元素赋值，方法是首先为其所有前驱赋值。

关于 `r` 是良基的陈述，记为 `WellFounded r`，正是该类型的每个元素都是可访问的陈述。 根据上述考虑，如果 `r` 是类型 `α` 上的良基关系，我们应该在 `α` 上有一个关于关系 `r` 的良基递归原理。 确实，我们有：标准库定义了 `WellFounded.fix`，它正是用于此目的。

这里有很多角色，但我们已经看到了第一块：类型 `α`，关系 `r`，以及假设 `h`，即 `r` 是良基的。 变量 `C` 代表递归定义的动机：对于每个元素 `x : α`，我们想要构造一个 `C x` 的元素。 函数 `F` 提供了这样做的归纳配方：它告诉我们如何构造一个元素 `C x`，给定 `x` 的每个前驱 `y` 的 `C y` 元素。

注意，`WellFounded.fix` 同样可以作为归纳原理。它说如果 `≺` 是良基的，并且你想证明 `∀ x, C x
`， 只要证明对于任意 `x
`，如果我们有 `∀ y, r y x → C y
`，那么我们有 `C x
` 就足够了。

在上面的例子中，我们使用修饰符 `noncomputable`，因为代码生成器目前不支持 `WellFounded.fix`。 函数 `WellFounded.fix` 是 Lean 用来证明函数终止的另一个工具。

Lean 知道自然数上的通常顺序 `<` 是良基的。它还知道许多从其他良基顺序构造新良基顺序的方法，例如使用字典序。

这本质上是标准库中自然数除法的定义。

```lean
open Nat
```

详译器（Elaborator）可以使这样的定义更加方便。它接受下列内容：

当 Lean 遇到递归定义时，它首先尝试结构递归，失败时才返回到良基递归。Lean 使用 `decreasing_tactic` 来显示递归应用会越来越小。 上面例子中的辅助命题 `x - y < x` 应该被视为这种策略的提示。

`div` 的定义公式不具有定义性，但我们可以使用 `unfold` 策略展开 `div`。 我们使用 #cross-link("/chapters/11-conv.typ")[`conv`] 来选择要展开的 `div` 应用。

下面的示例与此类似：它将任何自然数转换为二进制表达式，表示为 0 和 1 的列表。我们必须提供递归调用正在递减的证据， 我们在这里用 `sorry` 来做。`sorry` 并不会阻止解释器成功地对函数求值， 但是当一个项包含 `sorry` 时，必须使用 `#eval!` 而不是 `#eval`。

最后一个例子，我们观察到 Ackermann 函数可以直接定义，因为它可以被自然数上字典序的良基性证明。 `termination_by` 子句指示 Lean 使用字典序。这个子句实际上是将函数参数映射到类型为 `Nat × Nat
` 的元素。 然后，Lean 使用类型类解析来合成类型为 `WellFoundedRelation (Nat × Nat)
` 的元素。

在许多情况下，Lean 可以自动确定适当的字典序。Ackermann 函数就是这样一种情况，因此 `termination_by` 子句是可选的：

注意，在上面的例子中使用了字典序，因为实例 `WellFoundedRelation (α × β)
` 使用了字典序。Lean 还定义了实例

在下面的例子中，我们通过显示 `as.size - i` 在递归应用中是递减的来证明它会终止。

注意，辅助函数 `go` 在这个例子中是递归的，但 `takeWhile` 不是。 Lean 再次可以自动识别这种模式，因此 `termination_by` 子句是不必要的：

默认情况下，Lean 使用 `decreasing_tactic` 来证明递归应用正在递减。修饰词 `decreasing_by` 允许我们提供自己的策略。这里有一个例子。

注意 `decreasing_by` 不是 `termination_by` 的替代品，它们是互补的。`termination_by` 用于指定良基关系， 而 `decreasing_by` 用于提供我们自己的策略来显示递归应用正在递减。在下面的例子中，我们同时使用了它们。

我们可以使用 `decreasing_by sorry` 来指示 Lean “相信”我们函数会终止。

回想一下，使用 `sorry` 等同于使用一个新的公理，应该避免。在下面的例子中，我们使用 `sorry` 来证明 `False`。 命令 `#print axioms unsound` 显示 `unsound` 依赖于用于实现 `sorry` 的不安全公理 `sorryAx
`。

```lean
-- `unsound 0` is a proof of `False`

#print axioms unsound
-- 'unsound' depends on axioms: [sorryAx]
```

总结：

- 如果没有 `termination_by`，则通过选择一个参数，然后使用类型类解析为该参数的类型合成一个良基关系，从而推导出一个良基关系（如果可能的话）。
- 如果指定了 `termination_by`，它将函数的参数映射到类型 `α
  `，并再次使用类型类解析。回想一下，`β × γ
  ` 的默认实例是基于 `β
  ` 和 `γ
  ` 的良基关系的字典序。
- `Nat
  ` 的默认良基关系实例是 `(· < ·)
  `。
- 默认情况下，策略 `decreasing_tactic` 用于显示递归应用相对于所选良基关系是更小的。如果 `decreasing_tactic` 失败，错误消息将包含剩余的目标 `... |- G`。注意，`decreasing_tactic` 使用 `assumption`。因此，你可以包含一个 `have` 表达式来证明目标 `G
  `。你也可以使用 `decreasing_by` 提供你自己的策略。
