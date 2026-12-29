package crowplexus.iris;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class IrisConfig {

    public static function from(d: AutoIrisConfig): IrisConfig {
    		if (d != null && Std.isOfType(d, IrisConfig))
    			return d;
    		var d: RawIrisConfig = cast d;
    		return new IrisConfig(d.name, d.autoRun, d.autoPreset, d.localBlocklist);
    	}
    public function new(name: String, autoRun: Bool = true, autoPreset: Bool = true, ?localBlocklist: Array<String>) {
    		this.name = name;
    		this.autoRun = autoRun;
    		this.autoPreset = autoPreset;
    		if (localBlocklist != null)
    			this.localBlocklist = localBlocklist;
    	}
}
