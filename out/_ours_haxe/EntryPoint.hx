package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class EntryPoint {

    public function addThread():Dynamic {
        throw new haxe.Exception("TODO haxe.EntryPoint.addThread");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO haxe.EntryPoint.boot");
    }
    public static function run() @:privateAccess {
    		#if js
    			var nextTick = haxe.EventLoop.main.getNextTick();
    			inline function setTimeoutNextTick() {
    				var time = nextTick < 0 ? 0 : nextTick * 1000;
    				if( time > 0x7FFFFFFF ) time = 0x7FFFFFFF;
    				(untyped setTimeout)(run, time);
    			}
    			#if nodejs
    			setTimeoutNextTick();
    			#else
    			if(js.Lib.typeof(js.Browser.window) != 'undefined') {
    				var window:Dynamic = js.Browser.window;
    				var rqf:Dynamic = window.requestAnimationFrame || window.webkitRequestAnimationFrame || window.mozRequestAnimationFrame;
    				if(rqf != null) {
    					rqf(run);
    				} else {
    					setTimeoutNextTick();
    				}
    			} else {
    				setTimeoutNextTick();
    			}
    			#end
    			haxe.EventLoop.main.loopOnce();
    		#elseif flash
    			flash.Lib.current.stage.addEventListener(flash.events.Event.ENTER_FRAME, function(_) haxe.EventLoop.main.loopOnce());
    		#elseif lua
    			inline function luvRun(mode:String):Bool
    				return untyped __lua__('_hx_luv.run({0})', mode);
    			var events = haxe.EventLoop.main;
    			while (true) {
    				events.loopOnce();
    				if( !events.hasEvents(true) )
    					break;
    				var nextTick = events.getNextTick();
    				if(untyped __lua__('_hx_luv.loop_alive()')) {
    					if(nextTick < 0)
    						luvRun("once")
    					else
    						luvRun("nowait");
    				}
    			}
    		#else
    			haxe.EventLoop.main.loop();
    		#end
    	}
    }
    public function runInMainThread():Dynamic {
        throw new haxe.Exception("TODO haxe.EntryPoint.runInMainThread");
    }
    public function wakeup():Dynamic {
        throw new haxe.Exception("TODO haxe.EntryPoint.wakeup");
    }
}
