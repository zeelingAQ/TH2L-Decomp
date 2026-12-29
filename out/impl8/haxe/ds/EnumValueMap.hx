package haxe.ds;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class EnumValueMap {

    override function compare(k1:EnumValue, k2:EnumValue):Int {
    		var d = k1.getIndex() - k2.getIndex();
    		if (d != 0)
    			return d;
    		#if hl
    		var a1 = @:privateAccess Type._enumParameters(k1);
    		var a2 = @:privateAccess Type._enumParameters(k2);
    		var ld = a1.length - a2.length;
    		if (ld != 0)
    			return ld;
    		for (i in 0...a1.length) {
    			var d = compareArg(a1[i], a2[i]);
    			if (d != 0)
    				return d;
    		}
    		return 0;
    		#else
    		var p1 = k1.getParameters();
    		var p2 = k2.getParameters();
    		if (p1.length == 0 && p2.length == 0)
    			return 0;
    		return compareArgs(p1, p2);
    		#end
    	}
    public function compareArg():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.EnumValueMap.compareArg");
    }
    public function compareArgs():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.EnumValueMap.compareArgs");
    }
    override function copy():EnumValueMap<K, V> {
    		var copied = new EnumValueMap<K, V>();
    		copied.root = root;
    		return copied;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.EnumValueMap.new");
    }
}
