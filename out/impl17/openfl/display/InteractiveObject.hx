package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class InteractiveObject {

    @:noCompletion private function __allowMouseFocus():Bool
    	{
    		return mouseEnabled && tabEnabled;
    	}
    @:noCompletion private override function __getInteractive(stack:Array<DisplayObject>):Bool
    	{
    		if (stack != null)
    		{
    			stack.push(this);

    			if (parent != null)
    			{
    				parent.__getInteractive(stack);
    			}
    		}

    		return true;
    	}
    @:noCompletion private function __hitTest(x:Float, y:Float, shapeFlag:Bool, stack:Array<DisplayObject>, interactiveOnly:Bool,
    			hitObject:DisplayObject):Bool
    	{
    		if (!hitObject.visible || __isMask || (interactiveOnly && !mouseEnabled)) return false;
    		return this.__hitTest(x, y, shapeFlag, stack, interactiveOnly, hitObject);
    	}
    @:noCompletion private function __tabTest(stack:Array<InteractiveObject>):Void
    	{
    		if (tabEnabled)
    		{
    			stack.push(this);
    		}
    	}
    private function get_tabEnabled():Bool;
    	private function get_tabIndex():Int;
    	private function set_accessibilityImplementation(value:flash.accessibility.AccessibilityImplementation):flash.accessibility.AccessibilityImplementation;
    	private function set_contextMenu(value:#if air flash.display.NativeMenu #else flash.ui.ContextMenu #end):#if air flash.display.NativeMenu #else flash.ui.ContextMenu #end;
    	private function set_doubleClickEnabled(value:Bool):Bool;
    	private function set_focusRect(value:Dynamic):Dynamic;
    	private function set_mouseEnabled(value:Bool):Bool;
    	private function set_needsSoftKeyboard(value:Bool):Bool;
    	private function set_softKeyboardInputAreaOfInterest(value:Rectangle):Rectangle;
    	private function set_tabEnabled(value:Bool):Bool;
    	private function set_tabIndex(value:Int):Int;
    	#end
    }
    #else
    typedef InteractiveObject = openfl.display.InteractiveObject;
    #end
    private function get_tabIndex():Int;
    	private function set_accessibilityImplementation(value:flash.accessibility.AccessibilityImplementation):flash.accessibility.AccessibilityImplementation;
    	private function set_contextMenu(value:#if air flash.display.NativeMenu #else flash.ui.ContextMenu #end):#if air flash.display.NativeMenu #else flash.ui.ContextMenu #end;
    	private function set_doubleClickEnabled(value:Bool):Bool;
    	private function set_focusRect(value:Dynamic):Dynamic;
    	private function set_mouseEnabled(value:Bool):Bool;
    	private function set_needsSoftKeyboard(value:Bool):Bool;
    	private function set_softKeyboardInputAreaOfInterest(value:Rectangle):Rectangle;
    	private function set_tabEnabled(value:Bool):Bool;
    	private function set_tabIndex(value:Int):Int;
    	#end
    }
    #else
    typedef InteractiveObject = openfl.display.InteractiveObject;
    #end
    public function new()
    	{
    		super();

    		doubleClickEnabled = false;
    		mouseEnabled = true;
    		needsSoftKeyboard = false;
    		__tabEnabled = null;
    		__tabIndex = -1;
    	}
    public function requestSoftKeyboard():Bool
    	{
    		openfl.utils._internal.Lib.notImplemented();
    		return false;
    	}
    private function set_tabEnabled(value:Bool):Bool;
    	private function set_tabIndex(value:Int):Int;
    	#end
    }
    #else
    typedef InteractiveObject = openfl.display.InteractiveObject;
    #end
    private function set_tabIndex(value:Int):Int;
    	#end
    }
    #else
    typedef InteractiveObject = openfl.display.InteractiveObject;
    #end
}
