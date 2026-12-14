#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "5.3. 更多策略")

#metadata(none) <more-tactics>

一些额外的策略对于建构和析构命题以及数据很有用。例如，当应用于形式为 `p ∨ q` 的目标时， 你可以使用 `apply Or.inl` 和 `apply Or.inr` 等策略。 反之，`cases` 策略可以用来分解一个析取：

注意，该语法与 `match` 表达式中使用的语法相似。新的子目标可以按任何顺序解决：

你也可以使用一个（非结构化的）`cases`，而不使用 `with`，并为每个备选情况制定一个策略：

（非结构化的）`cases` 在你可以用同一个策略来解决子任务时格外有用：

你也可以使用组合器 `tac1 ``<;>`` tac2`，将 `tac2` 应用于策略 `tac1` 产生的每个子目标：

你可以与 `.` 符号相结合使用非结构化的 `cases` 策略：

`cases` 策略也被用来分解一个合取：

在这个例子中，应用 `cases` 策略后只有一个目标，`h`` : ``p ∧ q` 被一对假设取代， `hp`` : ``p` 和 `hq`` : ``q`：

`constructor` 策略应用了唯一一个合取构造子 `And.intro
`。

有了这些策略，上一节的一个例子可以改写如下：

你将在 #cross-link("/chapters/07-inductive-types.typ")[归纳类型] 一章中看到，这些策略是相当通用的。 `cases` 策略可以用来分解递归定义类型的任何元素；`constructor` 总是应用递归定义类型的第一个适用构造子。例如，你可以使用 `cases` 和 `constructor` 与一个存在量词：

在这里，`constructor` 策略将存在性断言的第一个组成部分，即 `x` 的值，保留为隐式的。 它是由一个元变量表示的，这个元变量以后应该被实例化。在前面的例子中，元变量的正确值是由策略 `exact px` 决定的， 因为 `px` 的类型是 `p x`。如果你想明确指定存在量词的存在者，你可以使用 `exists` 策略来代替：

另一个例子：

这些策略既可以用在命题上，也可以用在数据上。在下面的两个例子中，它们被用来定义交换乘法和加法类型组件的函数：

在我们为变量选择的名称之前，它们的定义与有关合取和析取的类似命题的证明是相同的。 `cases` 策略也会对自然数进行逐情况区分：

```lean
open Nat
```

`cases` 策略及其同伴 `induction` 策略将在 #cross-link("/chapters/07-inductive-types/06-tactics-for-inductive-types.typ")[归纳类型的策略] 一节中详述。

`contradiction` 策略搜索当前目标的假设中的矛盾：

你也可以在策略块中使用 `match`：

你可以将 `intro` 与 `match` 结合起来，然后上例就可以如下地写出：
