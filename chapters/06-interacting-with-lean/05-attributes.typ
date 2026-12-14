#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "6.5. 属性")

#metadata(none) <attributes>

Lean 的主要功能是把用户的输入翻译成形式化的表达式，由内核检查其正确性，然后存储在环境中供以后使用。 但是有些命令对环境有其他的影响，或者给环境中的对象分配属性，定义符号，或者声明类型类的实例， 如 #cross-link("/chapters/10-type-classes.typ")[类型类] 一章所述。这些命令大多具有全局效应，也就是说，它们不仅在当前文件中保持有效， 而且在任何导入它的文件中也保持有效。然而，这类命令通常支持 `local` 修饰符， 这表明它们只在当前 `section` 或 `namespace` 关闭前或当前文件结束前有效。

在 #cross-link("/chapters/05-tactics/07-using-the-simplifier.typ")[使用简化器] 一节中，我们看到可以用 `[simp]` 属性来注释定理， 这使它们可以被简化器使用。下面的例子定义了列表的前缀关系，证明了这种关系是自反的，并为该定理分配了 `[simp]` 属性。

然后简化器通过将其改写为 `True
` 来证明 `isPrefix [1, 2, 3] [1, 2, 3]`。

你也可以在做出定义后的任何时候分配属性：

在所有这些情况下，该属性在任何导入该声明的文件中仍然有效。添加 `local` 修饰符可以限制范围：

```lean
section

end
```

另一个例子，我们可以使用 `instance` 命令来给 `isPrefix` 关系分配符号 `≤`。 该命令将在 #cross-link("/chapters/10-type-classes.typ")[类型类] 一章中解释，它的工作原理是给相关定义分配一个 `[instance]` 属性。

这个分配也可以是局部的：

```lean
section
end
```

在下面的 #cross-link("/chapters/06-interacting-with-lean/07-notation.typ")[符号] 一节中，我们将讨论 Lean 定义符号的机制，并看到它们也支持 `local` 修饰符。 然而，在 #cross-link("/chapters/06-interacting-with-lean/10-setting-options.typ")[设置选项] 一节中，我们将讨论 Lean 设置选项的机制，它并 _不_ 遵循这种模式： 选项 _只能_ 在局部设置，也就是说，它们的范围总是限制在当前小节或当前文件中。
