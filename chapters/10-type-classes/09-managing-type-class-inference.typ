#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "10.9. 管理类型类推导")

#metadata(none) <managing-type-class-inference>

如果你遇到需要提供一个 Lean 可以通过类型类推导出的表达式的情况， 你可以要求 Lean 使用 `inferInstance` 来执行推导：

你也可以使用辅助定义 `inferInstanceAs
`：

有时，你可能会发现类型类推导无法找到预期的实例，或者更糟糕的是，陷入无限循环并超时。 为了在这些情况下帮助调试，Lean 允许你请求搜索的追踪：

```lean
set_option trace.Meta.synthInstance true
```

如果你使用的是 VS Code，你可以通过将鼠标悬停在相关的定理或定义上， 或者使用 `Ctrl` 打开消息窗口来读取结果。

你还可以使用以下选项限制搜索：

```lean
set_option synthInstance.maxHeartbeats 10000
set_option synthInstance.maxSize 400
```

选项 `synthInstance.maxHeartbeats` 指定了每个类型类解析问题的最大心跳数。 心跳是（小的）内存分配次数（以千为单位），0 表示没有限制。 选项 `synthInstance.maxSize` 是在类型类实例合成过程中用于构造解决方案的最大实例数。

还要记住，在 VS Code 和 Emacs 编辑器模式下，Tab 补全在 `set_option` 中都有效， 可以帮助你找到合适的选项。

如上所述，给定上下文中的类型类实例代表一个类似于 Prolog 的程序，它会引起回溯搜索。 程序的效率和找到的解决方案都取决于系统尝试实例的顺序。最后声明的实例最先被尝试。 此外，如果实例是在其他模块中声明的，则尝试它们的顺序取决于打开命名空间的顺序。 在较晚打开的命名空间中声明的实例会较早被尝试。

你可以通过为类型类实例分配 _优先级_ 来更改尝试它们的顺序。 声明实例时，会为其分配默认优先级值。定义实例时，你可以分配其他优先级。 以下示例说明了如何执行此操作：
