#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "10.7. 作用域实例")

#metadata(none) <scoped-instances>

你可以在命名空间中声明作用域实例。这种类型的实例只在你进入命名空间或打开命名空间时激活。

```lean
namespace Point

end Point
namespace Point
end Point

open Point -- activates instance `Add Point`
```

你可以使用 `open scoped`` <namespace>` 命令来激活作用域内的属性，但不会“打开”命名空间中的名称。

```lean
namespace Point

end Point

open scoped Point -- activates instance `Add Point`
```
