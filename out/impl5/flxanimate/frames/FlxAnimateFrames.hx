package flxanimate.frames;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxAnimateFrames {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flxanimate.frames.FlxAnimateFrames.boot");
    }
    public static function findImage(Image:FlxGraphicAsset, Path:String):{crash:Bool, ?graphic:FlxGraphic, ?frames:FlxAtlasFrames}
    public static function fromCocos2D(Path:String, ?Image:FlxGraphicAsset):FlxAtlasFrames
    	{
    		if (!Assets.exists(Path))
    			return null;
    		var data:Plist = PropertyList.parse(Assets.getText(Path));

    		var f = findImage(Image, haxe.io.Path.addTrailingSlash(haxe.io.Path.directory(Path)) + data.metadata.target.name);

    		if (f.crash == true)
    			return null;
    		else if (f.frames != null)
    			return f.frames;

    		var frames = new FlxAtlasFrames(f.graphic);

    		var ver2 = data.metadata.format == 2;

    		for (name in Reflect.fields(data.frames))
    		{
    			var data = Reflect.field(data.frames, name);

    			var frame = data.textureRect;
    			var source = data.spriteSourceSize;
    			var offset = data.spriteOffset;
    			var rotated = data.textureRotated;

    			if (ver2)
    			{
    				frame = data.frame;
    				source = data.sourceSize;
    				offset = data.offset;
    				rotated = data.rotated;
    			}

    			var dimensions = FlxRect.get(Std.parseFloat(frame[0]), Std.parseFloat(frame[1]), Std.parseFloat(frame[2]), Std.parseFloat(frame[3]));

    			var sourceSize = FlxPoint.get(Std.parseFloat(source[0]), Std.parseFloat(source[1]));

    			var offset = FlxPoint.get(Std.parseFloat(offset[0]), Std.parseFloat(offset[1]));

    			if (rotated)
    			{
    				dimensions.setSize(dimensions.height, dimensions.width);
    				sourceSize.set(sourceSize.x, sourceSize.y);
    			}

    			sliceFrame(name, rotated, dimensions, sourceSize, offset, frames);
    		}

    		return frames;
    	}
    public static function fromEaselJS(Path:String, ?Image:FlxGraphicAsset):FlxAnimateFrames
    	{
    		var hugeFrames:FlxAnimateFrames = new FlxAnimateFrames();
    		var separatedJS = Assets.getText(Path).split("\n");
    		var lines:Array<String> = [];
    		for (line in separatedJS)
    		{
    			if (StringTools.contains(line, "new createjs.SpriteSheet({"))
    				lines.push(line);
    		}
    		var names:Array<String> = [];
    		var jsons:Array<JSJson> = [];
    		for (line in lines)
    		{
    			names.push(StringTools.replace(line.split(".")[0], "_", " "));
    			var curJson = StringTools.replace(StringTools.replace(line.split("(")[1], ")", ""), ";", "");
    			var parsedJson = haxe.Json.parse(~/({|,\s*)(\S+)(\s*:)/g.replace(curJson, '$1\"$2"$3'));
    			jsons.push(parsedJson);
    		}
    		var prevName = "";
    		var imagePath = Path.split("/");
    		imagePath.pop();
    		for (i in 0...names.length)
    		{
    			var times = 0;
    			var name = names[i];
    			var json = jsons[i];
    			var bitmap = FlxG.bitmap.add(Assets.getBitmapData((Image == null) ? '${imagePath.join("/")}/${json.images[0]}' : Image));
    			var frames = new FlxAtlasFrames(bitmap);
    			var initialFrame = [json.frames[0][5], json.frames[0][6]];
    			for (frame in json.frames)
    			{
    				sliceFrame(name + Std.string(10000 + times).substring(1), false, FlxRect.get(frame[0], frame[1], frame[2], frame[3]), null,
    					FlxPoint.get(frame[5] - initialFrame[0], frame[6] - initialFrame[1]), frames);
    				times++;
    			}
    			hugeFrames.addAtlas(frames);
    		}
    		return hugeFrames;
    	}

    	public static function sliceFrame(name:String, rotated:Bool, dimensions:FlxRect, ?sourceSize:FlxPoint, ?offset:FlxPoint, Frames:FlxAtlasFrames)
    	{
    		if (rotated)
    			dimensions.setSize(dimensions.height, dimensions.width);


    		if (dimensions.width == 0 || dimensions.height == 0)
    			Frames.addEmptyFrame(FlxRect.get(0, 0, 1, 1));
    		else
    			Frames.addAtlasFrame(dimensions, (sourceSize != null) ? sourceSize : FlxPoint.get(dimensions.x, dimensions.y),
    				(offset != null) ? offset.negate() : FlxPoint.get(), name, (rotated) ? ANGLE_NEG_90 : ANGLE_0);
    	}

    	/**
    	 * Helper function to cache the image and check for already made frames with it.
    	 * @param Image 
    	 * @param Path 
    	 */
    	public static function findImage(Image:FlxGraphicAsset, Path:String):{crash:Bool, ?graphic:FlxGraphic, ?frames:FlxAtlasFrames}
    	{
    		if (Image == null)
    		{
    			if (Path != null)
    				Image = Path;
    			else
    				return {crash: true};
    		}
    		var graphic:FlxGraphic = FlxG.bitmap.add(Image);
    		if (graphic == null)
    			return {crash: true};

    		// No need to parse data again
    		var frames:FlxAtlasFrames = FlxAtlasFrames.findFrame(graphic);

    		return {crash: false, graphic: graphic, frames: frames};
    	}
    }
    public static inline function fromEdgeAnimate(Path:String, ?Image:FlxGraphicAsset):FlxAtlasFrames
    	{
    		return fromJson(Path, Image);
    	}
    public static function fromJson(Path:FlxJson, ?Image:FlxGraphicAsset):FlxAtlasFrames
    	{
    		if (Path is String && !Assets.exists(Path))

    			return null;
    		var data:JsonNormal = (Path is String) ? haxe.Json.parse(Assets.getText(Path)) : Path;

    		var f = findImage(Image, haxe.io.Path.addTrailingSlash(haxe.io.Path.directory(Path)) + data.meta.image);

    		if (f.crash == true)
    			return null;
    		else if (f.frames != null)
    			return f.frames;

    		return FlxAtlasFrames.fromTexturePackerJson(Image, data);
    	}
    public static function fromSequence(Path:String, ?ext:String = "png")
    	{
    		var i = 1;

    		var imgs:Array<FlxGraphic> = [];
    		while (Assets.exists(Path + Std.string(10000 + i).substring(1) + '.$ext'))
    		{
    			imgs.push(FlxG.bitmap.add(Path + Std.string(10000 + i).substring(1) + '.$ext'));
    			i++;
    		}

    		var frames = new FlxAtlasFrames(null);
    		for (img in imgs)
    		{
    			var frame = img.imageFrame.frame;
    			frame.name = haxe.io.Path.withoutDirectory(Path) + Std.string(10000 + imgs.indexOf(img)).substring(1);
    			frames.pushFrame(frame);
    		}

    		return frames;
    	}
    public static function fromSparrow(Path:FlxSparrow, ?Image:FlxGraphicAsset):FlxAtlasFrames
    	{
    		if (Path is String && !Assets.exists(Path))
    			return null;

    		var data:Xml = (Path is String) ? Xml.parse(Assets.getText(Path)).firstElement() : Path.firstElement();
    		var f = findImage(Image, haxe.io.Path.addTrailingSlash(haxe.io.Path.directory(Path)) + data.get("imagePath"));

    		if (f.crash == true)
    			return null;
    		else if (f.frames != null)
    			return f.frames;

    		for (node in data.elements())
    		{
    			if (node.exists("w"))
    			{
    				node.set("width", node.get("w"));
    				node.remove("w");
    			}
    			if (node.exists("h"))
    			{
    				node.set("height", node.get("h"));
    				node.remove("h");
    			}
    		}

    		return fromSparrowDirect(f.graphic, data);
    	}
    private static function fromSparrowDirect(source:FlxGraphic, xml:Xml):FlxAtlasFrames
    	{
    		var frames = new FlxAtlasFrames(source);

    		var data:Access = new Access(xml);

    		for (texture in data.nodes.SubTexture)
    		{
    			var name = texture.att.name;
    			var trimmed = texture.has.frameX;
    			var rotated = (texture.has.rotated && texture.att.rotated == "true");
    			var flipX = (texture.has.flipX && texture.att.flipX == "true");
    			var flipY = (texture.has.flipY && texture.att.flipY == "true");
    			var pivotX = (texture.has.pivotX ? Std.parseFloat(texture.att.pivotX) : 0);
    			var pivotY = (texture.has.pivotY ? Std.parseFloat(texture.att.pivotY) : 0);
    			var rect = FlxRect.get(Std.parseFloat(texture.att.x), Std.parseFloat(texture.att.y), Std.parseFloat(texture.att.width),
    				Std.parseFloat(texture.att.height));

    			var size = if (trimmed)
    			{
    				new FlxRect(Std.parseInt(texture.att.frameX), Std.parseInt(texture.att.frameY), Std.parseInt(texture.att.frameWidth),
    					Std.parseInt(texture.att.frameHeight));
    			}
    			else
    			{
    				new FlxRect(0, 0, rect.width, rect.height);
    			}

                if (size.width == 0 || size.height == 0)
                {
                    size.setSize(1,1);
                    frames.addEmptyFrame(size);
                    continue;
                }

    			var angle = rotated ? FlxFrameAngle.ANGLE_NEG_90 : FlxFrameAngle.ANGLE_0;

    			var offset = FlxPoint.get(-size.left, -size.top);
    			var sourceSize = FlxPoint.get(size.width, size.height);

    			offset.subtract(pivotX, pivotY);
    			if (rotated && !trimmed)
    				sourceSize.set(size.height, size.width);

    			frames.addAtlasFrame(rect, sourceSize, offset, name, angle, flipX, flipY);
    		}

    		return frames;
    	}
    public static function fromSpriteMap(Path:FlxSpriteMap, ?Image:FlxGraphicAsset):FlxAtlasFrames
    	{
    		if (Path == null)
    			return null;

    		var json:AnimateAtlas = null;

    		if (Path is String)
    		{
    			var str:String = haxe.io.Path.normalize(cast(Path, String));
    			var text = (StringTools.contains(str, "/")) ? Assets.getText(str) : str;
    			json = haxe.Json.parse(text.split(String.fromCharCode(0xFEFF)).join(""));
    		}
    		else
    			json = Path;

    		if (json == null)
    			return null;

    		var f = findImage(Image, haxe.io.Path.addTrailingSlash(haxe.io.Path.directory(Path)) + json.meta.image);

    		if (f.crash == true)
    			return null;
    		else if (f.frames != null)
    			return f.frames;

    		var frames = new FlxAtlasFrames(f.graphic);

    		for (sprite in json.ATLAS.SPRITES)
    		{
    			var limb = sprite.SPRITE;
    			var rect = FlxRect.get(limb.x, limb.y, limb.w, limb.h);
    			if (limb.rotated)
    				rect.setSize(rect.height, rect.width);

    			sliceFrame(limb.name, limb.rotated, rect, frames);
    		}

    		return frames;
    	}
    public static function fromStarling(Path:FlxSparrow, ?Image:FlxGraphicAsset):FlxAtlasFrames
    	{
    		return fromSparrow(Path, Image);
    	}
    public static function fromTextureAtlas(Path:String):FlxAnimateFrames
    	{
    		var frames:FlxAnimateFrames = new FlxAnimateFrames();

    		var texts = Assets.list(TEXT).filter((text) -> StringTools.startsWith(text, '$Path/sprite'));

    		var texts = [];
    		var isDone = false;

    		if (Assets.exists('$Path/spritemap.json'))
    		{
    			texts.push('$Path/spritemap.json');
    			isDone = true;
    		}

    		var i = 1;
    		while (!isDone)
    		{
    			if (Assets.exists('$Path/spritemap$i.json'))
    				texts.push('$Path/spritemap$i.json');
    			else
    				isDone = true;

    			i++;
    		}

    		for (text in texts)
    		{
    			var spritemapFrames = fromSpriteMap(text);

    			if (spritemapFrames != null)
    				frames.addAtlas(spritemapFrames);
    		}

    		if (frames.frames == [])
    		{
    			FlxG.log.error("the Frames parsing couldn't parse any of the frames, it's completely empty! \n Maybe you misspelled the Path?");
    			return null;
    		}

    		return frames;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flxanimate.frames.FlxAnimateFrames.new");
    }
    public static function sliceFrame(name:String, rotated:Bool, dimensions:FlxRect, ?sourceSize:FlxPoint, ?offset:FlxPoint, Frames:FlxAtlasFrames)
    	{
    		if (rotated)
    			dimensions.setSize(dimensions.height, dimensions.width);


    		if (dimensions.width == 0 || dimensions.height == 0)
    			Frames.addEmptyFrame(FlxRect.get(0, 0, 1, 1));
    		else
    			Frames.addAtlasFrame(dimensions, (sourceSize != null) ? sourceSize : FlxPoint.get(dimensions.x, dimensions.y),
    				(offset != null) ? offset.negate() : FlxPoint.get(), name, (rotated) ? ANGLE_NEG_90 : ANGLE_0);
    	}
}
