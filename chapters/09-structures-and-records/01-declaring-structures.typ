#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "9.1. 声明结构体")

#metadata(none) <declaring-structures>

结构体命令本质上是定义归纳数据类型的“前端”。每个 `structure` 声明都会引入一个同名的命名空间。一般形式如下：

```
structure <name> <parameters> <parent-structures> where
      <constructor> :: <fields>
```

大多数部分不是必要的。例子：

类型 `Point` 的值是使用 `Point.mk a b
` 创建的，并且点 `p
` 的字段可以使用 `Point.x p
` 和 `Point.y p
` （但 `p.x
` 和 `p.y
` 也可以，见下文）。结构体命令还生成有用的递归器和定理。下面是为上述声明生成的一些结构体方法。

如果没有提供构造子名称，则默认的构造函数名为 `mk`。

下面是一些使用生成的结构的简单定理和表达式。像往常一样，您可以通过使用命令 `open Point` 来避免前缀 `Point`。

```lean
open Point
```

给定 `p : Point Nat`，符号 `p.x
` 是 `Point.x p
` 的缩写。这提供了一种方便的方式来访问结构体的字段。

点记号不仅方便于访问记录的投影，而且也方便于应用同名命名空间中定义的函数。回想一下 #cross-link("/chapters/03-propositions-and-proofs/03-propositional-logic.typ")[合取] 一节，如果 `p` 具有 `Point` 类型，那么表达式 `p.foo` 被解释为 `Point.foo p`，假设 `foo` 的第一个非隐式参数具有类型 `Point`。 因此下面的例子中，表达式 `p.add q` 是 `Point.add p q` 的缩写。

在下一章中，您将学习如何定义一个像 `add` 这样的函数，这样它就可以通用地为 `Point α
` 的元素工作， 而不仅仅是 `Point Nat
`，只要假设 `α
` 有一个关联的加法操作。

更一般地，给定一个表达式 `p.foo x y z` 其中 `p : Point`，Lean 会把 `p` 以 `Point` 为类型插入到 `Point.foo` 的第一个参数。 例如，下面是标量乘法的定义，`p.smul 3` 被解释为 `Point.smul 3 p`。

对 `List.map` 函数使用类似的技巧很常用。它接受一个列表作为它的第二个非隐式参数：

此处 `xs.map f` 被解释为 `List.map f xs`。
