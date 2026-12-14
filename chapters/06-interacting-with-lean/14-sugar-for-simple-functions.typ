#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "6.14. 简单函数的语法糖")

#metadata(none) <sugar-for-simple-functions>

Lean 包含一种使用匿名占位符而不是 `fun` 来描述简单函数的符号。 当 `·` 作为项的一部分出现时，最近的封闭括号将成为一个以 `·` 为参数的函数。 如果括号包含多个占位符而没有其他中间括号，则它们将从左到右成为参数。这里有几个例子：

嵌套括号引入新函数。在下面的示例中，创建了两个不同的 lambda 表达式：
