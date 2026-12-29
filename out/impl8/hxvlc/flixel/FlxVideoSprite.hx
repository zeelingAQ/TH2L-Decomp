package hxvlc.flixel;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxVideoSprite {
    // ---- 字段（成员表实证，1 个）----
    public var volumeAdjust:Dynamic;

    public override function destroy():Void
    	{
    		super.destroy();

    		if (bitmap != null)
    		{
    			FlxG.removeChild(bitmap);
    			bitmap.dispose();
    			bitmap = null;
    		}
    	}
    public override function kill():Void
    	{
    		if (bitmap != null)
    			bitmap.pause();

    		super.kill();
    	}
    public function load(location:hxvlc.openfl.Location, ?options:Array<String>):Bool
    	{
    		return bitmap != null ? bitmap.load(location, options) : false;
    	}
    public function loadFromSubItem(index:Int, ?options:Array<String>):Bool
    	{
    		return bitmap != null ? bitmap.loadFromSubItem(index, options) : false;
    	}
    public function new(?instance:#if cpp hxvlc.impl.Instance #else Dynamic #end, ?x:Float = 0, ?y:Float = 0):Void
    	{
    		super(x, y);

    		makeGraphic(1, 1, FlxColor.TRANSPARENT);

    		bitmap = new FlxInternalVideo(#if cpp instance, #end antialiasing);
    		bitmap.onVideoFormatSetup.add(function():Void
    		{
    			final videoBitmapData:Null<BitmapData> = bitmap?.bitmapData;

    			if (videoBitmapData != null)
    				loadGraphic(FlxGraphic.fromBitmapData(videoBitmapData, false, null, false));
    		});
    		bitmap.visible = false;
    		FlxG.game.addChild(bitmap);
    	}
    public function onFocusGained():Dynamic {
        throw new haxe.Exception("TODO hxvlc.flixel.FlxVideoSprite.onFocusGained");
    }
    public function onFocusLost():Dynamic {
        throw new haxe.Exception("TODO hxvlc.flixel.FlxVideoSprite.onFocusLost");
    }
    public function onVolumeChange():Dynamic {
        throw new haxe.Exception("TODO hxvlc.flixel.FlxVideoSprite.onVolumeChange");
    }
    public function onVolumeUpdate():Dynamic {
        throw new haxe.Exception("TODO hxvlc.flixel.FlxVideoSprite.onVolumeUpdate");
    }
    public function parseStop():Void
    	{
    		if (bitmap != null)
    			bitmap.parseStop();
    	}
    public function parseWithOptions(parse_flag:Int, timeout:Int):Bool
    	{
    		return bitmap != null ? bitmap.parseWithOptions(parse_flag, timeout) : false;
    	}
    public function pause():Void
    	{
    		if (bitmap != null)
    			bitmap.pause();
    	}
    public function play():Bool
    	{
    		return bitmap != null ? bitmap.play() : false;
    	}
    public function resume():Void
    	{
    		if (bitmap != null)
    			bitmap.resume();
    	}
    public override function revive():Void
    	{
    		super.revive();

    		if (bitmap != null)
    			bitmap.resume();
    	}
    private override function set_antialiasing(value:Bool):Bool
    	{
    		return antialiasing = (bitmap == null ? value : (bitmap.smoothing = value));
    	}
    public function set_volumeAdjust(v:Dynamic):Dynamic {
        return volumeAdjust = v;
    }
    public function stop():Void
    	{
    		if (bitmap != null)
    			bitmap.stop();
    	}
    public function togglePaused():Void
    	{
    		if (bitmap != null)
    			bitmap.togglePaused();
    	}
}
