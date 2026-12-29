package haxe.ds;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class List {

    public function add():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.List.add");
    }
    public function clear():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.List.clear");
    }
    public function iterator():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.List.iterator");
    }
    public function new(name:String = null, xflSymbolArguments:XFLSymbolArguments = null)
    	{
    		super(name, xflSymbolArguments != null ? xflSymbolArguments : XFLAssets.getInstance().createXFLSymbolArguments("fl.controls.List"));
    	}
    public function pop():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.List.pop");
    }
    public function push():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.List.push");
    }
    public function remove():Dynamic {
        throw new haxe.Exception("TODO haxe.ds.List.remove");
    }
}
