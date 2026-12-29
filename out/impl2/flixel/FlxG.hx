package flixel;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxG {
    // ---- 字段（成员表实证，31 个）----
    public var updateFramerate:Dynamic;
    public var drawFramerate:Dynamic;
    public var scaleMode:Dynamic;
    public var mouse:Dynamic;
    public var resizeGame:Dynamic;
    public var resizeWindow:Dynamic;
    public var resetGame:Dynamic;
    public var switchState:Dynamic;
    public var canSwitchTo:Dynamic;
    public var resetState:Dynamic;
    public var overlap:Dynamic;
    public var pixelPerfectOverlap:Dynamic;
    public var collide:Dynamic;
    public var addChildBelowMouse:Dynamic;
    public var removeChild:Dynamic;
    public var addPostProcess:Dynamic;
    public var removePostProcess:Dynamic;
    public var openURL:Dynamic;
    public var init:Dynamic;
    public var initRenderMethod:Dynamic;
    public var initSave:Dynamic;
    public var reset:Dynamic;
    public var set_scaleMode:Dynamic;
    public var set_mouse:Dynamic;
    public var set_updateFramerate:Dynamic;
    public var set_drawFramerate:Dynamic;
    public var get_fullscreen:Dynamic;
    public var set_fullscreen:Dynamic;
    public var get_stage:Dynamic;
    public var get_state:Dynamic;
    public var get_onMobile:Dynamic;

    public function addChildBelowMouse():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxG.addChildBelowMouse");
    }
    public function addPostProcess():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxG.addPostProcess");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxG.boot");
    }
    public function canSwitchTo():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxG.canSwitchTo");
    }
    public static inline function collide(?objectOrGroup1:FlxBasic, ?objectOrGroup2:FlxBasic, ?notifyCallback:Dynamic->Dynamic->Void):Bool
    	{
    		return overlap(objectOrGroup1, objectOrGroup2, notifyCallback, FlxObject.separate);
    	}
    static function get_fullscreen():Bool
    	{
    		return stage.displayState == StageDisplayState.FULL_SCREEN || stage.displayState == StageDisplayState.FULL_SCREEN_INTERACTIVE;
    	}
    static inline function get_onMobile():Bool
    	{
    		return #if js
    			html5.onMobile
    		#elseif mobile
    			true
    		#else
    			false
    		#end;
    	}
    static inline function get_stage():Stage
    	{
    		return Lib.current.stage;
    	}
    static inline function get_state():FlxState
    	{
    		return game._state;
    	}
    static function init(game:FlxGame, width:Int, height:Int):Void
    	{
    		if (width < 0)
    			width = -width;
    		if (height < 0)
    			height = -height;

    		FlxG.game = game;
    		FlxG.width = width;
    		FlxG.height = height;

    		initRenderMethod();
    		#if FLX_OPENGL_AVAILABLE
    		// Query once when window is created and cache for later
    		bitmap.get_maxTextureSize();
    		#end

    		FlxG.initialWidth = width;
    		FlxG.initialHeight = height;

    		resizeGame(Lib.current.stage.stageWidth, Lib.current.stage.stageHeight);

    		// Instantiate inputs
    		#if FLX_KEYBOARD
    		keys = inputs.addInput(new FlxKeyboard());
    		#end

    		#if FLX_MOUSE
    		mouse = inputs.addInput(new FlxMouse(game._inputContainer));
    		#end

    		#if FLX_TOUCH
    		touches = inputs.addInput(new FlxTouchManager());
    		#end

    		#if FLX_GAMEPAD
    		gamepads = inputs.addInput(new FlxGamepadManager());
    		#end

    		#if android
    		android = inputs.addInput(new FlxAndroidKeys());
    		#end

    		#if FLX_ACCELEROMETER
    		accelerometer = new FlxAccelerometer();
    		#end

    		#if FLX_SAVE
    		initSave();
    		#end

    		plugins = new PluginFrontEnd();
    		vcr = new VCRFrontEnd();

    		#if FLX_SOUND_SYSTEM
    		sound = new SoundFrontEnd();
    		#end

    		assets.onChange.add(()->bitmap.onAssetsReload(new Event(Event.CHANGE)));
    	}
    static function initRenderMethod():Void
    	{
    		#if !flash
    		renderMethod = switch (stage.window.context.type)
    		{
    			case OPENGL, OPENGLES, WEBGL: DRAW_TILES;
    			default: BLITTING;
    		}
    		#else
    		#if web
    		renderMethod = BLITTING;
    		#else
    		renderMethod = DRAW_TILES;
    		#end
    		#end

    		#if air
    		renderMethod = BLITTING;
    		#end

    		renderBlit = renderMethod == BLITTING;
    		renderTile = renderMethod == DRAW_TILES;

    		FlxObject.defaultPixelPerfectPosition = renderBlit;
    	}
    static function initSave()
    	{
    		// Don't init if the FlxG.save.bind was manually called before the FlxGame was created
    		if (save.isBound)
    			return;

    		// Use Project.xml data to determine save id (since 5.0.0).
    		final name = stage.application.meta["file"];
    		save.bind(FlxSave.validate(name));
    		// look for the pre 5.0 save and convert it if it exists.
    		if (save.isEmpty())
    			save.mergeDataFrom("flixel", null, false, false);
    	}
    public static inline function openURL(url:String, target = "_blank"):Void
    	{
    		// if the url does not already start with a protocol, add it.
    		if (!~/^.\w+?:\/*/.match(url))
    			url = "https://" + url;
    		Lib.getURL(new URLRequest(url), target);
    	}
    public static function overlap(?objectOrGroup1:FlxBasic, ?objectOrGroup2:FlxBasic, ?notifyCallback:Dynamic->Dynamic->Void,
    			?processCallback:Dynamic->Dynamic->Bool):Bool
    	{
    		if (objectOrGroup1 == null)
    			objectOrGroup1 = state;
    		if (objectOrGroup2 == objectOrGroup1)
    			objectOrGroup2 = null;

    		FlxQuadTree.divisions = worldDivisions;
    		final quadTree = FlxQuadTree.recycle(worldBounds.x, worldBounds.y, worldBounds.width, worldBounds.height);
    		quadTree.load(objectOrGroup1, objectOrGroup2, notifyCallback, processCallback);
    		final result:Bool = quadTree.execute();
    		quadTree.destroy();
    		return result;
    	}
    public static inline function pixelPerfectOverlap(sprite1:FlxSprite, sprite2:FlxSprite, alphaTolerance = 255, ?camera:FlxCamera):Bool
    	{
    		return FlxCollision.pixelPerfectCheck(sprite1, sprite2, alphaTolerance, camera);
    	}
    public function removeChild():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxG.removeChild");
    }
    public function removePostProcess():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxG.removePostProcess");
    }
    static function reset():Void
    	{
    		random.resetInitialSeed();

    		bitmap.reset();
    		inputs.reset();
    		#if FLX_SOUND_SYSTEM
    		sound.destroy(true);
    		#end
    		autoPause = true;
    		fixedTimestep = true;
    		timeScale = 1.0;
    		animationTimeScale = 1.0;
    		elapsed = 0;
    		maxElapsed = 0.1;
    		worldBounds.set(-10, -10, width + 20, height + 20);
    		worldDivisions = 6;
    	}
    public static inline function resetGame():Void
    	{
    		game._resetGame = true;
    	}
    public static inline function resetState():Void
    	{
    		switchState(state._constructor);
    	}
    public static inline function resizeGame(width:Int, height:Int):Void
    	{
    		scaleMode.onMeasure(width, height);
    	}
    public static function resizeWindow(width:Int, height:Int):Void
    	{
    		#if desktop
    		#if air
    		var window = flash.desktop.NativeApplication.nativeApplication.activeWindow;
    		window.width = width;
    		window.height = height;
    		#else
    		Lib.application.window.resize(width, height);
    		#end
    		#end
    	}
    static function set_drawFramerate(value:Int):Int
    	{
    		if (value > updateFramerate)
    			log.warn("FlxG.drawFramerate: the update framerate shouldn't be smaller than the draw framerate," + " since it can stop your game from updating.");

    		value = Std.int(Math.abs(value));

    		if (game.stage != null)
    			game.stage.frameRate = value;

    		game._maxAccumulation = 2000 / value - 1;

    		if (game._maxAccumulation < game._stepMS)
    			game._maxAccumulation = game._stepMS;

    		return drawFramerate = value;
    	}
    static function set_fullscreen(value:Bool):Bool
    	{
    		stage.displayState = value ? StageDisplayState.FULL_SCREEN : StageDisplayState.NORMAL;
    		return value;
    	}
    static function set_mouse(newMouse:FlxMouse):FlxMouse
    	{
    		// if there's no mouse, add it
    		if (mouse == null)
    		{
    			mouse = inputs.addUniqueType(newMouse);
    			return mouse;
    		}

    		// replace existing mouse
    		final oldMouse:FlxMouse = mouse;
    		final result:FlxMouse = inputs.replace(oldMouse, newMouse, true);
    		if (result != null)
    		{
    			mouse = result;
    			return newMouse;
    		}

    		return oldMouse;
    	}
    static function set_scaleMode(value:BaseScaleMode):BaseScaleMode
    	{
    		scaleMode = value;

    		if (game != null)
    			game.onResize(null);

    		return value;
    	}
    static function set_updateFramerate(value:Int):Int
    	{
    		if (value < drawFramerate)
    			log.warn("FlxG.framerate: the game's framerate shouldn't be smaller than the flash framerate," + " since it can stop your game from updating.");

    		updateFramerate = value;

    		game._stepMS = Math.abs(1000 / value);
    		game._stepSeconds = game._stepMS / 1000;

    		if (game._maxAccumulation < game._stepMS)
    			game._maxAccumulation = game._stepMS;

    		return value;
    	}
    public static inline function switchState(nextState:NextState):Void
    	{
    		final stateOnCall = FlxG.state;
    		state.startOutro(function()
    		{
    			if (FlxG.state == stateOnCall)
    				game._nextState = nextState;
    			else
    				FlxG.log.warn("`onOutroComplete` was called after the state was switched. This will be ignored");
    		});
    	}
}
