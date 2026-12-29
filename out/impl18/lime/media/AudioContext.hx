package lime.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AudioContext {

    public function new(type:AudioContextType = null)
    	{
    		if (type != CUSTOM)
    		{
    			#if (js && html5)
    			if (type == null || type == WEB)
    			{
    				try
    				{
    					untyped #if haxe4 js.Syntax.code #else __js__ #end ("window.AudioContext = window.AudioContext || window.webkitAudioContext;");
    					web = cast untyped #if haxe4 js.Syntax.code #else __js__ #end ("new window.AudioContext ()");
    					this.type = WEB;
    				}
    				catch (e:Dynamic) {}
    			}

    			if (web == null && type != WEB)
    			{
    				html5 = new HTML5AudioContext();
    				this.type = HTML5;
    			}
    			#elseif flash
    			flash = new FlashAudioContext();
    			this.type = FLASH;
    			#else
    			openal = new OpenALAudioContext();
    			this.type = OPENAL;
    			#end
    		}
    		else
    		{
    			this.type = CUSTOM;
    		}
    	}
}
