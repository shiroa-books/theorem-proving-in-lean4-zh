#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "11.1. 基本导航和重写")

#metadata(none) <basic-navigation-and-rewriting>

作为第一个例子，让我们证明 `(a b c : Nat) : a * (b * c) = a * (c * b)`（本段中的例子有些刻意设计，因为其他策略可以立即完成它们）。首次简单的尝试是进入策略模式并尝试 `rw [Nat.mul_comm]`。但这将目标转化为 `b * c * a = a * (c * b)`，因为它作用于项中出现的第一个乘法。有几种方法可以解决这个问题，其中一个方法是使用更精确的工具：转换模式。下面的代码块显示了每行之后的当前目标。

上面这段涉及三个导航指令：

- `lhs` 导航到关系（此处是等式）左边。同理 `rhs` 导航到右边。
- `congr` 创建与当前头函数的（非依赖的和显式的）参数数量一样多的目标（此处的头函数是乘法）。
- `rfl` 使用自反性关闭目标。

一旦到达相关目标，我们就可以像在普通策略模式中一样使用 `rw`。

使用转换模式的第二个主要原因是在约束器下重写。假设我们想证明 `(fun x : Nat => 0 + x) = (fun x => x)`。首次简单的尝试是进入策略模式并尝试 `rw [Nat.zero_add]`。但这会失败并报错：

```
error: tactic 'rewrite' failed, did not find instance of the pattern
       in the target expression
  0 + ?n
⊢ (fun x => 0 + x) = fun x => x
```

解决方案为：

其中 `intro x` 是导航命令，它进入了 `fun` 约束器。这个例子有点刻意，你也可以这样做：

或者这样：

`conv` 也可以用 `conv at`` h` 从局部上下文重写一个假设 `h`。
