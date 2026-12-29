package crowplexus.hscript;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class EnumValue {

    public function compare(other: EnumValue): Bool {
    		if (enumName != other.enumName || name != other.name)
    			return false;
    		if (args == null && other.args == null)
    			return true;
    		if (args == null || other.args == null)
    			return false;
    		if (args.length != other.args.length)
    			return false;

    		for (i in 0...args.length) {
    			// TODO: allow deep comparison, like arrays
    			if (args[i] != other.args[i])
    				return false;
    		}

    		return true;
    	}
    public inline function getConstructorArgs(): Array<Dynamic>
    		return this.args != null ? this.args : [];

    	public function compare(other: EnumValue): Bool {
    		if (enumName != other.enumName || name != other.name)
    			return false;
    		if (args == null && other.args == null)
    			return true;
    		if (args == null || other.args == null)
    			return false;
    		if (args.length != other.args.length)
    			return false;

    		for (i in 0...args.length) {
    			// TODO: allow deep comparison, like arrays
    			if (args[i] != other.args[i])
    				return false;
    		}

    		return true;
    	}
    public inline function getEnumName(): String
    		return this.enumName;

    	public inline function getConstructorArgs(): Array<Dynamic>
    		return this.args != null ? this.args : [];

    	public function compare(other: EnumValue): Bool {
    		if (enumName != other.enumName || name != other.name)
    			return false;
    		if (args == null && other.args == null)
    			return true;
    		if (args == null || other.args == null)
    			return false;
    		if (args.length != other.args.length)
    			return false;

    		for (i in 0...args.length) {
    			// TODO: allow deep comparison, like arrays
    			if (args[i] != other.args[i])
    				return false;
    		}

    		return true;
    	}
    public function new(enumName: String, name: String, index: Int, ?args: Array<Dynamic>) {
    		this.enumName = enumName;
    		this.name = name;
    		this.index = index;
    		this.args = args;
    	}
    public function toString(): String {
    		if (args == null)
    			return enumName + "." + name;
    		return enumName + "." + name + "(" + [for (arg in args) arg].join(", ") + ")";
    	}
}
