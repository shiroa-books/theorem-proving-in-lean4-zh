#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "6.8. 强制转换")

#metadata(none) <coercions>

在 Lean 中，自然数的类型 `Nat
`，与整数的类型 `Int
` 不同。 但是有一个函数 `Int.ofNat
` 将自然数嵌入整数中，这意味着我们可以在需要时将任何自然数视为整数。 Lean 有机制来检测和插入这种 _强制转换_。可以使用重载的 `↑` 运算符显式请求强制转换。
