export type Result = number
export type NodeType = number

export type ActiveActions<T> = { [Action<T>]: Result }
export type Evaluate<T> = (blackboard: T) -> Result

export type ChildParam<T> = Node<T> | { Node<T> }

export type Node<T> = {
	_evaluate: (self: Node<T>, blackboard: T, lastActiveActions: ActiveActions<T>, activeActions: ActiveActions<T>) -> Result,

	_nodeType: NodeType,
}

export type Action<T> = {
	_start: (blackboard: T) -> ()?,
	_finish: (blackboard: T, result: Result) -> ()?,
} & Node<T>

export type Condition<T> = {
} & Node<T>


export type Sequence<T> = {
} & Node<T>

export type Selector<T> = {
} & Node<T>


export type Inverter<T> = {
} & Node<T>

export type Tree<T> = {
	evaluate: Evaluate<T>,
}

return nil
