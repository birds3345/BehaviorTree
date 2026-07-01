local Types = require(script.Parent.Parent.Types)

return function<T>(param: Types.ChildParam<T>): Types.Node<T>
	local node: Types.Node<T>

	if param[1] then
		node = param[1]
	else
		node = param :: any
	end

	return node
end
