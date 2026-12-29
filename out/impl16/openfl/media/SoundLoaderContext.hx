package openfl.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SoundLoaderContext {

    public function new(bufferTime:Float = 1000, checkPolicyFile:Bool = false)
    	{
    		this.bufferTime = bufferTime;
    		this.checkPolicyFile = checkPolicyFile;
    	}
}
