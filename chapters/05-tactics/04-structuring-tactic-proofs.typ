#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "5.4. 结构化策略证明")

#metadata(none) <structuring-tactic-proofs>

策略通常提供了建立证明的有效方法，但一长串指令会掩盖论证的结构。在这一节中，我们将描述一些有助于为策略式证明提供结构的方法，使这种证明更易读，更稳健。

Lean 的证明写作语法的一个优点是，它可以混合项式和策略式证明，并在两者之间自由转换。 例如，策略 `apply` 和 `exact` 可以传入任意的项，你可以用 `have`，`show` 等等来写这些项。 反之，当写一个任意的 Lean 项时，你总是可以通过插入一个 `by` 块来调用策略模式。下面是一个简易例子：

更自然一点：

事实上，有一个 `show` 策略，它类似于证明项中的 `show` 表达式。 它只是简单地声明即将被解决的目标的类型，同时保持策略模式。

`show` 策略其实可以被用来重写一些定义等价的目标：

还有一个 `have` 策略，它引入了一个新的子目标，就像写证明项时一样：

与证明项一样，你可以省略 `have` 策略中的标签，在这种情况下，将使用默认标签 `this`：

`have` 策略中的类型可以省略，所以你可以写 `have hp := h.left` 和 `have hqr := h.right`。 事实上，使用这种符号，你甚至可以省略类型和标签，在这种情况下，新的事实是用标签 `this` 引入的：

Lean 还有一个 `let` 策略，它类似于 `have` 策略，但用于引入局部定义而不是辅助事实。 它是证明项中 `let` 的策略模拟：

与 `have` 一样，你可以通过写 `let a := 3 * 2` 来让类型隐式。 `let` 和 `have` 的区别在于 `let` 在上下文中引入了一个局部定义， 这样局部声明的定义就可以在证明中展开。

我们已经使用 `.` 来创建嵌套的策略块。在嵌套块中，Lean 聚焦于第一个目标， 如果该目标在块结束时还没有被完全解决，就会产生一个错误。这有助于指示由一个策略引入的多个子目标的独立证明。 符号 `.` 是空格敏感的，并依靠缩进来检测策略块是否结束。或者，你可以使用大括号和分号来定义策略块：

使用缩进来构造证明是很有用的：每当一个策略留下一个以上的子目标时，我们就通过将剩余的子目标封闭在块中并缩进来分离它们。 因此，如果将定理 `foo` 应用于一个单一的目标产生了四个子目标，人们会期望证明看起来像这样：

```
apply foo
  . <proof of first goal>
  . <proof of second goal>
  . <proof of third goal>
  . <proof of final goal>
```

或者

```
apply foo
  case <tag of first goal>  => <proof of first goal>
  case <tag of second goal> => <proof of second goal>
  case <tag of third goal>  => <proof of third goal>
  case <tag of final goal>  => <proof of final goal>
```

或者

```
apply foo
  { <proof of first goal>  }
  { <proof of second goal> }
  { <proof of third goal>  }
  { <proof of final goal>  }
```
