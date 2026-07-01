# Behavior Tree
A lightweight implementation of behavior trees.

# Example
```luau
local BehaviorTree = require(path.to.BehaviorTree)
local Tree = BehaviorTree.Tree
local Action = BehaviorTree.Action
local Selector = BehaviorTree.Selector
local Sequence = BehaviorTree.Sequence
local Condition = BehaviorTree.Condition
local Result = BehaviorTree.Result

local tree = Tree {
    Selector {
        Sequence {
            Condition(function()
                return if entity.hunger <= 30 then Result.Success else Result.Failure
            end),

            Action(function()
                entity:eat()
                return Result.Success
            end),
        },

        Sequence {
             Condition(function()
                 return if entity.tired then Result.Success else Result.Failure
             end),

             Action({
                 start = function()
                 end,

                 evaluate = function()
                     return Result.Running
                 end,
             })
        }
    }
}
```
