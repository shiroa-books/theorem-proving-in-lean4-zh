#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "10.3. 数值")

#metadata(none) <numerals>

数值在 Lean 中是多态的。你可以用一个数值（例如 `2`）来表示任何实现了类型类 `OfNat` 的类型中的一个元素。

原始自然数 _不是_ 多态的。

`OfNat
` 实例对数值进行了参数化，因此你可以定义特定数字的实例。 第二个参数通常是变量，如上例所示，或者是一个 _原始_ 自然数。
