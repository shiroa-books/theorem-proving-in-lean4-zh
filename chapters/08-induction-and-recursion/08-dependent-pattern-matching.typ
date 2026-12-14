#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "8.8. 依赖模式匹配")

#metadata(none) <dependent-pattern-matching>

我们在 #cross-link("/chapters/08-induction-and-recursion/01-pattern-matching.typ")[模式匹配] 一节中考虑的所有模式匹配示例都可以很容易地使用 `casesOn` 和 `recOn` 编写。 然而，对于像 `Vect α n` 这样的索引归纳族，情况通常并非如此，因为案例拆分会对索引的值施加约束。 如果没有方程编译器，我们需要大量的样板代码来使用递归器定义非常简单的函数，如 `map
`、`zip
` 和 `unzip
`。 为了理解其中的困难，考虑定义一个函数 `tail
` 需要什么，该函数接受一个向量 `v : Vect α (n + 1)` 并删除第一个元素。

首先想到的可能是使用 `Vect.casesOn` 函数：

但是在 `nil` 这种情况下我们应该返回什么值呢？有些奇怪的事情正在发生：如果 `v
` 的类型是 `Vect α (n + 1)
`， 它 _不能_ 是 `nil`，但不清楚如何告诉 `Vect.casesOn` 这一点。

一种解决方案是定义一个辅助函数：

在 `nil` 这种情况下，`m` 被实例化为 `0`，`Nat.noConfusion` 利用了 `0 = n + 1` 不可能发生的事实。 否则，`v` 的形式为 `cons ``a`` ``as`，我们可以简单地返回 `as`， 在将其从长度为 `m` 的向量转换为长度为 `n` 的向量之后。

定义 `tail` 的困难在于维护索引之间的关系。`tailAux` 中的假设 `m = n + 1` 用于传达 `n` 与次要前提关联的索引之间的关系。 此外，`0 = n + 1` 的情况是不可达的，丢弃这种情况的规范方法是使用 `Nat.noConfusion`。

然而，`tail` 函数很容易使用递归方程定义，方程编译器会自动为我们生成所有样板代码。这里有许多类似的例子：

注意，我们可以省略“不可达”情况（如 `head`` ``nil`）的递归方程。索引族的自动生成定义远非直截了当。例如：

`zipWith` 函数比 `tail` 函数更难手动定义。我们鼓励你尝试使用 `Vect.recOn`、`Vect.casesOn` 和 `Vect.noConfusion` 来定义它。
