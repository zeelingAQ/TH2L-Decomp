package lime.app;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Module {

    @:noCompletion private function __registerLimeModule(application:Application):Void {}
    @:noCompletion private function __unregisterLimeModule(application:Application):Void {}
    public function new(m) {
    		this.m = m;
    	}
}
