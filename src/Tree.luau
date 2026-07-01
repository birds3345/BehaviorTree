local reduceToNode = require(script.Parent.Utils.reduceToNode)
local Types = require(script.Parent.Types)

return function<T>(child: Types.ChildParam<T>): Types.Tree<T>
	local rootNode = reduceToNode(child)

	local activeActions: Types.ActiveActions<T> = {}

	local function evaluate(blackboard: T): Types.Result
		local newActiveActions: Types.ActiveActions<T> = {}

		local result = rootNode:_evaluate(blackboard, activeActions, newActiveActions)

		for action, prevResult in activeActions do
			if action._finish and not newActiveActions[action] then
				action._finish(blackboard, prevResult)
			end
		end
		activeActions = newActiveActions

		return result
	end

	return {
		evaluate = evaluate,
	}
end
