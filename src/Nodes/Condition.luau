local Result = require(script.Parent.Parent.Enums.Result)
local Types = require(script.Parent.Parent.Types)
local NodeType = require(script.Parent.Parent.Enums.NodeType)

return function<T>(evaluate: (blackboard: T) -> Types.Result): Types.Condition<T>
	local function eval(_, blackboard: T): Types.Result
		local result = evaluate(blackboard)
		if result == Result.Failure then
			return result
		end

		return Result.Success
	end

	return {
		_evaluate = eval,
		_nodeType = NodeType.Condition,
	}
end
