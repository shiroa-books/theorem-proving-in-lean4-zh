#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "6.13. 隐式 Lambda")

#metadata(none) <implicit-lambdas>

当表达式的预期类型是等待隐式参数的函数时，阐述器会自动引入相应的 lambda。 例如，`pure` 的类型表明第一个参数是隐式类型 `α`， 但 `ReaderT.pure` 的第一个参数是 reader monad 的上下文类型 `ρ`。 它会自动被 `fun`` {α} => ...` 包围，这允许阐述器正确填充主体中的隐式参数。

用户可以通过使用 `@` 或编写带有 `{}` 或 `[]` 绑定器注释的 lambda 表达式来禁用隐式 lambda 功能。 这里有几个例子：
