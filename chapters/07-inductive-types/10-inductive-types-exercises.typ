#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "7.10. 练习")

#metadata(none) <inductive-types-exercises>

+ 尝试定义自然数的其他运算，如乘法、前继函数（定义 `pred 0 = 0
  `）、    截断减法（当 `m
  ` 大于或等于 `n
  ` 时，`n - m = 0
  `）和乘方。    然后在我们已经证明的定理的基础上，尝试证明它们的一些基本属性。

由于其中许多已经在 Lean 的核心库中定义，你应该在一个名为 `Hidden` 或类似的命名空间中工作，以避免名称冲突。

+ 定义一些对列表的操作，如 `length
  ` 函数或 `reverse
  ` 函数。证明一些属性，比如下面这些：

a. `length (xs ++ ys) = length xs + length ys
`

b. `length (reverse xs) = length xs
`

c. `reverse (reverse xs) = xs
`

+ 定义一个归纳数据类型，由以下构造子建立的项组成：

- `const n
  `，一个表示自然数 `n
  ` 的常数
- `var n
  `，一个变量，编号为 `n
  `
- `plus s t
  `，表示 `s` 和 `t` 的总和
- `times s t
  `，表示 `s` 和 `t` 的乘积

递归地定义一个函数，根据变量的赋值来计算任何这样的项。

+ 同样，定义命题公式的类型，以及关于这类公式类型的函数：求值函数、衡量公式复杂性的函数，以及用另一个公式替代给定变量的函数。
