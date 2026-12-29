package flixel.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxBGSprite {

    override public function draw():Void
    	{
    		for (camera in getCamerasLegacy())
    		{
    			if (!camera.visible || !camera.exists)
    			{
    				continue;
    			}

    			_matrix.identity();
    			_matrix.scale(camera.viewWidth + 1, camera.viewHeight + 1);
    			_matrix.translate(camera.viewMarginLeft, camera.viewMarginTop);
    			camera.drawPixels(frame, _matrix, colorTransform);

    			#if FLX_DEBUG
    			FlxBasic.visibleCount++;
    			#end
    		}
    	}
    public function new()
    	{
    		super();
    		// TODO: Use unique:false, now that we're not editing the pixels
    		makeGraphic(1, 1, FlxColor.WHITE, true, FlxG.bitmap.getUniqueKey("bg_graphic_"));
    		scrollFactor.zero();
    	}
}
