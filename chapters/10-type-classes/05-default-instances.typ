#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "10.5. 默认实例")

#metadata(none) <default-instances>

在类 `HMul` 中，参数 `α` 和 `β` 被当做输入值。 因此，类型类合成仅在已知这两种类型时才开始。这通常可能过于严格。

实例 `HMul` 没有被 Lean 合成，因为没有提供 `y` 的类型。 然而，在这种情况下，自然应该认为 `y` 和 `x` 的类型应该相同。 我们可以使用 _默认实例_ 来实现这一点。

`Mul` 类是仅实现了同质乘法的类型的简便记法。
