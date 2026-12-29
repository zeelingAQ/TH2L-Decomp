package flixel;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxState {
    // ---- 字段（成员表实证，16 个）----
    public var create:Dynamic;
    public var draw:Dynamic;
    public var openSubState:Dynamic;
    public var closeSubState:Dynamic;
    public var resetSubState:Dynamic;
    public var destroy:Dynamic;
    public var switchTo:Dynamic;
    public var startOutro:Dynamic;
    public var onFocusLost:Dynamic;
    public var onFocus:Dynamic;
    public var onResize:Dynamic;
    public var tryUpdate:Dynamic;
    public var get_bgColor:Dynamic;
    public var set_bgColor:Dynamic;
    public var get_subStateOpened:Dynamic;
    public var get_subStateClosed:Dynamic;

    public function closeSubState():Void
    	{
    		_requestSubStateReset = true;
    	}
    public function create():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxState.create");
    }
    override function destroy():Void
    	{
    		_constructor = function():FlxState
    		{
    			throw "Attempting to resetState while the current state is destroyed";
    		};
    		FlxDestroyUtil.destroy(_subStateOpened);
    		FlxDestroyUtil.destroy(_subStateClosed);

    		if (subState != null)
    		{
    			subState.destroy();
    			subState = null;
    		}
    		super.destroy();
    	}
    override function draw():Void
    	{
    		if (persistentDraw || subState == null)
    			super.draw();

    		if (subState != null)
    			subState.draw();
    	}
    function get_bgColor():FlxColor
    	{
    		return FlxG.cameras.bgColor;
    	}
    function get_subStateClosed():FlxTypedSignal<FlxSubState->Void>
    	{
    		if (_subStateClosed == null)
    			_subStateClosed = new FlxTypedSignal<FlxSubState->Void>();

    		return _subStateClosed;
    	}
    function get_subStateOpened():FlxTypedSignal<FlxSubState->Void>
    	{
    		if (_subStateOpened == null)
    			_subStateOpened = new FlxTypedSignal<FlxSubState->Void>();

    		return _subStateOpened;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxState.new");
    }
    public function onFocus():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxState.onFocus");
    }
    public function onFocusLost():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxState.onFocusLost");
    }
    public function onResize():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxState.onResize");
    }
    public function openSubState(SubState:FlxSubState):Void
    	{
    		_requestSubStateReset = true;
    		_requestedSubState = SubState;
    	}
    public function resetSubState():Void
    	{
    		// Close the old state (if there is an old state)
    		if (subState != null)
    		{
    			if (subState.closeCallback != null)
    				subState.closeCallback();
    			if (_subStateClosed != null)
    				_subStateClosed.dispatch(subState);

    			if (destroySubStates)
    				subState.destroy();
    		}

    		// Assign the requested state (or set it to null)
    		subState = _requestedSubState;
    		_requestedSubState = null;

    		if (subState != null)
    		{
    			// Reset the input so things like "justPressed" won't interfere
    			if (!persistentUpdate)
    				FlxG.inputs.onStateSwitch();

    			subState._parentState = this;

    			if (!subState._created)
    			{
    				subState._created = true;
    				subState.create();
    			}
    			if (subState.openCallback != null)
    				subState.openCallback();
    			if (_subStateOpened != null)
    				_subStateOpened.dispatch(subState);
    		}
    	}
    function set_bgColor(Value:FlxColor):FlxColor
    	{
    		return FlxG.cameras.bgColor = Value;
    	}
    public function startOutro(onOutroComplete:()->Void)
    	{
    		onOutroComplete();
    	}
    public function switchTo():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxState.switchTo");
    }
    function tryUpdate(elapsed:Float):Void
    	{
    		if (persistentUpdate || subState == null)
    			update(elapsed);

    		if (_requestSubStateReset)
    		{
    			_requestSubStateReset = false;
    			resetSubState();
    		}
    		if (subState != null)
    		{
    			subState.tryUpdate(elapsed);
    		}
    	}
}
