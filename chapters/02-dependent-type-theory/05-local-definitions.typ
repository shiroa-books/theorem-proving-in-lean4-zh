#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "2.5. 局部定义")

#metadata(none) <local-definitions>

Lean 还允许你使用 `let` 关键字引入“局部”定义。 表达式 `let a := t1; t2
` 在定义上等于 将 `t2` 中出现的每个 `a` 替换为 `t1` 的结果。

这里，`twice_double x
` 在定义上等于项 `(x + x) * (x + x)
`。

你可以通过链接 `let` 语句来组合多个赋值：

当使用换行符时，可以省略 `;`。

注意，表达式 `let a := t1; t2
` 的含义与 `(fun a => t2) t1
` 的含义非常相似，但两者并不相同。 在第一个表达式中，你应该将 `t2` 中出现的每个 `a` 视为 `t1` 的语法缩写。 在第二个表达式中，`a` 是一个变量，表达式 `fun a => t2` 必须独立于 `a` 的值而有意义。 `let` 构造是一种更强的缩写手段，有些形式为 `let a := t1; t2
` 的表达式不能表示为 `(fun a => t2) t1
`。 作为一个练习，试着理解为什么下面 `foo` 的定义可以通过类型检查，而 `bar` 的定义却不能。

```lean
/-
  def bar := (fun a => fun x : a => x + 2) Nat
-/
```
