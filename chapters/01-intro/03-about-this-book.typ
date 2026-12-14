#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "1.3. 关于本书")

#metadata(none) <about-this-book>

本书旨在教您在 Lean 中开发和验证证明。为此所需的大部分背景信息并非 Lean 特有的。 首先，您将学习 Lean 基于的逻辑系统，即 *依赖类型理论（dependent type theory）* 的一个版本， 它足够强大，可以证明几乎任何传统的数学定理，并且足够富有表现力，可以以自然的方式进行证明。 更具体地说，Lean 基于一种称为带归纳类型的构造演算（Calculus of Constructions with inductive types）的系统。 Lean 不仅可以在依赖类型理论中定义数学对象和表达数学断言，还可以用作编写证明的语言。

因为完全详细的公理化证明非常复杂，定理证明的挑战在于让计算机尽可能多地填充细节。 您将在 #cross-link("/chapters/02-dependent-type-theory.typ")[依值类型论] 中学习支持这一点的各种方法。 例如，项重写，以及 Lean 自动简化项和表达式的自动化方法。 同样，还有 *详译（elaboration）* 和 *类型推断（type inference）* 的方法， 可用于支持灵活形式的代数推理。

最后，您将了解 Lean 特有的功能，包括您用于与系统通信的语言，以及 Lean 提供的用于管理复杂理论和数据的机制。

在整本书中，您会发现像下面这样的 Lean 代码示例：

在本书中的每个代码示例旁边，您都会看到一个写着“Copy to clipboard”的按钮。 按下该按钮会复制示例以及足够的周围上下文，以使代码正确编译。 您可以将示例代码粘贴到 #link("https://code.visualstudio.com/")[VS Code] 中并修改示例，Lean 将检查结果并在您键入时不断提供反馈。 我们建议您在阅读后续章节时运行示例并自己尝试代码。 您可以使用命令“Lean 4: Docs: Show Documentation Resources”并在打开的选项卡中选择“Theorem Proving in Lean 4”在 VS Code 中打开本书。
