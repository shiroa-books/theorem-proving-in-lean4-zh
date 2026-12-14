#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "12.5. 选择公理")

#metadata(none) <choice>

为了陈述标准库中定义的最后一个公理，我们需要 `Nonempty` 类型，它的定义如下：

由于 `Nonempty α
` 的类型为 `Prop
`，其构造子包含数据，所以只能消去到 `Prop
`。 事实上，`Nonempty α
` 等价于 `∃ x : α, True
`：

我们的选择公理现在可以简单地表示如下：

给定唯一断言 `h
`，即 `α
` 非空，`choice h
` 神奇地产生了一个 `α
` 的元素。 当然，这阻碍了任何有意义的计算：根据 `Prop
` 的解释，`h
` 根本不包含任何信息， 因而无法找到这样的元素。

这可以在 `Classical` 命名空间中找到，所以定理的全名是 `Classical.choice
`。 选择公理等价于_非限定摹状词（Indefinite Description）_原理，可通过子类型表示如下：

因为依赖于 `choice
`，Lean 不能为 `indefiniteDescription
` 生成可执行代码， 所以要求我们将定义标记为 `noncomputable`。同样在 `Classical` 命名空间中， 函数 `choose
` 和属性 `choose_spec
` 分离了 `indefiniteDescription
` 输出的两个部分：

`choice
` 选择公理也消除了 `Nonempty
` 特性与更加具有构造性的 `Inhabited
` 特性之间的区别。

在下一节中，我们将会看到 `propext
`、`funext
` 和 `choice`， 合起来就构成了排中律以及所有命题的可判定性。使用它们，我们可以加强如下非限定摹状词原理：

假设环境类型 `α` 非空，`strongIndefiniteDescription`` ``p` 产生一个满足 `p` 的元素 `α`（如果存在的话）。该定义的数据部分通常被称为 _希尔伯特 ε 函数_：
