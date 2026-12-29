package flixel.graphics.frames;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxAtlasFrames {
    // ---- 字段（成员表实证，13 个）----
    public var destroy:Dynamic;
    public var addBorder:Dynamic;
    public var addAtlas:Dynamic;
    public var concat:Dynamic;
    public var fromAseprite:Dynamic;
    public var fromTexturePackerJson:Dynamic;
    public var texturePackerHelper:Dynamic;
    public var fromLibGdx:Dynamic;
    public var getDimensions:Dynamic;
    public var fromSparrow:Dynamic;
    public var fromTexturePackerXml:Dynamic;
    public var fromSpriteSheetPacker:Dynamic;
    public var findFrame:Dynamic;

    public function addAtlas(collection:FlxAtlasFrames, overwriteHash = false)
    	{
    		for (frame in collection.frames)
    			pushFrame(frame, overwriteHash);

    		if (!usedGraphics.contains(collection.parent))
    		{
    			usedGraphics.push(collection.parent);
    			collection.parent.incrementUseCount();
    		}

    		return this;
    	}
    override public function addBorder(border:FlxPoint):FlxAtlasFrames
    	{
    		var resultBorder = FlxPoint.weak().add(this.border).add(border);
    		var atlasFrames = FlxAtlasFrames.findFrame(parent, resultBorder);
    		if (atlasFrames != null)
    			return atlasFrames;

    		atlasFrames = new FlxAtlasFrames(parent, resultBorder);

    		for (frame in frames)
    			atlasFrames.pushFrame(frame.setBorderTo(border));

    		return atlasFrames;
    	}
    public function concat(collection:FlxAtlasFrames, overwriteHash = false)
    	{
    		final newCollection = new FlxAtlasFrames(parent);
    		newCollection.addAtlas(this);
    		newCollection.addAtlas(this, overwriteHash);
    		return this;
    	}
    override function destroy()
    	{
    		while (usedGraphics.length > 0)
    			usedGraphics.shift().decrementUseCount();

    		super.destroy();
    	}
    public static function findFrame(graphic:FlxGraphic, ?border:FlxPoint):FlxAtlasFrames
    	{
    		if (border == null)
    			return findFrameWithBorder(graphic, 0, 0);

    		final result = findFrameWithBorder(graphic, Math.round(border.x), Math.round(border.y));
    		border.putWeak();
    		return result;
    	}
    public static inline function fromAseprite(source:FlxGraphicAsset, description:FlxAsepriteJsonAsset):FlxAtlasFrames
    	{
    		return fromTexturePackerJson(source, description, true);
    	}
    public static function fromLibGdx(source:FlxGraphicAsset, description:String):FlxAtlasFrames
    	{
    		var graphic:FlxGraphic = FlxG.bitmap.add(source);
    		if (graphic == null)
    			return null;

    		// No need to parse data again
    		var frames:FlxAtlasFrames = FlxAtlasFrames.findFrame(graphic);
    		if (frames != null)
    			return frames;

    		if ((graphic == null) || (description == null))
    			return null;

    		frames = new FlxAtlasFrames(graphic);

    		if (FlxG.assets.exists(description))
    			description = FlxG.assets.getTextUnsafe(description);

    		var pack:String = StringTools.trim(description);
    		var lines:Array<String> = pack.split("\n");

    		// find the "repeat" option and skip unused data
    		var repeatLine:Int = (lines[3].indexOf("repeat:") > -1) ? 3 : 4;
    		lines.splice(0, repeatLine + 1);

    		var numElementsPerImage:Int = 7;
    		var numImages:Int = Std.int(lines.length / numElementsPerImage);

    		for (i in 0...numImages)
    		{
    			var curIndex = i * numElementsPerImage;

    			var name = lines[curIndex++];
    			var rotated = (lines[curIndex++].indexOf("true") >= 0);
    			var angle = rotated ? FlxFrameAngle.ANGLE_90 : FlxFrameAngle.ANGLE_0;

    			var tempString = lines[curIndex++];
    			var size = getDimensions(tempString);

    			var imageX = size.x;
    			var imageY = size.y;

    			tempString = lines[curIndex++];
    			size = getDimensions(tempString);

    			var imageWidth = size.x;
    			var imageHeight = size.y;

    			var rect = FlxRect.get(imageX, imageY, imageWidth, imageHeight);

    			tempString = lines[curIndex++];
    			size = getDimensions(tempString);

    			var sourceSize = FlxPoint.get(size.x, size.y);

    			tempString = lines[curIndex++];
    			size = getDimensions(tempString);

    			tempString = lines[curIndex++];
    			var index = Std.parseInt(tempString.split(':')[1]);

    			if (index != -1)
    				name += '_$index';

    			// this should be how it is, but libgdx's texture packer tool
    			// currently outputs the offset from the bottom left, instead:
    			// var offset = FlxPoint.get(size.x, size.y);
    			// workaround for https://github.com/libgdx/libgdx/issues/4288
    			var offset = FlxPoint.get(size.x, sourceSize.y - size.y - imageHeight);
    			frames.addAtlasFrame(rect, sourceSize, offset, name, angle);
    		}

    		return frames;
    	}
    public static function fromSparrow(source:FlxGraphicAsset, xml:FlxXmlAsset):FlxAtlasFrames
    	{
    		var graphic:FlxGraphic = FlxG.bitmap.add(source);
    		if (graphic == null)
    			return null;
    		// No need to parse data again
    		var frames:FlxAtlasFrames = FlxAtlasFrames.findFrame(graphic);
    		if (frames != null)
    			return frames;

    		if (graphic == null || xml == null)
    			return null;

    		frames = new FlxAtlasFrames(graphic);

    		var data:Access = new Access(xml.getXml().firstElement());

    		final size = FlxRect.get();
    		for (texture in data.nodes.SubTexture)
    		{
    			if (!texture.has.width && texture.has.w)
    				throw "Sparrow v1 is not supported, use Sparrow v2";

    			var name = texture.att.name;
    			var trimmed = texture.has.frameX;
    			var rotated = (texture.has.rotated && texture.att.rotated == "true");
    			var flipX = (texture.has.flipX && texture.att.flipX == "true");
    			var flipY = (texture.has.flipY && texture.att.flipY == "true");

    			var rect = FlxRect.get(Std.parseFloat(texture.att.x), Std.parseFloat(texture.att.y), Std.parseFloat(texture.att.width),
    				Std.parseFloat(texture.att.height));

    			if (trimmed)
    			{
    				size.set(Std.parseInt(texture.att.frameX), Std.parseInt(texture.att.frameY), Std.parseInt(texture.att.frameWidth),
    					Std.parseInt(texture.att.frameHeight));
    			}
    			else
    			{
    				size.set(0, 0, rect.width, rect.height);
    			}


    			var angle = rotated ? FlxFrameAngle.ANGLE_NEG_90 : FlxFrameAngle.ANGLE_0;

    			var offset = FlxPoint.get(-size.x, -size.y);
    			var sourceSize = FlxPoint.get(size.width, size.height);

    			if (rotated && !trimmed)
    				sourceSize.set(size.height, size.width);

    			// Prevents issues caused by adding frames of size 0
    			if (rect.width == 0 || rect.height == 0)
                {
                    if (!trimmed)
                        size.setSize(1,1);

                    var frame = frames.addEmptyFrame(size);

                    frame.name = name;
                    frame.offset.copyFrom(offset);

                    continue;
                }

    			frames.addAtlasFrame(rect, sourceSize, offset, name, angle, flipX, flipY);
    		}
    		size.put();

    		return frames;
    	}
    public static function fromSpriteSheetPacker(Source:FlxGraphicAsset, Description:String):FlxAtlasFrames
    	{
    		var graphic:FlxGraphic = FlxG.bitmap.add(Source);
    		if (graphic == null)
    			return null;

    		// No need to parse data again
    		var frames = FlxAtlasFrames.findFrame(graphic);
    		if (frames != null)
    			return frames;

    		if (graphic == null || Description == null)
    			return null;

    		frames = new FlxAtlasFrames(graphic);

    		if (FlxG.assets.exists(Description))
    			Description = FlxG.assets.getTextUnsafe(Description);

    		var pack = StringTools.trim(Description);
    		var lines:Array<String> = pack.split("\n");

    		for (i in 0...lines.length)
    		{
    			var currImageData = lines[i].split("=");
    			var name = StringTools.trim(currImageData[0]);
    			var currImageRegion = StringTools.trim(currImageData[1]).split(" ");

    			var rect = FlxRect.get(Std.parseInt(currImageRegion[0]), Std.parseInt(currImageRegion[1]), Std.parseInt(currImageRegion[2]),
    				Std.parseInt(currImageRegion[3]));
    			var sourceSize = FlxPoint.get(rect.width, rect.height);
    			var offset = FlxPoint.get();

    			frames.addAtlasFrame(rect, sourceSize, offset, name, FlxFrameAngle.ANGLE_0);
    		}

    		return frames;
    	}
    public static function fromTexturePackerJson(source:FlxGraphicAsset, description:FlxTexturePackerJsonAsset, useFrameDuration = false):FlxAtlasFrames
    	{
    		var graphic:FlxGraphic = FlxG.bitmap.add(source, false);
    		if (graphic == null)
    			return null;

    		// No need to parse data again
    		var frames:FlxAtlasFrames = FlxAtlasFrames.findFrame(graphic);
    		if (frames != null)
    			return frames;

    		if (graphic == null || description == null)
    			return null;

    		frames = new FlxAtlasFrames(graphic);

    		final data:TexturePackerAtlas = description.getData();
    		// JSON-Array
    		if (data.frames.isArray())
    		{
    			for (frame in data.frames.toArray())
    				texturePackerHelper(frame.filename, frame, frames, useFrameDuration);
    		}
    		// JSON-Hash
    		else
    		{
    			for (name=>frame in data.frames.toHash())
    				texturePackerHelper(name, frame, frames, useFrameDuration);
    		}

    		return frames;
    	}
    public static function fromTexturePackerXml(source:FlxGraphicAsset, xml:FlxXmlAsset):FlxAtlasFrames
    	{
    		final graphic:FlxGraphic = FlxG.bitmap.add(source, false);
    		if (graphic == null)
    			return null;

    		// No need to parse data again
    		var frames = FlxAtlasFrames.findFrame(graphic);
    		if (frames != null)
    			return frames;

    		if (graphic == null || xml == null)
    			return null;

    		frames = new FlxAtlasFrames(graphic);

    		final data = xml.getXml();

    		for (sprite in data.firstElement().elements())
    		{
    			var trimmed = (sprite.exists("oX") || sprite.exists("oY"));
    			var rotated = (sprite.exists("r") && sprite.get("r") == "y");
    			var angle = (rotated) ? FlxFrameAngle.ANGLE_NEG_90 : FlxFrameAngle.ANGLE_0;
    			var name = sprite.get("n");
    			var offset = FlxPoint.get(0, 0);
    			var rect = FlxRect.get(Std.parseInt(sprite.get("x")), Std.parseInt(sprite.get("y")), Std.parseInt(sprite.get("w")), Std.parseInt(sprite.get("h")));
    			var sourceSize = FlxPoint.get(rect.width, rect.height);

    			if (trimmed)
    			{
    				offset.set(Std.parseInt(sprite.get("oX")), Std.parseInt(sprite.get("oY")));
    				sourceSize.set(Std.parseInt(sprite.get("oW")), Std.parseInt(sprite.get("oH")));
    			}

    			frames.addAtlasFrame(rect, sourceSize, offset, name, angle);
    		}

    		return frames;
    	}
    public function getDimensions():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.frames.FlxAtlasFrames.getDimensions");
    }
    public function new(parent:FlxGraphic, ?border:FlxPoint)
    	{
    		super(parent, FlxFrameCollectionType.ATLAS, border);
    	}
    static function texturePackerHelper(frameName:String, frameData:TexturePackerAtlasFrame, frames:FlxAtlasFrames, useFrameDuration = false):Void
    	{
    		final rotated:Bool = frameData.rotated;
    		var angle:FlxFrameAngle = FlxFrameAngle.ANGLE_0;
    		var frameRect:FlxRect = null;

    		final frame = frameData.frame;
    		if (rotated)
    		{
    			frameRect = FlxRect.get(frame.x, frame.y, frame.h, frame.w);
    			angle = FlxFrameAngle.ANGLE_NEG_90;
    		}
    		else
    		{
    			frameRect = FlxRect.get(frame.x, frame.y, frame.w, frame.h);
    		}

    		final sourceSize = FlxPoint.get(frameData.sourceSize.w, frameData.sourceSize.h);
    		final offset = FlxPoint.get(frameData.spriteSourceSize.x, frameData.spriteSourceSize.y);
    		final duration = (useFrameDuration && frameData.duration != null) ? frameData.duration / 1000 : 0;
    		frames.addAtlasFrame(frameRect, sourceSize, offset, frameName, angle, false, false, duration);
    	}
}
