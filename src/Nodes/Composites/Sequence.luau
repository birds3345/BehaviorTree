--!nolint LocalShadow

local Result = require(script.Parent.Parent.Parent.Enums.Result)
local Types = require(script.Parent.Parent.Parent.Types)
local NodeType = require(script.Parent.Parent.Parent.Enums.NodeType)

return function<T>(children: { Types.Node<T> }): Types.Sequence<T>
	local function evaluate(_, blackboard: T, lastActive: Types.ActiveActions<T>, active: Types.ActiveActions<T>): Types.Result
		for _, child in children do
			local result = child:_evaluate(blackboard, lastActive, active)

			if result == Result.Failure or result == Result.Running then
				return result
			end
		end

		return Result.Success
	end

	return {
		_evaluate = evaluate,
		_nodeType = NodeType.Sequence,
	}
end
