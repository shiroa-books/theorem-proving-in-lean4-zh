#import "@preview/shiroa:0.4.0": *

#show: book

#book-meta(
  title: "Lean 4 定理证明",
  authors: ("Jeremy Avigad", "Leonardo de Moura", "Soonho Kong", "Sebastian Ullrich"),
  repository: "https://github.com/Lean-zh/tp-lean-zh",
  summary: [
    - #prefix-chapter("chapters/00-preface.typ")[Preface]
    = 1. 简介
    - #chapter("chapters/01-intro.typ")[1. 简介]
    - #chapter("chapters/01-intro/01-computers-and-theorem-proving.typ")[1.1. 计算机和定理证明]
    - #chapter("chapters/01-intro/02-about-lean.typ")[1.2. 关于 Lean]
    - #chapter("chapters/01-intro/03-about-this-book.typ")[1.3. 关于本书]
    - #chapter("chapters/01-intro/04-acknowledgments.typ")[1.4. 致谢]
    = 2. 依值类型论
    - #chapter("chapters/02-dependent-type-theory.typ")[2. 依值类型论]
    - #chapter("chapters/02-dependent-type-theory/01-simple-type-theory.typ")[2.1. 简单类型论]
    - #chapter("chapters/02-dependent-type-theory/02-types-as-objects.typ")[2.2. 类型作为对象]
    - #chapter("chapters/02-dependent-type-theory/03-function-abstraction-and-evaluation.typ")[2.3. 函数抽象和求值]
    - #chapter("chapters/02-dependent-type-theory/04-definitions.typ")[2.4. 定义]
    - #chapter("chapters/02-dependent-type-theory/05-local-definitions.typ")[2.5. 局部定义]
    - #chapter("chapters/02-dependent-type-theory/06-variables-and-sections.typ")[2.6. 变量和小节]
    - #chapter("chapters/02-dependent-type-theory/07-namespaces.typ")[2.7. 命名空间]
    - #chapter("chapters/02-dependent-type-theory/08-what-makes-dependent-type-theory-dependent.typ")[2.8. 依值类型论“依赖”着什么？]
    - #chapter("chapters/02-dependent-type-theory/09-implicit-arguments.typ")[2.9. 隐参数]
    = 3. 命题与证明
    - #chapter("chapters/03-propositions-and-proofs.typ")[3. 命题与证明]
    - #chapter("chapters/03-propositions-and-proofs/01-propositions-as-types.typ")[3.1. 命题即类型]
    - #chapter("chapters/03-propositions-and-proofs/02-working-with-propositions-as-types.typ")[3.2. 使用命题作为类型]
    - #chapter("chapters/03-propositions-and-proofs/03-propositional-logic.typ")[3.3. 命题逻辑]
    - #chapter("chapters/03-propositions-and-proofs/04-introducing-auxiliary-subgoals.typ")[3.4. 引入辅助子目标]
    - #chapter("chapters/03-propositions-and-proofs/05-classical-logic.typ")[3.5. 经典逻辑]
    - #chapter("chapters/03-propositions-and-proofs/06-examples-of-propositional-validities.typ")[3.6. 命题有效性的例子]
    - #chapter("chapters/03-propositions-and-proofs/07-propositions-and-proofs-exercises.typ")[3.7. 练习]
    = 4. 量词与相等
    - #chapter("chapters/04-quantifiers-and-equality.typ")[4. 量词与相等]
    - #chapter("chapters/04-quantifiers-and-equality/01-the-universal-quantifier.typ")[4.1. 全称量词]
    - #chapter("chapters/04-quantifiers-and-equality/02-equality.typ")[4.2. 相等]
    - #chapter("chapters/04-quantifiers-and-equality/03-calculational-proofs.typ")[4.3. 计算证明]
    - #chapter("chapters/04-quantifiers-and-equality/04-the-existential-quantifier.typ")[4.4. 存在量词]
    - #chapter("chapters/04-quantifiers-and-equality/05-more-on-the-proof-language.typ")[4.5. 更多关于证明语言的内容]
    - #chapter("chapters/04-quantifiers-and-equality/06-quantifiers-and-equality-exercises.typ")[4.6. 练习]
    = 5. 证明策略
    - #chapter("chapters/05-tactics.typ")[5. 证明策略]
    - #chapter("chapters/05-tactics/01-entering-tactic-mode.typ")[5.1. 进入策略模式]
    - #chapter("chapters/05-tactics/02-basic-tactics.typ")[5.2. 基本策略]
    - #chapter("chapters/05-tactics/03-more-tactics.typ")[5.3. 更多策略]
    - #chapter("chapters/05-tactics/04-structuring-tactic-proofs.typ")[5.4. 结构化策略证明]
    - #chapter("chapters/05-tactics/05-tactic-combinators.typ")[5.5. 策略组合子]
    - #chapter("chapters/05-tactics/06-rewriting.typ")[5.6. 重写]
    - #chapter("chapters/05-tactics/07-using-the-simplifier.typ")[5.7. 使用简化器]
    - #chapter("chapters/05-tactics/08-split-tactic.typ")[5.8. 分解策略 (Split Tactic)]
    - #chapter("chapters/05-tactics/09-extensible-tactics.typ")[5.9. 可扩展策略 (Extensible Tactics)]
    - #chapter("chapters/05-tactics/10-tactics-exercises.typ")[5.10. 练习]
    = 6. 与 Lean 交互
    - #chapter("chapters/06-interacting-with-lean.typ")[6. 与 Lean 交互]
    - #chapter("chapters/06-interacting-with-lean/01-messages.typ")[6.1. 消息]
    - #chapter("chapters/06-interacting-with-lean/02-importing-files.typ")[6.2. 导入文件]
    - #chapter("chapters/06-interacting-with-lean/03-more-on-sections.typ")[6.3. 小节（续）]
    - #chapter("chapters/06-interacting-with-lean/04-more-on-namespaces.typ")[6.4. 命名空间（续）]
    - #chapter("chapters/06-interacting-with-lean/05-attributes.typ")[6.5. 属性]
    - #chapter("chapters/06-interacting-with-lean/06-more-on-implicit-arguments.typ")[6.6. 隐参数（续）]
    - #chapter("chapters/06-interacting-with-lean/07-notation.typ")[6.7. 符号]
    - #chapter("chapters/06-interacting-with-lean/08-coercions.typ")[6.8. 强制转换]
    - #chapter("chapters/06-interacting-with-lean/09-displaying-information.typ")[6.9. 显示信息]
    - #chapter("chapters/06-interacting-with-lean/10-setting-options.typ")[6.10. 设置选项]
    - #chapter("chapters/06-interacting-with-lean/11-using-the-library.typ")[6.11. 使用库]
    - #chapter("chapters/06-interacting-with-lean/12-auto-bound-implicit-arguments.typ")[6.12. 自动绑定隐式参数]
    - #chapter("chapters/06-interacting-with-lean/13-implicit-lambdas.typ")[6.13. 隐式 Lambda]
    - #chapter("chapters/06-interacting-with-lean/14-sugar-for-simple-functions.typ")[6.14. 简单函数的语法糖]
    - #chapter("chapters/06-interacting-with-lean/15-named-arguments.typ")[6.15. 命名参数]
    = 7. 归纳类型
    - #chapter("chapters/07-inductive-types.typ")[7. 归纳类型]
    - #chapter("chapters/07-inductive-types/01-enumerated-types.typ")[7.1. 枚举类型]
    - #chapter("chapters/07-inductive-types/02-constructors-with-arguments.typ")[7.2. 带参数的构造子]
    - #chapter("chapters/07-inductive-types/03-inductively-defined-propositions.typ")[7.3. 归纳定义的命题]
    - #chapter("chapters/07-inductive-types/04-defining-the-natural-numbers.typ")[7.4. 定义自然数]
    - #chapter("chapters/07-inductive-types/05-other-recursive-data-types.typ")[7.5. 其他递归数据类型]
    - #chapter("chapters/07-inductive-types/06-tactics-for-inductive-types.typ")[7.6. 归纳类型的策略]
    - #chapter("chapters/07-inductive-types/07-inductive-families.typ")[7.7. 归纳族]
    - #chapter("chapters/07-inductive-types/08-axiomatic-details.typ")[7.8. 公理化细节]
    - #chapter("chapters/07-inductive-types/09-mutual-and-nested-inductive-types.typ")[7.9. 相互和嵌套的归纳类型]
    - #chapter("chapters/07-inductive-types/10-inductive-types-exercises.typ")[7.10. 练习]
    = 8. 归纳和递归
    - #chapter("chapters/08-induction-and-recursion.typ")[8. 归纳和递归]
    - #chapter("chapters/08-induction-and-recursion/01-pattern-matching.typ")[8.1. 模式匹配]
    - #chapter("chapters/08-induction-and-recursion/02-wildcards-and-overlapping-patterns.typ")[8.2. 通配符和重叠模式]
    - #chapter("chapters/08-induction-and-recursion/03-structural-recursion-and-induction.typ")[8.3. 结构化递归和归纳]
    - #chapter("chapters/08-induction-and-recursion/04-local-recursive-declarations.typ")[8.4. 局部递归声明]
    - #chapter("chapters/08-induction-and-recursion/05-well-founded-recursion-and-induction.typ")[8.5. 良基递归和归纳]
    - #chapter("chapters/08-induction-and-recursion/06-functional-induction.typ")[8.6. 函数归纳]
    - #chapter("chapters/08-induction-and-recursion/07-mutual-recursion.typ")[8.7. 相互递归]
    - #chapter("chapters/08-induction-and-recursion/08-dependent-pattern-matching.typ")[8.8. 依赖模式匹配]
    - #chapter("chapters/08-induction-and-recursion/09-inaccessible-patterns.typ")[8.9. 不可访问模式]
    - #chapter("chapters/08-induction-and-recursion/10-match-expressions.typ")[8.10. 匹配表达式]
    - #chapter("chapters/08-induction-and-recursion/11-induction-and-recursion-exercises.typ")[8.11. 练习]
    = 9. 结构体和记录
    - #chapter("chapters/09-structures-and-records.typ")[9. 结构体和记录]
    - #chapter("chapters/09-structures-and-records/01-declaring-structures.typ")[9.1. 声明结构体]
    - #chapter("chapters/09-structures-and-records/02-objects.typ")[9.2. 对象]
    - #chapter("chapters/09-structures-and-records/03-inheritance.typ")[9.3. 继承]
    = 10. 类型类
    - #chapter("chapters/10-type-classes.typ")[10. 类型类]
    - #chapter("chapters/10-type-classes/01-chaining-instances.typ")[10.1. 链接实例]
    - #chapter("chapters/10-type-classes/02-tostring.typ")[10.2. ToString 方法]
    - #chapter("chapters/10-type-classes/03-numerals.typ")[10.3. 数值]
    - #chapter("chapters/10-type-classes/04-output-parameters.typ")[10.4. 输出参数]
    - #chapter("chapters/10-type-classes/05-default-instances.typ")[10.5. 默认实例]
    - #chapter("chapters/10-type-classes/06-local-instances.typ")[10.6. 局部实例]
    - #chapter("chapters/10-type-classes/07-scoped-instances.typ")[10.7. 作用域实例]
    - #chapter("chapters/10-type-classes/08-decidable-propositions.typ")[10.8. 可判定的命题]
    - #chapter("chapters/10-type-classes/09-managing-type-class-inference.typ")[10.9. 管理类型类推导]
    - #chapter("chapters/10-type-classes/10-coercions-using-type-classes.typ")[10.10. 使用类型类的强制转换]
    = 11. 转换策略模式
    - #chapter("chapters/11-conv.typ")[11. 转换策略模式]
    - #chapter("chapters/11-conv/01-basic-navigation-and-rewriting.typ")[11.1. 基本导航和重写]
    - #chapter("chapters/11-conv/02-pattern-matching-conv.typ")[11.2. 模式匹配]
    - #chapter("chapters/11-conv/03-structuring-conversion-tactics.typ")[11.3. 结构化转换策略]
    - #chapter("chapters/11-conv/04-other-tactics-inside-conversion-mode.typ")[11.4. 转换模式中的其他策略]
    = 12. 公理与计算
    - #chapter("chapters/12-axioms-and-computation.typ")[12. 公理与计算]
    - #chapter("chapters/12-axioms-and-computation/01-historical-and-philosophical-context.typ")[12.1. 历史与哲学背景]
    - #chapter("chapters/12-axioms-and-computation/02-propositional-extensionality.typ")[12.2. 命题外延性]
    - #chapter("chapters/12-axioms-and-computation/03-function-extensionality.typ")[12.3. 函数外延性]
    - #chapter("chapters/12-axioms-and-computation/04-quotients.typ")[12.4. 商]
    - #chapter("chapters/12-axioms-and-computation/05-choice.typ")[12.5. 选择公理]
    - #chapter("chapters/12-axioms-and-computation/06-the-law-of-the-excluded-middle.typ")[12.6. 排中律]
  ],
)

// re-export page template and helpers
#import "/templates/page.typ": project
#import "/templates/helpers.typ": lean-output, example-file, callout
#let book-page = project
#let cross-link = cross-link
