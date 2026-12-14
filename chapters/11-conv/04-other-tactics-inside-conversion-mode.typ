#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "11.4. 转换模式中的其他策略")

#metadata(none) <other-tactics-inside-conversion-mode>

- `arg`` i` 进入一个应用的第 `i` 个非依赖显式参数。

- `args` 是 `congr` 的替代名称。

- `simp` 将简化器应用于当前目标。它支持常规策略模式中的相同选项。

- `enter`` [1, x, 2, y]` 使用给定参数迭代 `arg` 和 `intro`。

- `done` 如果有未解决的目标则失败。

- `trace_state` 显示当前策略状态。

- `whnf` 将项置于弱首范式（weak head normal form）。

- `tactic`` => <tactic sequence>` 回到常规策略模式。这对于解决 `conv` 模式不支持的目标，以及应用自定义的一致性和扩展性引理很有用。

- `apply`` <term>` 是 `tactic`` => apply <term>` 的语法糖。
