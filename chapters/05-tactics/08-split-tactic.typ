#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "5.8. 分解策略 (Split Tactic)")

#metadata(none) <split-tactic>

我们可以将上面的策略证明压缩如下。

策略 `split <;> first | contradiction | rfl` 首先应用 `split` 策略， 然后对于生成的每个目标，它尝试执行 `contradiction`，如果 `contradiction` 失败，则尝试执行 `rfl`。 与 `simp` 类似，我们可以将 `split` 应用于特定的假设：
