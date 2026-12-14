#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "8.10. 匹配表达式")

#metadata(none) <match-expressions>

Lean 还为许多函数式语言中常见的 `match`-`with` 表达式提供了编译器：

这看起来与普通的模式匹配定义没有太大区别，但重点是 `match` 可以在表达式的任何地方使用，并且可以使用任意参数。

这里有另一个例子：

Lean 在内部使用 `match` 构造来实现系统所有部分的模式匹配。因此，这四个定义具有相同的净效果：

这些变体对于解构命题同样有用：
