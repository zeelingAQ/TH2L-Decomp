package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Shader {

    public function __clearUseArray():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Shader.__clearUseArray");
    }
    public function __createGLProgram():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Shader.__createGLProgram");
    }
    public function __createGLShader():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Shader.__createGLShader");
    }
    @:noCompletion private function __disable():Void
    	{
    		if (program != null)
    		{
    			__disableGL();
    		}
    	}
    public function __disableGL():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Shader.__disableGL");
    }
    public function __enable():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Shader.__enable");
    }
    public function __enableGL():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Shader.__enableGL");
    }
    public function __init():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Shader.__init");
    }
    public function __initGL():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Shader.__initGL");
    }
    public function __processGLData():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Shader.__processGLData");
    }
    @:noCompletion private function __update():Void
    	{
    		if (program != null)
    		{
    			__updateGL();
    		}
    	}
    @:noCompletion private function __updateFromBuffer(shaderBuffer:ShaderBuffer, bufferOffset:Int):Void
    	{
    		if (program != null)
    		{
    			__updateGLFromBuffer(shaderBuffer, bufferOffset);
    		}
    	}
    public function __updateGL():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Shader.__updateGL");
    }
    public function __updateGLFromBuffer():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Shader.__updateGLFromBuffer");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Shader.boot");
    }
    private function get_data():ShaderData;
    	private function get_precisionHint():ShaderPrecision;
    	private function set_byteCode(value:ByteArray):ByteArray;
    	private function set_data(value:ShaderData):ShaderData;
    	private function set_precisionHint(value:ShaderPrecision):ShaderPrecision;
    	#end
    }
    #else
    typedef Shader = openfl.display.Shader;
    #end
    @:noCompletion private function get_glFragmentSource():String
    	{
    		return __glFragmentSource;
    	}
    @:noCompletion private function get_glVertexSource():String
    	{
    		return __glVertexSource;
    	}
    public function new(code:ByteArray = null)
    	{
    		byteCode = code;
    		precisionHint = FULL;

    		__glSourceDirty = true;
    		__numPasses = 1;
    		__data = new ShaderData(code);
    	}
    private function set_data(value:ShaderData):ShaderData;
    	private function set_precisionHint(value:ShaderPrecision):ShaderPrecision;
    	#end
    }
    #else
    typedef Shader = openfl.display.Shader;
    #end
    public function set_glFragmentSource():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Shader.set_glFragmentSource");
    }
    public function set_glVertexSource():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Shader.set_glVertexSource");
    }
}
