package psychlua;

// 反编译移植：方法名与顺序来自官方 exe；方法体来自 /home/user/psych-1.0.4/source/psychlua/ShaderFunctions.hx 的同名方法（逐字搬运，未做语义改写）。
// 命中 1 / 5，未命中 4（见文件尾 TODO）。

class ShaderFunctions {
    	public static function getShader(obj:String):FlxRuntimeShader
    	{
    		var split:Array<String> = obj.split('.');
    		var target:FlxSprite = null;
    		if(split.length > 1) target = LuaUtils.getVarInArray(LuaUtils.getPropertyLoop(split), split[split.length-1]);
    		else target = LuaUtils.getObjectDirectly(split[0]);
    
    		if(target == null)
    		{
    			FunkinLua.luaTrace('Error on getting shader: Object $obj not found', false, false, FlxColor.RED);
    			return null;
    		}
    		return cast (target.shader, FlxRuntimeShader);
    	}

    public function shaderErrorKey():Dynamic {
        throw new haxe.Exception("TODO ShaderFunctions.shaderErrorKey");
    }

    public function clearShaderErrorOnce():Dynamic {
        throw new haxe.Exception("TODO ShaderFunctions.clearShaderErrorOnce");
    }

    public function traceShaderErrorOnce():Dynamic {
        throw new haxe.Exception("TODO ShaderFunctions.traceShaderErrorOnce");
    }

    public function boot():Dynamic {
        throw new haxe.Exception("TODO ShaderFunctions.boot");
    }

}
