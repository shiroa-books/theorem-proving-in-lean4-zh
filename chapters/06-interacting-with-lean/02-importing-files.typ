#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "6.2. 导入文件")

#metadata(none) <importing-files>

Lean 的前端的目标是解释用户的输入，构建形式化的表达式，并检查它们是否形式良好和类型正确。 Lean 还支持使用各种编辑器，这些编辑器提供持续的检查和反馈。更多信息可以在 Lean #link("https://lean-lang.org/documentation/")[文档]上找到。

Lean 的标准库中的定义和定理分布在多个文件中。用户也可能希望使用额外的库，或在多个文件中开发自己的项目。 当 Lean 启动时，它会自动导入库中 `Init` 文件夹的内容，其中包括一些基本定义和结构。 因此，我们在这里介绍的大多数例子都是“开箱即用”的。

然而，如果你想使用其他文件，需要通过文件开头的 `import` 语句手动导入。命令

#quote(block: true)[
`import`` Bar.Baz.Blah`
]

导入文件 `Bar/Baz/Blah.olean`，其中的描述是相对于 Lean _搜索路径_ 解释的。 关于如何确定搜索路径的信息可以在#link("https://lean-lang.org/documentation/")[文档]中找到。 默认情况下，它包括标准库目录，以及（在某些情况下）用户的本地项目的根目录。

导入是传递性的。换句话说，如果你导入了 `Foo`，并且 `Foo` 导入了 `Bar`， 那么你也可以访问 `Bar` 的内容，而不需要明确导入它。
