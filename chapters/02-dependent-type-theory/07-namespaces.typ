#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "2.7. 命名空间")

#metadata(none) <namespaces>

Lean 可以让你把定义放进一个嵌套的、层次化的 _命名空间_（_namespaces_）里：

```lean
namespace Foo
end Foo

open Foo
```

当你声明你在命名空间 `Foo` 中工作时，你声明的每个标识符都有一个前缀 “`Foo.`” 的全名。 在命名空间中，可以通过较短的名称引用标识符，但是关闭命名空间后，必须使用较长的名称。 与 `section` 不同，命名空间需要一个名称。只有一个匿名命名空间在根级别上。

`open` 命令使你可以在当前使用较短的名称。通常，当你导入一个模块时， 你会想打开它包含的一个或多个命名空间，以访问短标识符。 但是，有时你希望将这些信息保留在一个完全限定的名称中，例如，当它们与你想要使用的另一个命名空间中的标识符冲突时。 因此，命名空间为你提供了一种在工作环境中管理名称的方法。

例如，Lean 把和列表相关的定义和定理都放在了命名空间 `List` 之中。

命令 `open List` 允许你使用短一点的名字：

```lean
open List
```

像小节一样，命名空间也是可以嵌套的：

```lean
namespace Foo
  namespace Bar
  end Bar

end Foo

open Foo
```

关闭的命名空间可以之后重新打开，甚至是在另一个文件里：

```lean
namespace Foo
end Foo

namespace Foo
end Foo
```

与小节一样，嵌套的名称空间必须按照打开的顺序关闭。命名空间和小节有不同的用途： 命名空间组织数据，小节声明变量，以便在定义中插入。 小节对于分隔 `set_option` 和 `open` 等命令的范围也很有用。

然而，在许多方面，`namespace`` ... ``end` 结构块和 `section`` ... ``end` 表现出来的特征是一样的。 尤其是你在命名空间中使用 `variable` 命令时，它的作用范围被限制在命名空间里。 类似地，如果你在命名空间中使用 `open` 命令，它的效果在命名空间关闭后消失。
