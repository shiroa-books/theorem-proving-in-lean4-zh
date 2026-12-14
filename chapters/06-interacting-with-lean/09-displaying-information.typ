#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "6.9. 显示信息")

#metadata(none) <displaying-information>

有很多方法可以让你查询 Lean 的当前状态以及当前上下文中可用的对象和定理的信息。 你已经看到了两个最常见的方法，`#check` 和 `#eval`。 请记住，`#check` 经常与 `@` 运算符一起使用，它使定理或定义的所有参数显式化。 此外，你可以使用 `#print` 命令来获得任何标识符的信息。 如果标识符表示一个定义或定理，Lean 会打印出符号的类型，以及它的定义。 如果它是一个常数或公理，Lean 会指出它并显示其类型。
