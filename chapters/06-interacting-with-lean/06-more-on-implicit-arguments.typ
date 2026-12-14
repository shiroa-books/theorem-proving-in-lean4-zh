#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "6.6. 隐参数（续）")

#metadata(none) <more-on-implicit-arguments>

在 #cross-link("/chapters/02-dependent-type-theory/09-implicit-arguments.typ")[隐参数] 一节中，我们看到，如果 Lean 将术语 `t
` 的类型显示为 `{x : α} → β x
`， 那么大括号表示 `x` 被标记为 `t
` 的 _隐参数_。这意味着每当你写 `t
` 时，就会插入一个占位符， 或者说“洞”，这样 `t
` 就会被 `@t _
` 取代。如果你不希望这种情况发生，你必须写 `@t
` 来代替。

请注意，隐参数是急于插入的。假设我们定义一个函数 `f : (x : Nat) → {y : Nat} → (z : Nat) → Nat`。 那么，当我们写表达式 `f 7
` 时，没有进一步的参数，它会被解析为 `@f 7 _
`。

Lean 提供了一个较弱的注释，它指定了一个占位符只应在后一个显式参数 _之前_ 添加。 这个注释可以用双大括号写，所以 `f
` 的类型是 `f : (x : Nat) → {{y : Nat}} → (z : Nat) → Nat`。 有了这个注释，表达式 `f 7
` 将被解析为原样，而 `f 7 3
` 将被解析为 `@f 7 _ 3
`，就像使用强注释一样。 这个注释也可以写成 `⦃y : Nat⦄`，其中的 Unicode 括号输入方式为 `\{{` 和 `\}}`。

为了说明这种区别，请看下面的例子，它表明一个自反的欧几里得关系既是对称的又是传递的。

这些结果被分解成几个小步骤：`th1` 表明自反和欧氏的关系是对称的，`th2` 表明对称和欧氏的关系是传递的。 然后 `th3` 结合这两个结果。但是请注意，我们必须手动禁用 `euclr` 中的隐参数， 否则会插入太多的隐参数。如果我们使用弱隐式参数，这个问题就会消失：

还有第三种隐式参数，用方括号表示，`[` 和 `]`。这些是用于类型类的，在 #cross-link("/chapters/10-type-classes.typ")[类型类] 一章中解释。
