#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "6.10. 设置选项")

#metadata(none) <setting-options>

Lean 维护着一些内部变量，用户可以通过设置这些变量来控制其行为。语法如下：

`set_option`` <name> <value>`

有一系列非常有用的选项可以控制 Lean 的 _美观打印（pretty printer）_ 显示项的方式。下列选项的输入值为 true 或 false：

```
pp.explicit  : display implicit arguments
pp.universes : display hidden universe parameters
pp.notation  : display output using defined notations
```

例如，以下设置会产生更长的输出：

```lean
set_option pp.explicit true
set_option pp.universes true
set_option pp.notation false
```

命令 `set_option pp.all true` 一次性执行这些设置， 而 `set_option pp.all false` 则恢复到之前的值。 当你调试一个证明，或试图理解一个神秘的错误信息时，美观打印额外的信息往往是非常有用的。 不过太多的信息可能会让人不知所措，Lean 的默认值一般来说对普通的交互是足够的。
