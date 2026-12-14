#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "6.1. 消息")

#metadata(none) <messages>

Lean 产生三种消息：

/  错误 (Errors): 当代码中的不一致意味着无法处理时，就会产生错误。例如语法错误（例如缺少 `)`）和类型错误（例如试图将自然数加到函数上）。

/  警告 (Warnings): 警告描述了代码的潜在问题，例如存在 `sorry
  `。与错误不同，代码并非毫无意义；但是，警告值得仔细关注。

/  信息 (Information): 信息并不表示代码有任何问题，包括 `#check` 和 `#eval` 等命令的输出。

Lean 可以检查命令是否产生预期的消息。如果消息匹配，则忽略任何错误；这可用于确保发生正确的错误。 如果不匹配，则会产生错误。你可以使用 `#guard_msgs` 命令来指示预期的消息。

这是一个例子：

在 `#guard_msgs` 后的括号中包含消息类别会导致它仅检查指定的类别，而让其他类别通过。 在此示例中，`#eval` 由于存在 `sorry
` 而发出错误，但通常针对 `sorry
` 发出的警告照常显示：

如果没有配置，则会捕获这两条消息：

本书中的一些示例使用 `#guard_msgs` 来指示预期的错误。
