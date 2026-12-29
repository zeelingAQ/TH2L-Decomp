package haxe.ds;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BalancedTree {

    public function balance():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.BalancedTree.balance");
    }
    public function clear():Void {
    		root = null;
    	}
    public function compare():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.BalancedTree.compare");
    }
    public function copy():BalancedTree<K, V> {
    		var copied = new BalancedTree<K, V>();
    		copied.root = root;
    		return copied;
    	}
    public function exists(key:K) {
    		var node = root;
    		while (node != null) {
    			var c = compare(key, node.key);
    			if (c == 0)
    				return true;
    			else if (c < 0)
    				node = node.left;
    			else
    				node = node.right;
    		}
    		return false;
    	}
    public function get(key:K):Null<V> {
    		var node = root;
    		while (node != null) {
    			var c = compare(key, node.key);
    			if (c == 0)
    				return node.value;
    			if (c < 0)
    				node = node.left;
    			else
    				node = node.right;
    		}
    		return null;
    	}
    public function iterator():Iterator<V> {
    		var ret = [];
    		iteratorLoop(root, ret);
    		return ret.iterator();
    	}
    public function iteratorLoop():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.BalancedTree.iteratorLoop");
    }
    public function keyValueIterator():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.BalancedTree.keyValueIterator");
    }
    public function keys():Iterator<K> {
    		var ret = [];
    		keysLoop(root, ret);
    		return ret.iterator();
    	}
    public function keysLoop():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.BalancedTree.keysLoop");
    }
    public function merge():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.BalancedTree.merge");
    }
    public function minBinding():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.BalancedTree.minBinding");
    }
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
    public function remove(key:K) {
    		try {
    			root = removeLoop(key, root);
    			return true;
    		} catch (e:String) {
    			return false;
    		}
    	}
    public function removeLoop():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.BalancedTree.removeLoop");
    }
    public function removeMinBinding():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.BalancedTree.removeMinBinding");
    }
    public function set(key:K, value:V) {
    		root = setLoop(key, value, root);
    	}
    public function setLoop():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.BalancedTree.setLoop");
    }
    public function toString() {
    		return root == null ? "[]" : '[${root.toString()}]';
    	}
}
