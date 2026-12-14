#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "2. 依值类型论", is-chapter: true)

#metadata(none) <dependent-type-theory>

依值类型论（Dependent type theory）是一种强大而富有表达力的语言，允许你表达复杂的数学断言， 编写复杂的硬件和软件规范，并以自然和统一的方式对这两者进行推理。 Lean 是基于一个被称为 _构造演算（Calculus of Constructions）_ 的依值类型论的版本， 它拥有一个可数的非累积性宇宙（non-cumulative universe）的层次结构以及归纳类型（Inductive type）。 在本章结束时，你将学会一大部分。
