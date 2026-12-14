#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "2.6. 变量和小节")

#metadata(none) <variables-and-sections>

考虑下面这三个函数定义：

Lean 提供 `variable` 指令来让这些声明变得紧凑：

你可以声明任意类型的变量，不只是 `Type
` 类型：

输出结果表明所有三组定义具有完全相同的效果。

`variable` 命令指示 Lean 将声明的变量作为绑定变量插入定义中，这些定义通过名称引用它们。 Lean 足够聪明，它能找出定义中显式或隐式使用哪些变量。 因此在写定义时，你可以将 `α`、`β`、`γ`、`g`、`f`、`h` 和 `x` 视为固定的对象， 并让 Lean 自动抽象这些定义。

当以这种方式声明时，变量将一直保持存在，直到所处理的文件结束。 然而，有时需要限制变量的作用范围。Lean 提供了小节标记 `section` 来实现这个目的：

```lean
section useful
end useful
```

当一个小节结束后，变量不再发挥作用。

你不需要缩进一个小节中的行。你也不需要命名一个小节，也就是说，你可以使用一个匿名的 `section` / `end` 对。但是，如果你确实命名了一个小节，你必须使用相同的名字关闭它。 小节也可以嵌套，这允许你逐步增加声明新变量。
