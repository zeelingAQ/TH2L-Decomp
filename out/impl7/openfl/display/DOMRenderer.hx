package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DOMRenderer {

    @SuppressWarnings("checkstyle:Dynamic")
    	public function applyStyle(parent:DisplayObject, childElement:#if (js && html5 && !display) Element #else Dynamic #end):Void
    	{
    		#if (js && html5)
    		if (parent != null && childElement != null)
    		{
    			if (parent.__style == null || childElement.parentElement != element)
    			{
    				__initializeElement(parent, childElement);
    			}

    			parent.__style = childElement.style;

    			__updateClip(parent);
    			__applyStyle(parent, true, true, true);
    		}
    		#end
    	}
    public function __popMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.__popMask");
    }
    public function __popMaskObject():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.__popMaskObject");
    }
    public function __popMaskRect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.__popMaskRect");
    }
    public function __pushMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.__pushMask");
    }
    public function __pushMaskObject():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.__pushMaskObject");
    }
    public function __pushMaskRect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.__pushMaskRect");
    }
    public function __render():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.__render");
    }
    public function __renderDrawable():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.__renderDrawable");
    }
    public function __renderDrawableClear():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.__renderDrawableClear");
    }
    public function __setBlendMode():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.__setBlendMode");
    }
    public function __updateClip():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.__updateClip");
    }
    @SuppressWarnings("checkstyle:Dynamic")
    	public function applyStyle(parent:DisplayObject, childElement:#if (js && html5 && !display) Element #else Dynamic #end):Void
    	{
    		#if (js && html5)
    		if (parent != null && childElement != null)
    		{
    			if (parent.__style == null || childElement.parentElement != element)
    			{
    				__initializeElement(parent, childElement);
    			}

    			parent.__style = childElement.style;

    			__updateClip(parent);
    			__applyStyle(parent, true, true, true);
    		}
    		#end
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.boot");
    }
    @SuppressWarnings("checkstyle:Dynamic")
    	public function clearStyle(childElement:#if (js && html5 && !display) Element #else Dynamic #end):Void
    	{
    		#if (js && html5)
    		if (childElement != null && childElement.parentElement == element)
    		{
    			element.removeChild(childElement);
    		}
    		#end
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.new");
    }
}
