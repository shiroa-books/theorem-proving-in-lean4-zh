#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "10. 类型类", is-chapter: true)

#metadata(none) <type-classes>

类型类（Type Class）作为一种原则性方法引入，是为了在函数式编程语言中支持特设多态（Ad-hoc Polymorphism）。 我们首先观察到，如果函数简单地接受特定类型的实现作为参数，然后在其余参数上调用该实现， 则很容易实现特设多态函数（如加法）。例如，假设我们在 Lean 中声明一个结构体来保存加法的实现：

其中方括号表示类型为 `Add α` 的参数是 _实例隐式的_ ， 即，它应该使用类型类解析合成。这个版本的 `add` 是 Haskell 项 `add :: Add a => a -> a -> a` 的 Lean 类比。 同样，我们可以通过以下方式注册实例：

```lean
#eval #[1, 2] + #[3, 4]
-- #[4, 6]
```

请注意，`(· + ·)` 是 Lean 中 `fun x y => x + y
` 的记法。

你可以用 `export` 命令来为 `Inhabited.default
` 创建别名 `default
`。
