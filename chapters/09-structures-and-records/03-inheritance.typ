#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "9.3. 继承")

#metadata(none) <inheritance>

我们可以通过添加新的字段来 *扩展* 现有的结构体。这个特性允许我们模拟一种形式的 *继承* 。

在下一个例子中，我们使用多重继承定义一个结构体，然后使用父结构的对象定义一个对象。
