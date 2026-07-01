local NodeType = require(script.Enums.NodeType)
local Action = require(script.Nodes.Action)
local Condition = require(script.Nodes.Condition)
local Selector = require(script.Nodes.Composites.Selector)
local Sequence = require(script.Nodes.Composites.Sequence)
local Result = require(script.Enums.Result)
local Inverter = require(script.Nodes.Decorators.Inverter)
local Tree = require(script.Tree)

local Types = require(script.Types)

export type Result = Types.Result
export type NodeType = Types.NodeType

export type Evaluate<T> = Types.Evaluate<T>

export type Node<T> = Types.Node<T>

export type Action<T> = Types.Action<T>
export type Condition<T> = Types.Condition<T>
export type Sequence<T> = Types.Sequence<T>
export type Selector<T> = Types.Selector<T>

export type Tree<T> = Types.Tree<T>

return {
	Tree = Tree,

	Action = Action,
	Condition = Condition,

	Sequence = Sequence,
	Selector = Selector,

	Inverter = Inverter,

	Result = Result,
	NodeType = NodeType,
}
