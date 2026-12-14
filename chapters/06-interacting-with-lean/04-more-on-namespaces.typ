#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "6.4. 命名空间（续）")

#metadata(none) <more-on-namespaces>

在 Lean 中，标识符是由层次化的 _名称_ 给出的，如 `Foo.Bar.baz`。 我们在 #cross-link("/chapters/02-dependent-type-theory/07-namespaces.typ")[命名空间] 一节中看到，Lean 提供了处理分层名称的机制。 命令 `namespace`` Foo` 导致 `Foo` 被添加到每个定义和定理的名称中，直到遇到 `end`` Foo`。 命令 `open`` Foo` 然后为以 `Foo` 开头的定义和定理创建临时的 _别名_ 。

```lean
namespace Foo
end Foo

open Foo
```

下面的定义

被看成一个宏，展开成

```lean
namespace Foo
end Foo
```

尽管定理和定义的名称必须是唯一的，但标识它们的别名却不是。当我们打开一个命名空间时，一个标识符可能是模糊的。 Lean 试图使用类型信息来消除上下文中的含义，但你总是可以通过给出全名来消除歧义。 为此，字符串 `_root_` 是对空前缀的明确表述。

```lean
open Bool
open String
```

我们可以通过使用 `protected` 关键字来阻止创建较短的别名：

```lean
open Foo

/-- error: Unknown identifier `bar` -/
#guard_msgs in
#check bar -- error
```

这通常用于像 `Nat.rec` 和 `Nat.recOn` 这样的名称，以防止普通名称的重载。

`open` 命令允许变体。命令

仅对列出的标识符创建了别名。命令

```lean
/-- error: Unknown identifier `gcd` -/
#guard_msgs in
#eval gcd 15 6  -- error
```

给 `Nat` 命名空间中 _除了_ 被列出的标识符都创建了别名。

将 `Nat.mul
` 更名为 `times`，`Nat.add
` 更名为 `plus`。

有时，将别名从一个命名空间 `export` 到另一个命名空间，或者导出到顶层是很有用的。命令

在当前命名空间中为 `succ`、`add` 和 `sub` 创建别名， 这样无论何时命名空间被打开，这些别名都可以使用。如果这个命令在名字空间之外使用，那么这些别名会被输出到顶层。
