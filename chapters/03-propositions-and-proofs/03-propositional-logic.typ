#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "3.3. 命题逻辑")

#metadata(none) <propositional-logic>

Lean 定义了所有标准的逻辑连接词和符号。命题连接词具有以下符号：

#table(
  columns: 4,
  table.header([ASCII], [Unicode], [编辑器快捷键], [定义]),
  [`True
`],
  [],
  [],
  [`True
`],
  [`False
`],
  [],
  [],
  [`False
`],
  [`Not
`],
  [`¬`],
  [`\not`, `\neg`],
  [`Not
`],
  [`/\`],
  [`∧`],
  [`\and`],
  [`And
`],
  [`\/`],
  [`∨`],
  [`\or`],
  [`Or
`],
  [`->`],
  [`→`],
  [`\to`, `\r`, `\imp`],
  [],
  [`<->`],
  [`↔`],
  [`\iff`, `\lr`],
  [`Iff
`],
)

它们都取 `Prop
` 中的值。

运算顺序如下：一元否定 `¬` 结合力最强，然后是 `∧`，然后是 `∨`，然后是 `→`，最后是 `↔`。例如，`a ∧ b → c ∨ d ∧ e
` 意味着 `(a ∧ b) → (c ∨ (d ∧ e))
`。请记住，`→` 是右结合的（现在参数是 `Prop
` 的元素，而不是其他 `Type
`，这一点没有改变），其他二元连接词也是如此。因此，如果我们有 `p q r : Prop`，表达式 `p → q → r
` 读作“如果 `p
`，那么如果 `q
`，那么 `r
`。”这只是 `p ∧ q → r
` 的“柯里化”形式。

在上一章中，我们观察到 lambda 抽象可以被视为 `→` 的“引入规则”。在当前的设置中，它展示了如何“引入”或建立蕴涵。应用可以被视为“消去规则”，展示了如何在证明中“消去”或使用蕴涵。其他命题连接词在 Lean 的库中定义，并自动导入。每个连接词都有其规范的引入和消去规则。

== 合取 <conjunction>

表达式 `And.intro h1 h2
` 是 `p ∧ q
` 的证明，它使用了 `h1 : p` 和 `h2 : q` 的证明。通常把 `And.intro
` 称为*合取引入*规则。下面的例子我们使用 `And.intro
` 来创建 `p → q → p ∧ q
` 的证明。

`example` 命令声明了一个没有名字也不会永久保存的定理。本质上，它只是检查给定项是否具有指定的类型。它便于说明，我们将经常使用它。

表达式 `And.left h
` 从证明 `h : p ∧ q` 创建 `p
` 的证明。类似地，`And.right h
` 是 `q
` 的证明。它们常被称为左和右 _与消去（and-elimination）_ 规则。

我们现在可以用以下证明项证明 `p ∧ q → q ∧ p
`。

请注意，与引入和与消去类似于笛卡尔积的配对和投影操作。区别在于，给定 `hp : p` 和 `hq : q`，`And.intro hp hq
` 具有类型 `p ∧ q : Prop
`，而给定 `a : α` 和 `b : β`，`Prod.mk a b
` 具有类型 `α × β : Type
`。`Prod
` 不能用于 `Prop
`，`And
` 不能用于 `Type
`。`∧` 和 `×` 之间的相似性是 Curry-Howard 同构 的另一个实例，但与蕴涵和函数空间构造子不同，`∧` 和 `×` 在 Lean 中是分开处理的。然而，通过类比，我们刚刚构造的证明类似于交换一对中的元素的函数。

我们将在 #cross-link("/chapters/09-structures-and-records.typ")[结构体和记录] 中看到，Lean 中的某些类型是 _结构体（structures）_，也就是说，该类型是用单个规范的 _构造子（constructor）_ 定义的，该构造子从一系列合适的参数构建该类型的一个元素。对于每个 `p q : Prop`，`p ∧ q
` 就是一个例子：构造一个元素的规范方法是将 `And.intro
` 应用于合适的参数 `hp : p` 和 `hq : q`。Lean 允许我们在这种情况下使用 _匿名构造子（anonymous constructor）_ 表示法 `⟨arg1, arg2, ...⟩`，当相关类型是归纳类型并可以从上下文推断时。特别地，我们经常可以写 `⟨hp, hq⟩
` 而不是 `And.intro hp hq
`：

这些尖括号分别通过输入 `\<` 和 `\>` 获得。

Lean 提供了另一个有用的语法小工具。给定一个归纳类型 `Foo
` 的表达式 `e
`（可能应用于一些参数），符号 `e.bar
` 是 `Foo.bar e
` 的简写。这为访问函数提供了一种方便的方式，而无需打开命名空间。例如，以下两个表达式的意思是相同的：

因此，给定 `h : p ∧ q`，我们可以写 `h.left
` 来表示 `And.left h
`，用 `h.right
` 来表示 `And.right h
`。因此我们可以方便地将上面的示例证明重写如下：

简洁和晦涩之间只有一线之隔，以这种方式省略信息有时会使证明更难阅读。但对于像上面这样直截了当的构造，当 `h` 的类型和构造的目标很显著时，这种表示法是干净有效的。

迭代像“And”这样的构造是很常见的。Lean 还允许你展平右结合的嵌套构造子，因此这两个证明是等价的：

这也通常很有用。

== 析取 <disjunction>

表达式 `Or.intro_left q hp
` 从证明 `hp : p` 创建 `p ∨ q
` 的证明。类似地，`Or.intro_right p hq
` 使用证明 `hq : q` 创建 `p ∨ q
` 的证明。这些是左和右 _或引入（or-introduction）_ 规则。

_或消去（or-elimination）_ 规则稍微复杂一些。其思想是，我们可以通过证明 `r
` 从 `p
` 推出以及 `r
` 从 `q
` 推出，来从 `p ∨ q
` 证明 `r
`。换句话说，这是一个分情况证明。在表达式 `Or.elim hpq hpr hqr
` 中，`Or.elim
` 接受三个参数：`hpq : p ∨ q`、`hpr : p → r` 和 `hqr : q → r`，并产生 `r
` 的证明。在以下示例中，我们使用 `Or.elim
` 来证明 `p ∨ q → q ∨ p
`。

在大多数情况下，`Or.intro_right
` 和 `Or.intro_left
` 的第一个参数可以由 Lean 自动推断出来。因此，Lean 提供了 `Or.inr
` 和 `Or.inl
`，它们可以被视为 `Or.intro_right _
` 和 `Or.intro_left _
` 的简写。因此，上面的证明项可以写得更简洁：

请注意，完整表达式中有足够的信息供 Lean 推断 `hp` 和 `hq` 的类型。但是，在较长版本中使用类型注释可以使证明更具可读性，并有助于捕获和调试错误。

因为 `Or
` 有两个构造子，所以我们不能使用匿名构造子表示法。但我们仍然可以写 `h.elim
` 而不是 `Or.elim h
`：

再一次，你应该判断这些缩写是增强还是降低了可读性。

== 否定与假 <negation-and-falsity>

否定 `¬p
` 实际上定义为 `p → False
`，所以我们通过从 `p
` 导出一个矛盾来获得 `¬p
`。类似地，表达式 `hnp hp
` 从 `hp : p` 和 `hnp : ¬p` 产生一个 `False
` 的证明。下一个例子使用这两个规则来产生 `(p → q) → ¬q → ¬p
` 的证明。（符号 `¬` 通过输入 `\not` 或 `\neg` 产生。）

连接词 `False
` 只有一个消去规则 `False.elim
`，它表达了一个事实，即任何事物都可以从矛盾中推出。这个规则有时被称为 _ex falso_（_ex falso sequitur quodlibet_ 的缩写），或 _爆炸原理（principle of explosion）_。

从虚假中推出的任意事实 `q
` 是 `False.elim
` 中的隐式参数，并且会自动推断出来。这种从矛盾假设中推导出任意事实的模式非常常见，并由 `absurd
` 表示。

例如，这里是 `¬p → q → (q → p) → r
` 的证明：

顺便说一句，就像 `False
` 只有一个消去规则一样，`True
` 只有一个引入规则 `True.intro : True
`。换句话说，`True
` 仅仅是真的，并且有一个规范的证明 `True.intro
`。

== 逻辑等价 <logical-equivalence>

表达式 `Iff.intro h1 h2
` 从 `h1 : p → q` 和 `h2 : q → p` 产生 `p ↔ q
` 的证明。表达式 `Iff.mp h
` 从 `h : p ↔ q` 产生 `p → q
` 的证明。类似地，`Iff.mpr h
` 从 `h : p ↔ q` 产生 `q → p
` 的证明。这是 `p ∧ q ↔ q ∧ p
` 的证明：

我们可以使用匿名构造子表示法从前向和后向的证明构造 `p ↔ q
` 的证明，我们也可以对 `mp` 和 `mpr` 使用 `.` 表示法。因此，前面的示例可以简洁地写成如下形式：
