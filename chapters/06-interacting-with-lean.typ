#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "6. 与 Lean 交互", is-chapter: true)

#metadata(none) <interacting-with-lean>

你现在已经熟悉了依值类型论的基本原理，它既是一种定义数学对象的语言，也是一种构造证明的语言。 现在你缺少一个定义新数据类型的机制。下一章介绍 _归纳数据类型_ 的概念来帮你完成这个目标。 但首先，在这一章中，我们从类型论的机制中抽身出来，探索与 Lean 交互的一些实用性问题。

并非所有的知识都能马上对你有用。可以略过这一节，然后在必要时再回到这一节以了解 Lean 的特性。
