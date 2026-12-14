#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "6.12. 自动绑定隐式参数")

#metadata(none) <auto-bound-implicit-arguments>

在上一节中，我们展示了隐式参数如何使函数使用起来更方便。 然而，像 `compose` 这样的函数定义起来仍然相当冗长。 请注意，宇宙多态的 `compose` 甚至比之前定义的那个还要冗长。

```lean
universe u v w
```

你可以通过在定义 `compose` 时提供宇宙参数来避免使用 `universe` 命令。

Lean 4 支持一项名为 _自动绑定隐式参数_ 的新功能。它使得像 `compose` 这样的函数编写起来更加方便。 当 Lean 处理声明的头部时，任何未绑定的标识符都会自动添加为隐式参数。有了这个功能，我们可以将 `compose` 写为：

请注意，Lean 使用 `Sort
` 而不是 `Type` 推断出了更通用的类型。

虽然我们喜欢这个功能并在实现 Lean 时广泛使用它，但我们意识到一些用户可能会对此感到不舒服。 因此，你可以使用命令 `set_option autoImplicit false` 禁用它。

```lean
set_option autoImplicit false
```
