package flixel;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxGame {
    // ---- 字段（成员表实证，17 个）----
    public var setFilters:Dynamic;
    public var create:Dynamic;
    public var onFocus:Dynamic;
    public var onFocusLost:Dynamic;
    public var onResize:Dynamic;
    public var resizeGame:Dynamic;
    public var onEnterFrame:Dynamic;
    public var resetGame:Dynamic;
    public var switchState:Dynamic;
    public var gameStart:Dynamic;
    public var step:Dynamic;
    public var handleReplayRequests:Dynamic;
    public var update:Dynamic;
    public var updateElapsed:Dynamic;
    public var updateInput:Dynamic;
    public var draw:Dynamic;
    public var getTicks:Dynamic;

    public function __default_getTimer():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxGame.__default_getTimer");
    }
    function create(_):Void
    	{
    		if (stage == null)
    			return;

    		removeEventListener(Event.ADDED_TO_STAGE, create);

    		_startTime = getTimer();
    		_total = getTicks();

    		#if desktop
    		FlxG.fullscreen = _startFullscreen;
    		#end

    		// Set up the view window and double buffering
    		stage.scaleMode = StageScaleMode.NO_SCALE;
    		stage.align = StageAlign.TOP_LEFT;
    		stage.frameRate = FlxG.drawFramerate;

    		addChild(_inputContainer);

    		// Creating the debugger overlay
    		#if FLX_DEBUG
    		debugger = new FlxDebugger(FlxG.stage.stageWidth, FlxG.stage.stageHeight);
    		addChild(debugger);
    		#end

    		// No need for overlays on mobile.
    		#if !mobile
    		// Volume display tab
    		#if FLX_SOUND_TRAY
    		soundTray = Type.createInstance(_customSoundTray, []);
    		addChild(soundTray);
    		#end

    		#if FLX_FOCUS_LOST_SCREEN
    		_focusLostScreen = Type.createInstance(_customFocusLostScreen, []);
    		addChild(_focusLostScreen);
    		#end
    		#end

    		// Focus gained/lost monitoring
    		#if (sys && openfl >= "9.3.0")
    		stage.nativeWindow.addEventListener(Event.DEACTIVATE, onFocusLost);
    		stage.nativeWindow.addEventListener(Event.ACTIVATE, onFocus);
    		#else
    		stage.addEventListener(Event.DEACTIVATE, onFocusLost);
    		stage.addEventListener(Event.ACTIVATE, onFocus);
    		#end

    		// Instantiate the initial state
    		resetGame();
    		switchState();

    		if (FlxG.updateFramerate < FlxG.drawFramerate)
    			FlxG.log.warn("FlxG.updateFramerate: The update framerate shouldn't be smaller" + " than the draw framerate, since it can slow down your game.");

    		// Finally, set up an event for the actual game loop stuff.
    		stage.addEventListener(Event.ENTER_FRAME, onEnterFrame);

    		// We need to listen for resize event which means new context
    		// it means that we need to recreate BitmapDatas of dumped tilesheets
    		stage.addEventListener(Event.RESIZE, onResize);

    		// make sure the cursor etc are properly scaled from the start
    		resizeGame(FlxG.stage.stageWidth, FlxG.stage.stageHeight);
    	}
    function draw():Void
    	{
    		if (!_state.visible || !_state.exists)
    			return;

    		#if FLX_DEBUG
    		if (FlxG.debugger.visible)
    			ticks = getTicks();
    		#end

    		FlxG.signals.preDraw.dispatch();

    		if (FlxG.renderTile)
    			FlxDrawBaseItem.drawCalls = 0;

    		FlxG.cameras.lock();

    		if (FlxG.plugins.drawOnTop)
    		{
    			_state.draw();
    			FlxG.plugins.draw();
    		}
    		else
    		{
    			FlxG.plugins.draw();
    			_state.draw();
    		}

    		if (FlxG.renderTile)
    		{
    			FlxG.cameras.render();

    			#if FLX_DEBUG
    			debugger.stats.drawCalls(FlxDrawBaseItem.drawCalls);
    			#end
    		}

    		FlxG.cameras.unlock();

    		FlxG.signals.postDraw.dispatch();

    		#if FLX_DEBUG
    		debugger.stats.flixelDraw(getTicks() - ticks);
    		#end
    	}
    function gameStart()
    	{
    		FlxG.signals.postGameStart.dispatch();
    		_gameJustStarted = false;
    	}
    inline function getTicks()
    	{
    		return getTimer() - _startTime;
    	}
    function handleReplayRequests():Void
    	{
    		#if FLX_RECORD
    		// Handle replay-related requests
    		if (_recordingRequested)
    		{
    			_recordingRequested = false;
    			_replay.create(FlxRandom.getRecordingSeed());
    			recording = true;

    			#if FLX_DEBUG
    			debugger.vcr.recording();
    			FlxG.log.notice("Starting new flixel gameplay record.");
    			#end
    		}
    		else if (_replayRequested)
    		{
    			_replayRequested = false;
    			_replay.rewind();
    			FlxG.random.initialSeed = _replay.seed;

    			#if FLX_DEBUG
    			debugger.vcr.playingReplay();
    			#end

    			replaying = true;
    		}
    		#end
    	}
    public function new(gameWidth = 0, gameHeight = 0, ?initialState:InitialState, updateFramerate = 60, drawFramerate = 60, skipSplash = false,
    			startFullscreen = false)
    	{
    		super();

    		#if desktop
    		_startFullscreen = startFullscreen;
    		#end

    		// Super high priority init stuff
    		_inputContainer = new Sprite();

    		if (gameWidth == 0)
    			gameWidth = FlxG.stage.stageWidth;
    		if (gameHeight == 0)
    			gameHeight = FlxG.stage.stageHeight;

    		// Basic display and update setup stuff
    		FlxG.init(this, gameWidth, gameHeight);

    		FlxG.updateFramerate = updateFramerate;
    		FlxG.drawFramerate = drawFramerate;
    		_accumulator = _stepMS;
    		_skipSplash = skipSplash;

    		#if FLX_RECORD
    		_replay = new FlxReplay();
    		#end

    		// Then get ready to create the game object for real
    		_initialState = (initialState == null) ? FlxState.new : initialState.toNextState();

    		addEventListener(Event.ADDED_TO_STAGE, create);
    	}
    function onEnterFrame(_):Void
    	{
    		ticks = getTicks();
    		_elapsedMS = ticks - _total;
    		_total = ticks;

    		#if FLX_SOUND_TRAY
    		if (soundTray != null && soundTray.active)
    			soundTray.update(_elapsedMS);
    		#end

    		if (!_lostFocus || !FlxG.autoPause)
    		{
    			if (FlxG.vcr.paused)
    			{
    				if (FlxG.vcr.stepRequested)
    				{
    					FlxG.vcr.stepRequested = false;
    				}
    				else if (_nextState == null) // don't pause a state switch request
    				{
    					#if FLX_DEBUG
    					debugger.update();
    					// If the interactive debug is active, the screen must
    					// be rendered because the user might be doing changes
    					// to game objects (e.g. moving things around).
    					if (debugger.interaction.isActive())
    					{
    						draw();
    					}
    					#end
    					return;
    				}
    			}

    			if (FlxG.fixedTimestep)
    			{
    				_accumulator += _elapsedMS;
    				_accumulator = (_accumulator > _maxAccumulation) ? _maxAccumulation : _accumulator;

    				while (_accumulator >= _stepMS)
    				{
    					step();
    					_accumulator -= _stepMS;
    				}
    			}
    			else
    			{
    				step();
    			}

    			#if FLX_DEBUG
    			FlxBasic.visibleCount = 0;
    			#end

    			draw();

    			#if FLX_DEBUG
    			debugger.stats.visibleObjects(FlxBasic.visibleCount);
    			debugger.update();
    			#end
    		}
    	}
    function onFocus(_):Void
    	{
    		#if flash
    		if (!_lostFocus)
    			return; // Don't run this function twice (bug in standalone flash player)
    		#end

    		#if mobile
    		// just check if device orientation has been changed
    		onResize(_);
    		#end

    		_lostFocus = false;
    		FlxG.signals.focusGained.dispatch();
    		_state.onFocus();

    		if (!FlxG.autoPause)
    			return;

    		#if FLX_FOCUS_LOST_SCREEN
    		if (_focusLostScreen != null)
    			_focusLostScreen.visible = false;
    		#end

    		#if FLX_DEBUG
    		debugger.stats.onFocus();
    		#end

    		stage.frameRate = FlxG.drawFramerate;
    		#if FLX_SOUND_SYSTEM
    		FlxG.sound.onFocus();
    		#end
    		FlxG.inputs.onFocus();
    	}
    function onFocusLost(event:Event):Void
    	{
    		#if flash
    		if (_lostFocus)
    			return; // Don't run this function twice (bug in standalone flash player)
    		#end

    		_lostFocus = true;
    		FlxG.signals.focusLost.dispatch();
    		_state.onFocusLost();

    		if (!FlxG.autoPause)
    			return;

    		#if FLX_FOCUS_LOST_SCREEN
    		if (_focusLostScreen != null)
    			_focusLostScreen.visible = true;
    		#end

    		#if FLX_DEBUG
    		debugger.stats.onFocusLost();
    		#end

    		stage.frameRate = focusLostFramerate;
    		#if FLX_SOUND_SYSTEM
    		FlxG.sound.onFocusLost();
    		#end
    		FlxG.inputs.onFocusLost();
    	}
    function onResize(_):Void
    	{
    		var width:Int = FlxG.stage.stageWidth;
    		var height:Int = FlxG.stage.stageHeight;

    		resizeGame(width, height);
    	}
    inline function resetGame():Void
    	{
    		FlxG.signals.preGameReset.dispatch();

    		#if FLX_DEBUG
    		_skipSplash = true;
    		#end

    		if (_skipSplash)
    		{
    			_nextState = _initialState;
    			_gameJustStarted = true;
    		}
    		else
    		{
    			_nextState = ()->new FlxIntroSplash(_initialState);
    			_skipSplash = true; // only play it once
    		}

    		FlxG.reset();

    		FlxG.signals.postGameReset.dispatch();
    	}
    function resizeGame(width:Int, height:Int):Void
    	{
    		FlxG.resizeGame(width, height);

    		_state.onResize(width, height);

    		FlxG.cameras.resize();
    		FlxG.signals.gameResized.dispatch(width, height);

    		#if FLX_DEBUG
    		debugger.onResize(width, height);
    		#end

    		#if FLX_FOCUS_LOST_SCREEN
    		if (_focusLostScreen != null)
    			_focusLostScreen.draw();
    		#end

    		#if FLX_SOUND_TRAY
    		if (soundTray != null)
    			soundTray.screenCenter();
    		#end
    	}
    public function setFilters(filters:Array<BitmapFilter>):Void
    	{
    		_filters = filters;
    	}
    function step():Void
    	{
    		// Handle game reset request
    		if (_resetGame)
    		{
    			resetGame();
    			_resetGame = false;
    		}

    		handleReplayRequests();

    		#if FLX_DEBUG
    		// Finally actually step through the game physics
    		FlxBasic.activeCount = 0;
    		#end

    		update();

    		#if FLX_DEBUG
    		debugger.stats.activeObjects(FlxBasic.activeCount);
    		#end
    	}
    function switchState():Void
    	{
    		// Basic reset stuff
    		FlxG.cameras.reset();
    		FlxG.inputs.onStateSwitch();
    		#if FLX_SOUND_SYSTEM
    		FlxG.sound.destroy();
    		#end

    		FlxG.signals.preStateSwitch.dispatch();

    		#if FLX_RECORD
    		FlxRandom.updateStateSeed();
    		#end

    		// Destroy the old state (if there is an old state)
    		if (_state != null)
    			_state.destroy();

    		// we need to clear bitmap cache only after previous state is destroyed, which will reset useCount for FlxGraphic objects
    		FlxG.bitmap.clearCache();

    		// Finally assign and create the new state
    		_state = _nextState.createInstance();
    		_state._constructor = _nextState.getConstructor();
    		_nextState = null;

    		if (_gameJustStarted)
    			FlxG.signals.preGameStart.dispatch();

    		FlxG.signals.preStateCreate.dispatch(_state);

    		_state.create();

    		if (_gameJustStarted)
    			gameStart();

    		#if FLX_DEBUG
    		debugger.console.registerObject("state", _state);
    		#end

    		FlxG.signals.postStateSwitch.dispatch();
    	}
    function update():Void
    	{
    		if (!_state.active || !_state.exists)
    			return;

    		if (_nextState != null)
    			switchState();

    		#if FLX_DEBUG
    		if (FlxG.debugger.visible)
    			ticks = getTicks();
    		#end

    		updateElapsed();

    		updateInput();

    		FlxG.signals.preUpdate.dispatch();

    		#if FLX_SOUND_SYSTEM
    		FlxG.sound.update(FlxG.elapsed);
    		#end
    		FlxG.plugins.update(FlxG.elapsed);

    		_state.tryUpdate(FlxG.elapsed);

    		FlxG.cameras.update(FlxG.elapsed);
    		FlxG.signals.postUpdate.dispatch();

    		#if FLX_DEBUG
    		debugger.stats.flixelUpdate(getTicks() - ticks);
    		#end

    		#if FLX_POINTER_INPUT
    		var len = FlxG.swipes.length;
    		while(len-- > 0)
    		{
    			final swipe = FlxG.swipes.pop();
    			if (swipe != null)
    				swipe.destroy();
    		}
    		#end

    		filters = filtersEnabled ? _filters : null;
    	}
    function updateElapsed():Void
    	{
    		if (FlxG.fixedTimestep)
    		{
    			FlxG.elapsed = FlxG.timeScale * _stepSeconds; // fixed timestep
    		}
    		else
    		{
    			FlxG.elapsed = FlxG.timeScale * (_elapsedMS / 1000); // variable timestep

    			var max = FlxG.maxElapsed * FlxG.timeScale;
    			if (FlxG.elapsed > max)
    				FlxG.elapsed = max;
    		}
    	}
    function updateInput():Void
    	{
    		#if FLX_RECORD
    		if (replaying)
    		{
    			_replay.playNextFrame();

    			if (FlxG.vcr.timeout > 0)
    			{
    				FlxG.vcr.timeout -= _stepMS;

    				if (FlxG.vcr.timeout <= 0)
    				{
    					if (FlxG.vcr.replayCallback != null)
    					{
    						FlxG.vcr.replayCallback();
    						FlxG.vcr.replayCallback = null;
    					}
    					else
    					{
    						FlxG.vcr.stopReplay();
    					}
    				}
    			}

    			if (replaying && _replay.finished)
    			{
    				FlxG.vcr.stopReplay();

    				if (FlxG.vcr.replayCallback != null)
    				{
    					FlxG.vcr.replayCallback();
    					FlxG.vcr.replayCallback = null;
    				}
    			}

    			#if FLX_DEBUG
    			debugger.vcr.updateRuntime(_stepMS);
    			#end
    		}
    		else
    		{
    			FlxG.inputs.update();
    		}
    		#else
    		FlxG.inputs.update();
    		#end

    		#if FLX_RECORD
    		if (recording)
    		{
    			_replay.recordFrame();

    			#if FLX_DEBUG
    			debugger.vcr.updateRuntime(_stepMS);
    			#end
    		}
    		#end
    	}
}
