#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "11. 转换策略模式", is-chapter: true)

#metadata(none) <conv>

在策略块中，可以使用关键字 `conv` 进入 _转换模式_。这种模式允许在假设和目标内部，甚至在函数抽象和依赖箭头内部移动，以应用重写或简化步骤。
