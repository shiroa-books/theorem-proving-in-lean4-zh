#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "9. 结构体和记录", is-chapter: true)

#metadata(none) <structures-and-records>

我们已经看到 Lean 的基本系统包括归纳类型。此外，显然仅基于类型宇宙、依赖箭头类型和归纳类型， 就有可能构建一个坚实的数学大厦；其他的一切都是由此而来。Lean 标准库包含许多归纳类型的实例 （例如，`Nat
`，`Prod
`，`List
`），甚至逻辑连接词也是使用归纳类型定义的。

回忆一下，只包含一个构造子的非递归归纳类型被称为 *结构体（structure）* 或 *记录（record）* 。 乘积类型是一种结构体，依值乘积（Sigma）类型也是如此。一般来说，每当我们定义一个结构体 `S` 时， 我们通常定义 *投影（projection）* 函数来“析构”（destruct）`S` 的每个实例并检索存储在其字段中的值。 `Prod.fst
` 和 `Prod.snd
`，分别返回乘积对中的第一个和第二个元素的函数，就是这种投影的例子。

在编写程序或形式化数学时，定义包含许多字段的结构体是很常见的。Lean 中可用 `structure` 命令实现此过程。 当我们使用这个命令定义一个结构体时，Lean 会自动生成所有的投影函数。`structure` 命令还允许我们根据以前定义的结构体定义新的结构体。 此外，Lean 为定义给定结构体的实例提供了方便的符号。
