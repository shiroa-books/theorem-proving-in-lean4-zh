#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "8.4. 局部递归声明")

#metadata(none) <local-recursive-declarations>

你可以使用 `let rec` 关键字定义局部递归声明。

Lean 为每个 `let rec` 创建一个辅助声明。在上面的例子中，它为出现在 `replicate` 中的 `let rec loop` 创建了声明 `replicate.loop`。 注意，Lean 通过将出现在 `let rec` 声明中的任何局部变量添加为附加参数来“闭合”声明。例如，局部变量 `a` 出现在 `let rec loop` 中。

你也可以在策略模式下使用 `let rec`，以及用于创建归纳证明。

你也可以在定义之后使用 `where` 子句引入辅助递归声明。 Lean 将它们转换为 `let rec`。
