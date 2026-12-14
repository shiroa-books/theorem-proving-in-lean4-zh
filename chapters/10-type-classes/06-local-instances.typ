#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "10.6. 局部实例")

#metadata(none) <local-instances>

类型类是使用 Lean 中的属性（Attribute）来实现的。因此，你可以使用 `local` 修饰符表明它们只对当前 `section` 或 `namespace` 关闭之前或当前文件结束之前有效。

```lean
section

end -- instance `Add Point` is not active anymore
```

你也可使用 `attribute` 命令暂时禁用一个实例，直至当前的 `section` 或 `namespace` 关闭，或直到当前文件的结尾。

我们建议你只使用此命令来诊断问题。
