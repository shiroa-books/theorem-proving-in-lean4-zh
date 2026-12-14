#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "7.1. 枚举类型")

#metadata(none) <enumerated-types>

最简单的归纳类型是一个具有有限的、可枚举的元素列表的类型。

`inductive` 命令创建了一个新类型 `Weekday`。构造子都在 `Weekday` 命名空间中。

```lean
open Weekday
```

在声明 `Weekday` 归纳类型时，可以省略 `: Weekday`。

把 `sunday`、`monday`、... 、`saturday` 看作是 `Weekday` 的不同元素，没有其他有区别的属性。 消去规则 `Weekday.rec`，与 `Weekday` 类型及其构造子一起定义。它也被称为 *递归器（Recursor）*， 它是使该类型“归纳”的原因：它允许我们通过给每个构造子分配相应的值来定义 `Weekday` 的函数。 直观的说，归纳类型是由构造子详尽地生成的，除了它们构造的元素外，没有其他元素。

我们将使用 `match` 表达式来定义一个从 `Weekday` 到自然数的函数：

```lean
open Weekday
```

在使用 Lean 的逻辑时，`match` 表达式是使用声明归纳类型时生成的 _递归器（recursor）_ `Weekday.rec` 来编译的。 这确保了结果项在类型论中是良定义的。对于编译后的代码，`match` 的编译方式与其他函数式编程语言相同。

```lean
open Weekday

set_option pp.all true
```

当声明一个归纳数据类型时，你可以使用 `deriving Repr` 来指示 Lean 生成一个函数，将 `Weekday` 对象转换为文本。 这个函数被 `#eval` 命令用来显示 `Weekday` 对象。如果不存在 `Repr
`，`#eval` 会尝试当场派生一个。

```lean
open Weekday

#eval tuesday
-- Weekday.tuesday
```

将与某一结构相关的定义和定理归入同名的命名空间通常很有用。例如，我们可以将 `numberOfDay` 函数放在 `Weekday` 命名空间中。 然后当我们打开命名空间时，我们就可以使用较短的名称。

我们可以定义从 `Weekday` 到 `Weekday` 的函数：

```lean
namespace Weekday
end Weekday
```

我们如何证明对于任何 Weekday `d`，`next (previous d) = d` 的一般定理？ 你可以使用 `match` 为每个构造子提供该主张的证明：

使用策略证明，我们可以更简洁：

下面的 #cross-link("/chapters/07-inductive-types/06-tactics-for-inductive-types.typ")[归纳类型的策略] 将介绍专门设计用于利用归纳类型的其他策略。

注意，在 命题即类型 的对应关系下，我们可以使用 `match` 来证明定理以及定义函数。 换句话说，在 命题即类型 的对应关系下，按情况证明是一种按情况定义，其中被“定义”的是证明而不是数据。

Lean 库中的 `Bool
` 类型是枚举类型的一个实例。

（为了运行这些例子，我们将它们放在一个名为 `Hidden` 的命名空间中，这样像 `Bool` 这样的名字就不会与标准库中的 `Bool
` 冲突。 这是必要的，因为这些类型是 Lean “prelude”的一部分，在系统启动时会自动导入。）

作为一个练习，你应该思考这些类型的引入和消去规则是做什么的。作为进一步的练习，我们建议在 `Bool` 类型上定义布尔运算 `and
`、`or
`、`not
`， 并验证常见的恒等式。注意，你可以使用 `match` 定义像 `and` 这样的二元运算：

同样，大多数恒等式可以通过引入合适的 `match`，然后使用 `rfl
` 来证明。
