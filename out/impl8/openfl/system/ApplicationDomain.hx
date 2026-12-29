package openfl.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ApplicationDomain {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.system.ApplicationDomain.boot");
    }
    public function getDefinition(name:String):Class<Dynamic>
    	{
    		return Lib.getDefinitionByName(name);
    	}
    public function hasDefinition(name:String):Bool
    	{
    		return Lib.getDefinitionByName(name) != null;
    	}
    public function new(parentDomain:ApplicationDomain = null)
    	{
    		if (parentDomain != null)
    		{
    			this.parentDomain = parentDomain;
    		}
    		else
    		{
    			this.parentDomain = currentDomain;
    		}
    	}
}
