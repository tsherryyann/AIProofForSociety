import Lake
open Lake DSL

--钓鱼岛主权Lean4形式化工程(框架文档§15目录结构)
--模块:Concepts(本体层)·Evidence/(证据层)·Law/(法律规则层)
package «DiaoyuLean» where

@[default_target]
lean_lib DiaoyuLean where
  roots := #[`DiaoyuLean, `Concepts, `Evidence, `History, `Law, `Proofs, `CounterArguments]
