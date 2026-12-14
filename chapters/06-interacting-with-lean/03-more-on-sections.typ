#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "6.3. 小节（续）")

#metadata(none) <more-on-sections>

Lean 提供了各种分段机制来帮助构造理论。你在 #cross-link("/chapters/02-dependent-type-theory/06-variables-and-sections.typ")[变量和小节] 中看到， `section` 命令不仅可以将理论中的元素组合在一起，还可以在必要时声明变量，作为定理和定义的参数插入。 请记住，`variable` 命令的意义在于声明变量，以便在定理中使用，如下面的例子：

```lean
section
end
```

`double` 的定义不需要声明 `x` 作为参数；Lean 检测到这种依赖关系并自动插入。 同样，Lean 检测到 `x` 在 `t1` 和 `t2` 中的出现，也会自动插入。 注意，`double` _没有_ `y` 作为参数。变量只包括在实际使用的声明中。
