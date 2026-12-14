#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "2.2. 类型作为对象")

#metadata(none) <types-as-objects>

Lean 的依值类型论扩展简单类型论的一种方式是，类型本身（像 `Nat
` 和 `Bool
` 这样的实体）是一等公民，也就是说它们本身也是 对象。为了做到这一点，它们中的每一个也必须有一个 类型。

你可以看到上面的每个表达式都是类型为 `Type
` 的对象。你也可以为类型声明新的常量：

正如上面的例子所示，你已经看到了一个类型为 `Type → Type → Type
` 的函数示例，即笛卡尔积 `Prod
`：

这里有另一个例子：给定任意类型 `α`，类型 `List α` 表示类型为 `α` 的元素的列表类型。

既然 Lean 中的每个表达式都有一个类型，那么很自然地会问： `Type
` 本身有什么类型？

```lean
#check Type
-- Type : Type 1
```

你实际上已经遇到了 Lean 类型系统中最微妙的方面之一。 Lean 的底层基础有一个无限的类型层次结构：

```lean
#check Type
-- Type : Type 1
#check Type 1
-- Type 1 : Type 2
#check Type 2
-- Type 2 : Type 3
#check Type 3
-- Type 3 : Type 4
#check Type 4
-- Type 4 : Type 5
```

可以将 `Type 0
` 想象成一个由“小”或“普通”类型组成的宇宙。 `Type 1
` 则是一个更大的类型宇宙，它包含 `Type 0
` 作为一个元素，而 `Type 2
` 是一个更大的类型宇宙， 它包含 `Type 1
` 作为一个元素。这个列表是无限的： 对于每个自然数 `n
` 都有一个 `Type n
`。`Type
` 是 `Type 0
` 的缩写：

```lean
#check Type
-- Type : Type 1
#check Type 0
-- Type : Type 1
```

下表可能有助于具体化所讨论的关系。 沿 x 轴的移动代表宇宙的变化，而沿 y 轴的移动 代表有时被称为“度”的变化。

#table(
  columns: 6,
  table.header([sort], [`Prop
` (`Sort 0
`)], [`Type
` (`Sort 1
`)], [`Type 1
` (`Sort 2
`)], [`Type 2
` (`Sort 3
`)], [...]),
  [type],
  [`True
`],
  [`Bool
`],
  [`Nat -> Type
`],
  [`Type -> Type 1
`],
  [...],
  [term],
  [`True.intro
`],
  [`true
`],
  [`fun n => Fin n
`],
  [`fun (_ : Type) => Type
`],
  [...],
)

然而，有些操作需要在类型宇宙上具有 _多态性_。例如，`List α
` 应该对任何类型 `α
` 都有意义，无论 `α
` 存在于哪个类型宇宙中。这解释了 函数 `List
` 的类型签名：

这里 `u` 是一个遍历类型级别的变量。 `#check` 命令的输出意味着只要 `α
` 具有类型 `Type u
`， `List α
` 也具有类型 `Type u
`。函数 `Prod
` 具有 类似的多态性：

为了定义多态常量，Lean 允许你 使用 `universe` 命令显式声明宇宙变量：

```lean
universe u
```

你可以通过在定义 `F` 时提供宇宙参数来避免使用 `universe` 命令：
