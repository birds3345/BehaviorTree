local Result = require(script.Parent.Parent.Parent.Enums.Result)
local Types = require(script.Parent.Parent.Parent.Types)
local NodeType = require(script.Parent.Parent.Parent.Enums.NodeType)

local reduceToNode = require(script.Parent.Parent.Parent.Utils.reduceToNode)

return function<T>(child: Types.ChildParam<T>): Types.Inverter<T>
	local node = reduceToNode(child)

	local function eval(_, blackboard: T, lastAction: Types.ActiveActions<T>, actions: Types.ActiveActions<T>): Types.Result
		local result = node:_evaluate(blackboard, lastAction, actions)

		if result == Result.Failure then
			return Result.Success

		elseif result == Result.Success then
			return Result.Failure

		end

		return Result.Running
	end

	return {
		_evaluate = eval,
		_nodeType = NodeType.Inverter,
	}
end
