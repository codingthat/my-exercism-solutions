class TreeNode:
	var datum = null
	var left = null
	var right = null

	func _init(d, l = null, r = null):
		datum = d
		left = l
		right = r


class BinarySearchTree:
	var _root: TreeNode
	func _init(new_data):
		for new_value in new_data:
			if not _root:
				_root = TreeNode.new(new_value)
				continue
			insert(_root, new_value)

	func insert(tree: TreeNode, new_value: int):
		if !tree: return TreeNode.new(new_value)
		if new_value <= tree.datum:
			tree.left = insert(tree.left, new_value)
		else:
			tree.right = insert(tree.right, new_value)
		return tree

	func data():
		return _root

	func sorted_data(tree = _root):
		if not tree: return []
		if not tree.left and not tree.right: return [tree.datum]
		var out = []
		if tree.left:
			out = sorted_data(tree.left)
		out.append(tree.datum)
		if tree.right:
			out.append_array(sorted_data(tree.right))
		return out
