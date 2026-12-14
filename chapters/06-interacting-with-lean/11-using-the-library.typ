#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "6.11. 使用库")

#metadata(none) <using-the-library>

为了有效地使用 Lean，你将不可避免地需要使用库中的定义和定理。 回想一下，文件开头的 `import` 命令会从其他文件中导入之前编译的结果，而且导入是传递的； 如果你导入了 `Foo`，`Foo` 又导入了 `Bar`，那么 `Bar` 的定义和定理也可以被你利用。 但是打开一个命名空间的行为，提供了更短的名字，并没有延续下去。在每个文件中，你需要打开你想使用的命名空间。

一般来说，你必须熟悉库和它的内容，这样你就知道有哪些定理、定义、符号和资源可供你使用。 下面我们将看到 Lean 的编辑器模式也可以帮助你找到你需要的东西，但直接研究库的内容往往是不可避免的。 Lean 的标准库在 GitHub 上：

- #link("https://github.com/leanprover/lean4/tree/master/src/Init")[https://github.com/leanprover/lean4/tree/master/src/Init]
- #link("https://github.com/leanprover/lean4/tree/master/src/Std")[https://github.com/leanprover/lean4/tree/master/src/Std]

你可以使用 GitHub 的浏览器界面查看这些目录和文件的内容。如果你在自己的电脑上安装了 Lean， 你可以在 `lean` 文件夹中找到这个库，用你的文件管理器探索它。每个文件顶部的注释标题提供了额外的信息。

Lean 库的开发者遵循一般的命名准则，以便于猜测你所需要的定理的名称， 或者在支持 Lean 模式的编辑器中用 Tab 自动补全来找到它，这将在下一节讨论。 标识符一般是 `camelCase`，而类型是 `CamelCase`。 对于定理的名称，我们依靠描述性的名称，其中不同的组成部分用 `_` 分开。 通常情况下，定理的名称只是描述结论：

请记住，Lean 中的标识符可以组织成层次化的命名空间。 例如，命名空间 `Nat` 中名为 `le_of_succ_le_succ
` 的定理的全名是 `Nat.le_of_succ_le_succ
`， 但是通过命令 `open`` Nat` 可以使用更短的名称（对于未标记为 `protected` 的名称）。 我们将在 #cross-link("/chapters/07-inductive-types.typ")[归纳类型] 和 #cross-link("/chapters/09-structures-and-records.typ")[结构体和记录] 章节中看到， 在 Lean 中定义结构体和归纳数据类型会生成相关的操作，这些操作存储在与定义类型同名的命名空间中。 例如，乘积类型带有以下操作：

第一个用于构造对，而接下来的两个 `Prod.fst` 和 `Prod.snd` 投影这两个元素。 最后一个 `Prod.rec` 提供了另一种机制，用于根据两个分量上的函数定义乘积上的函数。 像 `Prod.rec` 这样的名称是 _受保护的（protected）_，这意味着即使打开了 `Prod` 命名空间，也必须使用全名。

根据命题即类型对应关系，逻辑连接词也是归纳类型的实例，因此我们也倾向于对它们使用点符号：
