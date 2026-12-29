package flixel.graphics.frames;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxImageFrame {
    // ---- 字段（成员表实证，13 个）----
    public var equals:Dynamic;
    public var addBorder:Dynamic;
    public var destroy:Dynamic;
    public var get_frame:Dynamic;
    public var fromEmptyFrame:Dynamic;
    public var fromFrame:Dynamic;
    public var fromImage:Dynamic;
    public var fromGraphic:Dynamic;
    public var fromRectangle:Dynamic;
    public var fromBitmapAddSpacesAndBorders:Dynamic;
    public var fromFrameAddSpacesAndBorders:Dynamic;
    public var findFrame:Dynamic;
    public var findEmptyFrame:Dynamic;

    override public function addBorder(border:FlxPoint):FlxImageFrame
    	{
    		var resultBorder:FlxPoint = FlxPoint.weak().add(this.border).add(border);

    		var imageFrame:FlxImageFrame = FlxImageFrame.findFrame(parent, frame.frame, resultBorder);
    		if (imageFrame != null)
    			return imageFrame;

    		imageFrame = new FlxImageFrame(parent, resultBorder);
    		imageFrame.pushFrame(frame.setBorderTo(border));
    		return imageFrame;
    	}
    public function destroy():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.frames.FlxImageFrame.destroy");
    }
    inline function equals(rect:FlxRect, border:FlxPoint):Bool
    	{
    		return rect.equals(frame.frame) && border.equals(this.border);
    	}
    public static function findEmptyFrame(graphic:FlxGraphic, frameRect:FlxRect):FlxImageFrame
    	{
    		var imageFrames:Array<FlxImageFrame> = cast graphic.getFramesCollections(FlxFrameCollectionType.IMAGE);

    		for (imageFrame in imageFrames)
    		{
    			var frame = imageFrame.frame;
    			if (frame.sourceSize.x == frameRect.width && frame.sourceSize.y == frameRect.height && frame.type == FlxFrameType.EMPTY)
    				return imageFrame;
    		}

    		return null;
    	}
    public static function findFrame(graphic:FlxGraphic, frameRect:FlxRect, ?frameBorder:FlxPoint):FlxImageFrame
    	{
    		if (frameBorder == null)
    			frameBorder = FlxPoint.weak();

    		var imageFrames:Array<FlxImageFrame> = cast graphic.getFramesCollections(FlxFrameCollectionType.IMAGE);
    		for (imageFrame in imageFrames)
    		{
    			if (imageFrame.equals(frameRect, frameBorder) && imageFrame.frame.type != FlxFrameType.EMPTY)
    				return imageFrame;
    		}

    		frameBorder.putWeak();
    		frameRect.putWeak();
    		return null;
    	}
    public static function fromBitmapAddSpacesAndBorders(source:FlxGraphicAsset, border:FlxPoint, ?region:FlxRect):FlxImageFrame
    	{
    		var graphic:FlxGraphic = FlxG.bitmap.add(source, false);
    		if (graphic == null)
    			return null;

    		var key:String = FlxG.bitmap.getKeyWithSpacesAndBorders(graphic.key, null, null, border, region);
    		var result:FlxGraphic = FlxG.bitmap.get(key);
    		if (result == null)
    		{
    			var bitmap:BitmapData = FlxBitmapDataUtil.addSpacesAndBorders(graphic.bitmap, null, null, border, region);
    			result = FlxG.bitmap.add(bitmap, false, key);
    		}

    		var imageFrame:FlxImageFrame = FlxImageFrame.fromGraphic(graphic);
    		return imageFrame.addBorder(border);
    	}
    public static function fromEmptyFrame(graphic:FlxGraphic, frameRect:FlxRect):FlxImageFrame
    	{
    		if (graphic == null || frameRect == null)
    			return null;

    		// find ImageFrame, if there is one already
    		var imageFrame = FlxImageFrame.findEmptyFrame(graphic, frameRect);
    		if (imageFrame != null)
    			return imageFrame;

    		// or create it, if there is no such object
    		imageFrame = new FlxImageFrame(graphic);
    		imageFrame.addEmptyFrame(frameRect);
    		return imageFrame;
    	}
    public static function fromFrame(source:FlxFrame):FlxImageFrame
    	{
    		var graphic:FlxGraphic = source.parent;
    		var rect:FlxRect = source.frame;

    		var imageFrame:FlxImageFrame = FlxImageFrame.findFrame(graphic, rect);
    		if (imageFrame != null)
    			return imageFrame;

    		imageFrame = new FlxImageFrame(graphic);
    		imageFrame.addSpriteSheetFrame(rect.copyTo(FlxRect.get()));
    		return imageFrame;
    	}
    public static function fromFrameAddSpacesAndBorders(frame:FlxFrame, border:FlxPoint):FlxImageFrame
    	{
    		var bitmap:BitmapData = frame.paint();
    		return FlxImageFrame.fromBitmapAddSpacesAndBorders(bitmap, border);
    	}
    public static function fromGraphic(graphic:FlxGraphic, ?region:FlxRect):FlxImageFrame
    	{
    		// TODO: look into this
    		if (graphic == null || graphic.isDestroyed)
    			return null;

    		// find ImageFrame, if there is one already
    		final checkRegion = FlxRect.get(0, 0, graphic.width, graphic.height);
    		if (region != null)
    			region.copyTo(checkRegion);

    		final imageFrame:FlxImageFrame = FlxImageFrame.findFrame(graphic, checkRegion);
    		checkRegion.put();
    		if (imageFrame != null)
    		{
    			if (region != null)
    				region.putWeak();

    			return imageFrame;
    		}

    		// or create it, if there is no such object
    		final imageFrame = new FlxImageFrame(graphic);

    		if (region == null)
    		{
    			region = FlxRect.weak(0, 0, graphic.width, graphic.height);
    		}
    		else
    		{
    			if (region.width == 0)
    				region.width = graphic.width - region.x;

    			if (region.height == 0)
    				region.height = graphic.height - region.y;
    		}

    		imageFrame.addSpriteSheetFrame(region);
    		return imageFrame;
    	}
    public static function fromImage(source:FlxGraphicAsset):FlxImageFrame
    	{
    		return fromRectangle(source, null);
    	}
    public static function fromRectangle(source:FlxGraphicAsset, ?region:FlxRect):FlxImageFrame
    	{
    		var graphic:FlxGraphic = FlxG.bitmap.add(source, false);
    		return fromGraphic(graphic, region);
    	}
    public function get_frame():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.frames.FlxImageFrame.get_frame");
    }
    function new(parent:FlxGraphic, ?border:FlxPoint)
    	{
    		super(parent, FlxFrameCollectionType.IMAGE, border);
    	}
}
