package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Stage3D {

    @:noCompletion private function __createContext():Void
    	{
    		#if lime
    		var stage = __stage;
    		var renderer = stage.__renderer;

    		if (renderer.__type == CAIRO || renderer.__type == CANVAS)
    		{
    			__dispatchError();
    			return;
    		}

    		if (renderer.__type == OPENGL)
    		{
    			#if openfl_share_context
    			context3D = stage.context3D;
    			#else
    			context3D = new Context3D(stage, stage.context3D.__contextState, this);
    			#end
    			__dispatchCreate();
    		}
    		else if (renderer.__type == DOM)
    		{
    			// TODO: Do not set Stage.context3D, create separate canvas elements for each Context3D

    			#if (js && html5)
    			if (stage.context3D == null)
    			{
    				__canvas = cast Browser.document.createElement("canvas");
    				__canvas.width = stage.stageWidth;
    				__canvas.height = stage.stageHeight;

    				var window = stage.window;
    				var attributes = stage.window.context.attributes;

    				var transparentBackground = Reflect.hasField(attributes, "background") && attributes.background == null;
    				var colorDepth = Reflect.hasField(attributes, "colorDepth") ? attributes.colorDepth : 32;

    				var options = {
    					alpha: (transparentBackground || colorDepth > 16) ? true : false,
    					antialias: Reflect.hasField(attributes, "antialiasing") ? attributes.antialiasing > 0 : false,
    					depth: true,
    					premultipliedAlpha: true,
    					stencil: true,
    					preserveDrawingBuffer: false
    				};

    				__webgl = cast __canvas.getContextWebGL(options);

    				if (__webgl != null)
    				{
    					#if webgl_debug
    					__webgl = untyped WebGLDebugUtils.makeDebugContext(__webgl);
    					#end

    					if (GL.context == null)
    					{
    						GL.context = cast __webgl;
    						GL.type = WEBGL;
    						// GL.version = isWebGL2 ? 2 : 1;
    						GL.version = 1;
    						// stage.window.context.webgl = GL.context;
    					}

    					stage.context3D = new Context3D(stage);
    					stage.context3D.configureBackBuffer(stage.window.width, stage.window.height, 0, true, true, true);
    					stage.context3D.present();

    					var renderer:DOMRenderer = cast renderer;
    					renderer.element.appendChild(__canvas);

    					__style = __canvas.style;
    					__style.setProperty("position", "absolute", null);
    					__style.setProperty("top", "0", null);
    					__style.setProperty("left", "0", null);
    					__style.setProperty(renderer.__transformOriginProperty, "0 0 0", null);
    					__style.setProperty("z-index", "-1", null);
    				}

    				if (stage.context3D != null)
    				{
    					#if openfl_share_context
    					context3D = stage.context3D;
    					#else
    					context3D = new Context3D(stage, stage.context3D.__contextState, this);
    					#end
    				}

    				__dispatchCreate();
    				// __dispatchError();
    			}
    			else
    			{
    				__dispatchError();
    			}
    			#end
    		}
    		#end
    	}
    @:noCompletion private function __dispatchCreate():Void
    	{
    		if (__contextRequested)
    		{
    			__contextRequested = false;

    			#if openfl_pool_events
    			var context3DCreateEvent = Event.__pool.get();
    			context3DCreateEvent.type = Event.CONTEXT3D_CREATE;
    			#else
    			var context3DCreateEvent = new Event(Event.CONTEXT3D_CREATE);
    			#end

    			dispatchEvent(context3DCreateEvent);

    			#if openfl_pool_events
    			Event.__pool.release(context3DCreateEvent);
    			#end
    		}
    	}
    @:noCompletion private function __dispatchError():Void
    	{
    		__contextRequested = false;
    		dispatchEvent(new ErrorEvent(ErrorEvent.ERROR, false, false, "Context3D not available"));
    	}
    @:noCompletion private function __lostContext():Void
    	{
    		__contextLost = true;

    		if (context3D != null)
    		{
    			context3D.__dispose();
    			__contextRequested = true;
    		}
    	}
    @:noCompletion private function __resize(width:Int, height:Int):Void
    	{
    		var pixelRatio = __stage.window.scale;
    		if (width != __width || height != __height || pixelRatio != __pixelRatio)
    		{
    			#if (js && html5)
    			if (__canvas != null)
    			{
    				__canvas.width = width;
    				__canvas.height = height;
    			}
    			#end

    			__projectionTransform.copyRawDataFrom(new Vector<Float>([
    				2.0 / (width > 0 ? width : 1),
    				0.0,
    				0.0,
    				0.0,
    				0.0,
    				-2.0 / (height > 0 ? height : 1),
    				0.0,
    				0.0,
    				0.0,
    				0.0,
    				-2.0 / 2000,
    				0.0,
    				-1.0,
    				1.0,
    				0.0,
    				1.0
    			]));

    			__renderTransform.identity();
    			__renderTransform.appendTranslation(__x * pixelRatio, __y * pixelRatio, 0);
    			__renderTransform.append(__projectionTransform);

    			__width = width;
    			__height = height;
    			__pixelRatio = pixelRatio;
    		}
    	}
    @:noCompletion private function __restoreContext():Void
    	{
    		__contextLost = false;
    		__createContext();
    	}
    private function get_x():Float;
    	private function get_y():Float;
    	private function set_visible(value:Bool):Bool;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	#end
    }
    #else
    typedef Stage3D = openfl.display.Stage3D;
    #end
    private function get_y():Float;
    	private function set_visible(value:Bool):Bool;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	#end
    }
    #else
    typedef Stage3D = openfl.display.Stage3D;
    #end
    public function new() {
        throw new haxe.Exception("TODO openfl.display.Stage3D.new");
    }
    public function requestContext3D(context3DRenderMode:Context3DRenderMode = AUTO, profile:Context3DProfile = BASELINE):Void
    	{
    		if (__contextLost)
    		{
    			__contextRequested = true;
    			return;
    		}

    		if (context3D != null)
    		{
    			__contextRequested = true;
    			Timer.delay(__dispatchCreate, 1);
    		}
    		else if (!__contextRequested)
    		{
    			__contextRequested = true;
    			Timer.delay(__createContext, 1);
    		}
    	}
    public function requestContext3DMatchingProfiles(profiles:Vector<Context3DProfile>):Void
    	{
    		requestContext3D();
    	}
    private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	#end
    }
    #else
    typedef Stage3D = openfl.display.Stage3D;
    #end
    private function set_y(value:Float):Float;
    	#end
    }
    #else
    typedef Stage3D = openfl.display.Stage3D;
    #end
}
