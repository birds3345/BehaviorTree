local Types = require(script.Parent.Parent.Types)
local NodeType = require(script.Parent.Parent.Enums.NodeType)

type Param<T> = Types.Evaluate<T> | {
	evaluate: Types.Evaluate<T>,
	start: (blackboard: T) -> ()?,
	finish: (blackboard: T, result: Types.Result) -> ()?,
}

return function<T>(param: Param<T>): Types.Action<T>
	local evaluate
	local start
	local finish

	if typeof(param) == "table" then
		evaluate = param.evaluate

		start = param.start
		finish = param.finish
	else
		evaluate = param
	end

	local function eval(self: Types.Action<T>, blackboard: T, lastActive: Types.ActiveActions<T>, active: Types.ActiveActions<T>): Types.Result
		if start and not lastActive[self] then
			start(blackboard)
		end

		local result = evaluate(blackboard)
		active[self] = result

		return result
	end

	return {
		_evaluate = eval,
		_start = start,
		_finish = finish,

		_nodeType = NodeType.Action,
	} :: any
end
