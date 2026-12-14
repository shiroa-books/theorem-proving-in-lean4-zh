#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "10.8. 可判定的命题")

#metadata(none) <decidable-propositions>

让我们考虑标准库中定义的另一个类型类，名为 `Decidable
` 类型类。 粗略地讲，对于 `Prop
` 的一个元素，如果我们可以判定它是真或假，它就被称为可判定的。 这种区别只有在构造性数学中才有用；在经典数学中，每个命题都是可判定的。 但如果我们使用经典原则，比如通过情况来定义一个函数，那么这个函数将不可计算。 从算法上来讲，`Decidable
` 类型类可以用来推导出一个过程，它能有效判定命题是否为真。 因此，该类型类支持这样的计算性定义（如果它们是可能的）， 同时还允许平滑地过渡到经典定义和经典推理的使用。

在标准库中，`Decidable
` 的形式化定义如下：

如果没有经典逻辑，我们就不能证明每个命题都是可判定的。 但我们可以证明 _某些_ 命题是可判定的。 例如，我们可以证明基本运算（比如自然数和整数上的等式和比较）的可判定性。 此外，命题连词下的可判定性被保留了下来：

因此，我们可以对自然数上的可判定谓词进行分情况定义：

```lean
set_option pp.explicit true
```

打开隐式参数显示，详译器（Elaborator）已经通过应用适当的实例推导出了命题 `x < a ∨ x > b` 的可判定性。

利用经典公理，我们可以证明每个命题都是可判定的。 你可以导入经典公理，并通过打开 `Classical` 命名空间来使通用的可判定性实例可用。

```lean
open Classical
```

```lean
open Classical
```

这保证了 Lean 会优先选择其他实例，并且只有在其他推导可判定性的尝试失败后， 才会回退到 `propDecidable`。

`Decidable
` 类型类还为证明定理提供了一些小规模的自动化。 标准库引入了 `decide` 策略，它使用 `Decidable
` 实例来解决简单的目标， 以及一个 `decide` 函数，它使用 `Decidable
` 实例来计算相应的 `Bool
`。
