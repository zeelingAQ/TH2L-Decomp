package haxe.ds;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class List {

    public function add(item:T) {
    		var x = ListNode.create(item, null);
    		if (h == null)
    			h = x;
    		else
    			q.next = x;
    		q = x;
    		length++;
    	}
    public function clear():Void {
    		h = null;
    		q = null;
    		length = 0;
    	}
    public inline function iterator():ListIterator<T> {
    		return new ListIterator<T>(h);
    	}
    public function new(name:String = null, xflSymbolArguments:XFLSymbolArguments = null)
    	{
    		super(name, xflSymbolArguments != null ? xflSymbolArguments : XFLAssets.getInstance().createXFLSymbolArguments("fl.controls.List"));
    	}
    public function pop():Null<T> {
    		if (h == null)
    			return null;
    		var x = h.item;
    		h = h.next;
    		if (h == null)
    			q = null;
    		length--;
    		return x;
    	}
    public function push(item:T) {
    		var x = ListNode.create(item, h);
    		h = x;
    		if (q == null)
    			q = x;
    		length++;
    	}
    public function remove(v:T):Bool {
    		var prev:ListNode<T> = null;
    		var l = h;
    		while (l != null) {
    			if (l.item == v) {
    				if (prev == null)
    					h = l.next;
    				else
    					prev.next = l.next;
    				if (q == l)
    					q = prev;
    				length--;
    				return true;
    			}
    			prev = l;
    			l = l.next;
    		}
    		return false;
    	}
}
