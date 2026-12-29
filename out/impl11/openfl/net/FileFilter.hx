package openfl.net;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FileFilter {

    public function new(description:String, extension:String, macType:String = null)
    	{
    		this.description = description;
    		this.extension = extension;
    		this.macType = macType;
    	}
}
