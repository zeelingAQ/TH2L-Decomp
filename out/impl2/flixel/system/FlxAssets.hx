package flixel.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxAssets {
    // ---- 字段（成员表实证，7 个）----
    public var drawLogo:Dynamic;
    public var getBitmapData:Dynamic;
    public var getBitmapFromClass:Dynamic;
    public var resolveBitmapData:Dynamic;
    public var resolveKey:Dynamic;
    public var getSound:Dynamic;
    public var getVirtualInputFrames:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.system.FlxAssets.boot");
    }
    public static function drawLogo(graph:Graphics):Void
    	{
    		// draw green area
    		graph.beginFill(0x00b922);
    		graph.moveTo(50, 13);
    		graph.lineTo(51, 13);
    		graph.lineTo(87, 50);
    		graph.lineTo(87, 51);
    		graph.lineTo(51, 87);
    		graph.lineTo(50, 87);
    		graph.lineTo(13, 51);
    		graph.lineTo(13, 50);
    		graph.lineTo(50, 13);
    		graph.endFill();

    		// draw yellow area
    		graph.beginFill(0xffc132);
    		graph.moveTo(0, 0);
    		graph.lineTo(25, 0);
    		graph.lineTo(50, 13);
    		graph.lineTo(13, 50);
    		graph.lineTo(0, 25);
    		graph.lineTo(0, 0);
    		graph.endFill();

    		// draw red area
    		graph.beginFill(0xf5274e);
    		graph.moveTo(100, 0);
    		graph.lineTo(75, 0);
    		graph.lineTo(51, 13);
    		graph.lineTo(87, 50);
    		graph.lineTo(100, 25);
    		graph.lineTo(100, 0);
    		graph.endFill();

    		// draw blue area
    		graph.beginFill(0x3641ff);
    		graph.moveTo(0, 100);
    		graph.lineTo(25, 100);
    		graph.lineTo(50, 87);
    		graph.lineTo(13, 51);
    		graph.lineTo(0, 75);
    		graph.lineTo(0, 100);
    		graph.endFill();

    		// draw light-blue area
    		graph.beginFill(0x04cdfb);
    		graph.moveTo(100, 100);
    		graph.lineTo(75, 100);
    		graph.lineTo(51, 87);
    		graph.lineTo(87, 51);
    		graph.lineTo(100, 75);
    		graph.lineTo(100, 100);
    		graph.endFill();
    	}
    public static inline function getBitmapData(id:String):BitmapData
    	{
    		return FlxG.assets.getBitmapData(id);
    	}
    public static inline function getBitmapFromClass(source:Class<Dynamic>):BitmapData
    	{
    		return Type.createInstance(source, []);
    	}
    public static inline function getSound(id:String):Sound
    	{
    		return getSoundAddExtension(id);
    	}
    public static function getVirtualInputFrames():FlxAtlasFrames
    	{
    		var bitmapData = new GraphicVirtualInput(0, 0);
    		#if html5 // dirty hack for openfl/openfl#682
    		Reflect.setProperty(bitmapData, "width", 399);
    		Reflect.setProperty(bitmapData, "height", 183);
    		#end
    		var graphic:FlxGraphic = FlxGraphic.fromBitmapData(bitmapData);
    		return FlxAtlasFrames.fromSpriteSheetPacker(graphic, Std.string(new VirtualInputData()));
    	}
    public inline function resolveBitmapData(?log, ?pos):Null<BitmapData>
    	{
    		return FlxAssets.resolveBitmapData(cast this, log, pos);
    	}
    public static function resolveKey(graphic:FlxGraphicAsset, ?key:String):String
    	{
    		if (key != null)
    			return key;

    		if ((graphic is FlxGraphic))
    		{
    			return cast(graphic, FlxGraphic).key;
    		}
    		else if ((graphic is BitmapData))
    		{
    			return key;
    		}
    		else if ((graphic is Class))
    		{
    			return FlxG.bitmap.getKeyForClass(cast graphic);
    		}
    		else if ((graphic is String))
    		{
    			return cast graphic;
    		}

    		return null;
    	}
}
