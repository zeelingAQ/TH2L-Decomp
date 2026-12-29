package flixel.addons.transition;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTransitionableState {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.FlxTransitionableState.boot");
    }
    override function create():Void
    	{
    		super.create();
    		transitionIn();
    	}
    function createTransition(data:TransitionData):Transition
    	{
    		return switch (data.type)
    		{
    			case TILES: new Transition(data);
    			case FADE: new Transition(data);
    			default: null;
    		}
    	}
    override function destroy():Void
    	{
    		super.destroy();
    		transIn = null;
    		transOut = null;
    		_onExit = null;
    	}
    public function finishTransIn():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.FlxTransitionableState.finishTransIn");
    }
    function finishTransOut()
    	{
    		transOutFinished = true;

    		if (!_exiting)
    		{
    			closeSubState();
    		}

    		if (_onExit != null)
    		{
    			_onExit();
    		}
    	}
    function get_hasTransIn():Bool
    	{
    		return transIn != null && transIn.type != NONE;
    	}
    function get_hasTransOut():Bool
    	{
    		return transOut != null && transOut.type != NONE;
    	}
    public function new() {
        throw new haxe.Exception("TODO flixel.addons.transition.FlxTransitionableState.new");
    }
    override function startOutro(onOutroComplete:() -> Void)
    	{
    		if (!hasTransOut)
    			onOutroComplete();
    		else if (!_exiting)
    		{
    			// play the exit transition, and when it's done call FlxG.switchState
    			_exiting = true;
    			transitionOut(onOutroComplete);

    			if (skipNextTransOut)
    			{
    				skipNextTransOut = false;
    				finishTransOut();
    			}
    		}
    	}
    public function transitionIn():Void
    	{
    		if (transIn != null && transIn.type != NONE)
    		{
    			if (skipNextTransIn)
    			{
    				skipNextTransIn = false;
    				if (finishTransIn != null)
    				{
    					finishTransIn();
    				}
    				return;
    			}

    			var _trans = createTransition(transIn);

    			_trans.setStatus(FULL);
    			openSubState(_trans);

    			_trans.finishCallback = finishTransIn;
    			_trans.start(OUT);
    		}
    	}
    public function transitionOut(?OnExit:Void->Void):Void
    	{
    		_onExit = OnExit;
    		if (hasTransOut)
    		{
    			var _trans = createTransition(transOut);

    			_trans.setStatus(EMPTY);
    			openSubState(_trans);

    			_trans.finishCallback = finishTransOut;
    			_trans.start(IN);
    		}
    		else
    		{
    			_onExit();
    		}
    	}
}
