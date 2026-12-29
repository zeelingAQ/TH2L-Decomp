package haxe.ds;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TreeNode {

    public function new(l, k, v, r, h = -1) {
    		left = l;
    		key = k;
    		value = v;
    		right = r;
    		if (h == -1)
    			_height = (left.get_height() > right.get_height() ? left.get_height() : right.get_height()) + 1;
    		else
    			_height = h;
    	}
    public function toString() {
    		return root == null ? "[]" : '[${root.toString()}]';
    	}
}
