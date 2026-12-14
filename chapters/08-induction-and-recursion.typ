#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "8. 归纳和递归", is-chapter: true)

#metadata(none) <induction-and-recursion>

在上一章中，我们看到归纳定义提供了在 Lean 中引入新类型的强大手段。此外， 构造子和递归器提供了在这些类型上定义函数的唯一手段。根据 命题即类型 对应关系， 这意味着归纳法是证明的基本方法。

Lean 提供了定义递归函数、执行模式匹配和编写归纳证明的自然方法。它允许你通过指定它应该满足的方程来定义一个函数， 它允许你通过指定如何处理可能出现的各种情况来证明一个定理。在它内部，这些描述被“编译”成原始递归器， 使用一个我们称之为“方程编译器”的程序。方程编译器不是可信代码库的一部分；它的输出包括由内核独立检查的项。
