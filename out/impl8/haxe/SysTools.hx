package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SysTools {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO haxe.SysTools.boot");
    }
    public static function quoteUnixArg(argument:String):String {
    		// Based on cpython's shlex.quote().
    		// https://hg.python.org/cpython/file/a3f076d4f54f/Lib/shlex.py#l278
    public static function quoteWinArg(argument:String, escapeMetaCharacters:Bool):String {
    		// If there is no space, tab, back-slash, or double-quotes, and it is not an empty string.
    		if (!~/^(\/)?[^ \t\/\\"]+$/.match(argument)) {
    			// Based on cpython's subprocess.list2cmdline().
    			// https://hg.python.org/cpython/file/50741316dd3a/Lib/subprocess.py#l620
}
