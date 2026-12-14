#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "12.2. 命题外延性")

#metadata(none) <propositional-extensionality>

命题外延性公理如下：

它断言当两个命题互相蕴含时，二者实质相等。这与集合论的解释一致， 即对于某个特定的元素 $ast$，其中任何元素 `a : Prop` 要么为空集， 要么是单元素集 $\{ast\}$。此公理具有这样的效果，即等价的命题可以在任何语境中彼此替换：
