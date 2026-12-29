package flixel.group;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTypedSpriteGroup {
    // ---- 字段（成员表实证，157 个）----
    public var add:Dynamic;
    public var clear:Dynamic;
    public var transformChildren_flixel_math_FlxRect:Dynamic;
    public var transformChildren_Int:Dynamic;
    public var transformChildren_flixel_math_FlxPoint:Dynamic;
    public var transformChildren_openfl_display_BlendMode:Dynamic;
    public var multiTransformChildren_Float:Dynamic;
    public var transformChildren_Array_flixel_FlxCamera:Dynamic;
    public var transformChildren_Bool:Dynamic;
    public var transformChildren_Float:Dynamic;
    public var transformChildren_flixel_FlxCamera:Dynamic;
    public var initVars:Dynamic;
    public var destroy:Dynamic;
    public var clone:Dynamic;
    public var isOnScreen:Dynamic;
    public var overlapsPoint:Dynamic;
    public var pixelsOverlapPoint:Dynamic;
    public var update:Dynamic;
    public var draw:Dynamic;
    public var replaceColor:Dynamic;
    public var add:Dynamic;
    public var insert:Dynamic;
    public var preAdd:Dynamic;
    public var recycle:Dynamic;
    public var remove:Dynamic;
    public var replace:Dynamic;
    public var sort:Dynamic;
    public var getFirstAvailable:Dynamic;
    public var getFirstNull:Dynamic;
    public var getFirstExisting:Dynamic;
    public var getFirstAlive:Dynamic;
    public var getFirstDead:Dynamic;
    public var countLiving:Dynamic;
    public var countDead:Dynamic;
    public var getRandom:Dynamic;
    public var iterator:Dynamic;
    public var forEach:Dynamic;
    public var forEachAlive:Dynamic;
    public var forEachDead:Dynamic;
    public var forEachExists:Dynamic;
    public var forEachOfType:Dynamic;
    public var clear:Dynamic;
    public var kill:Dynamic;
    public var revive:Dynamic;
    public var reset:Dynamic;
    public var setPosition:Dynamic;
    public var set_camera:Dynamic;
    public var set_cameras:Dynamic;
    public var set_exists:Dynamic;
    public var set_visible:Dynamic;
    public var set_active:Dynamic;
    public var set_alive:Dynamic;
    public var set_x:Dynamic;
    public var set_y:Dynamic;
    public var set_angle:Dynamic;
    public var set_alpha:Dynamic;
    public var set_facing:Dynamic;
    public var set_flipX:Dynamic;
    public var set_flipY:Dynamic;
    public var set_moves:Dynamic;
    public var set_immovable:Dynamic;
    public var set_solid:Dynamic;
    public var set_color:Dynamic;
    public var set_blend:Dynamic;
    public var set_clipRect:Dynamic;
    public var set_pixelPerfectRender:Dynamic;
    public var set_width:Dynamic;
    public var get_width:Dynamic;
    public var findMinX:Dynamic;
    public var findMinXHelper:Dynamic;
    public var findMaxX:Dynamic;
    public var findMaxXHelper:Dynamic;
    public var set_height:Dynamic;
    public var get_height:Dynamic;
    public var findMinY:Dynamic;
    public var findMinYHelper:Dynamic;
    public var findMaxY:Dynamic;
    public var findMaxYHelper:Dynamic;
    public var get_length:Dynamic;
    public var get_maxSize:Dynamic;
    public var set_maxSize:Dynamic;
    public var get_members:Dynamic;
    public var xTransform:Dynamic;
    public var yTransform:Dynamic;
    public var angleTransform:Dynamic;
    public var alphaTransform:Dynamic;
    public var directAlphaTransform:Dynamic;
    public var facingTransform:Dynamic;
    public var flipXTransform:Dynamic;
    public var flipYTransform:Dynamic;
    public var movesTransform:Dynamic;
    public var pixelPerfectTransform:Dynamic;
    public var gColorTransform:Dynamic;
    public var blendTransform:Dynamic;
    public var immovableTransform:Dynamic;
    public var visibleTransform:Dynamic;
    public var activeTransform:Dynamic;
    public var solidTransform:Dynamic;
    public var aliveTransform:Dynamic;
    public var existsTransform:Dynamic;
    public var cameraTransform:Dynamic;
    public var camerasTransform:Dynamic;
    public var offsetTransform:Dynamic;
    public var originTransform:Dynamic;
    public var scaleTransform:Dynamic;
    public var scrollFactorTransform:Dynamic;
    public var clipRectTransform:Dynamic;
    public var offsetCallback:Dynamic;
    public var originCallback:Dynamic;
    public var scaleCallback:Dynamic;
    public var scrollFactorCallback:Dynamic;
    public var loadGraphicFromSprite:Dynamic;
    public var loadGraphic:Dynamic;
    public var loadRotatedGraphic:Dynamic;
    public var makeGraphic:Dynamic;
    public var set_pixels:Dynamic;
    public var set_frame:Dynamic;
    public var get_pixels:Dynamic;
    public var calcFrame:Dynamic;
    public var resetHelpers:Dynamic;
    public var stamp:Dynamic;
    public var set_frames:Dynamic;
    public var updateColorTransform:Dynamic;
    public var active:Dynamic;
    public var remove:Dynamic;
    public var reset:Dynamic;
    public var set_x:Dynamic;
    public var set_y:Dynamic;
    public var set_alpha:Dynamic;
    public var set_angle:Dynamic;
    public var set_facing:Dynamic;
    public var set_moves:Dynamic;
    public var set_immovable:Dynamic;
    public var x:Dynamic;
    public var y:Dynamic;
    public var alpha:Dynamic;
    public var angle:Dynamic;
    public var facing:Dynamic;
    public var moves:Dynamic;
    public var immovable:Dynamic;
    public var reset:Dynamic;
    public var setPosition:Dynamic;
    public var add:Dynamic;
    public var clear:Dynamic;
    public var length:Dynamic;
    public var add:Dynamic;
    public var update:Dynamic;
    public var add:Dynamic;
    public var reset:Dynamic;
    public var get_length:Dynamic;
    public var exists:Dynamic;
    public var destroy:Dynamic;
    public var length:Dynamic;
    public var insert:Dynamic;
    public var iterator:Dynamic;
    public var remove:Dynamic;
    public var sort:Dynamic;

    inline function activeTransform(Sprite:FlxSprite, Active:Bool)
    		Sprite.active = Active;

    	inline function solidTransform(Sprite:FlxSprite, Solid:Bool)
    		Sprite.solid = Solid;

    	inline function aliveTransform(Sprite:FlxSprite, Alive:Bool)
    		Sprite.alive = Alive;

    	inline function existsTransform(Sprite:FlxSprite, Exists:Bool)
    		Sprite.exists = Exists;

    	inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    public function add(Sprite:T):T
    	{
    		preAdd(Sprite);
    		return group.add(Sprite);
    	}
    inline function aliveTransform(Sprite:FlxSprite, Alive:Bool)
    		Sprite.alive = Alive;

    	inline function existsTransform(Sprite:FlxSprite, Exists:Bool)
    		Sprite.exists = Exists;

    	inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    inline function alphaTransform(Sprite:FlxSprite, Alpha:Float)
    	{
    		if (Sprite.alpha != 0 || Alpha == 0)
    			Sprite.alpha *= Alpha; // multiplication
    		else
    			Sprite.alpha = 1 / Alpha; // direct set to avoid stuck sprites
    	}
    inline function angleTransform(Sprite:FlxSprite, Angle:Float)
    		Sprite.angle += Angle; // addition

    	inline function alphaTransform(Sprite:FlxSprite, Alpha:Float)
    	{
    		if (Sprite.alpha != 0 || Alpha == 0)
    			Sprite.alpha *= Alpha; // multiplication
    		else
    			Sprite.alpha = 1 / Alpha; // direct set to avoid stuck sprites
    	}
    inline function blendTransform(Sprite:FlxSprite, Blend:BlendMode)
    		Sprite.blend = Blend;

    	inline function immovableTransform(Sprite:FlxSprite, Immovable:Bool)
    		Sprite.immovable = Immovable;

    	inline function visibleTransform(Sprite:FlxSprite, Visible:Bool)
    		Sprite.visible = Visible;

    	inline function activeTransform(Sprite:FlxSprite, Active:Bool)
    		Sprite.active = Active;

    	inline function solidTransform(Sprite:FlxSprite, Solid:Bool)
    		Sprite.solid = Solid;

    	inline function aliveTransform(Sprite:FlxSprite, Alive:Bool)
    		Sprite.alive = Alive;

    	inline function existsTransform(Sprite:FlxSprite, Exists:Bool)
    		Sprite.exists = Exists;

    	inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    override inline function calcFrame(RunOnCpp:Bool = false):Void
    	{
    		// Nothing to do here
    	}
    inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    public function clear():Dynamic {
        throw new haxe.Exception("TODO flixel.group.FlxTypedSpriteGroup.clear");
    }
    function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    override public function clone():FlxTypedSpriteGroup<T>
    	{
    		var newGroup = new FlxTypedSpriteGroup<T>(x, y, maxSize);
    		for (sprite in group.members)
    		{
    			if (sprite != null)
    			{
    				newGroup.add(cast sprite.clone());
    			}
    		}
    		return newGroup;
    	}
    public inline function countDead():Int
    	{
    		return group.countDead();
    	}
    public inline function countLiving():Int
    	{
    		return group.countLiving();
    	}
    override public function destroy():Void
    	{
    		// normally don't have to destroy FlxPoints, but these are FlxCallbackPoints!
    		offset = FlxDestroyUtil.destroy(offset);
    		origin = FlxDestroyUtil.destroy(origin);
    		scale = FlxDestroyUtil.destroy(scale);
    		scrollFactor = FlxDestroyUtil.destroy(scrollFactor);

    		@:bypassAccessor
    		group = FlxDestroyUtil.destroy(group);

    		super.destroy();
    	}
    inline function directAlphaTransform(Sprite:FlxSprite, Alpha:Float)
    		Sprite.alpha = Alpha; // direct set

    	inline function facingTransform(Sprite:FlxSprite, Facing:FlxDirectionFlags)
    		Sprite.facing = Facing;

    	inline function flipXTransform(Sprite:FlxSprite, FlipX:Bool)
    		Sprite.flipX = FlipX;

    	inline function flipYTransform(Sprite:FlxSprite, FlipY:Bool)
    		Sprite.flipY = FlipY;

    	inline function movesTransform(Sprite:FlxSprite, Moves:Bool)
    		Sprite.moves = Moves;

    	inline function pixelPerfectTransform(Sprite:FlxSprite, PixelPerfect:Bool)
    		Sprite.pixelPerfectRender = PixelPerfect;

    	inline function gColorTransform(Sprite:FlxSprite, Color:Int)
    		Sprite.color = Color;

    	inline function blendTransform(Sprite:FlxSprite, Blend:BlendMode)
    		Sprite.blend = Blend;

    	inline function immovableTransform(Sprite:FlxSprite, Immovable:Bool)
    		Sprite.immovable = Immovable;

    	inline function visibleTransform(Sprite:FlxSprite, Visible:Bool)
    		Sprite.visible = Visible;

    	inline function activeTransform(Sprite:FlxSprite, Active:Bool)
    		Sprite.active = Active;

    	inline function solidTransform(Sprite:FlxSprite, Solid:Bool)
    		Sprite.solid = Solid;

    	inline function aliveTransform(Sprite:FlxSprite, Alive:Bool)
    		Sprite.alive = Alive;

    	inline function existsTransform(Sprite:FlxSprite, Exists:Bool)
    		Sprite.exists = Exists;

    	inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    override public function draw():Void
    	{
    		group.draw();

    		#if FLX_DEBUG
    		if (FlxG.debugger.drawDebug)
    			drawDebug();
    		#end
    	}
    inline function existsTransform(Sprite:FlxSprite, Exists:Bool)
    		Sprite.exists = Exists;

    	inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    inline function facingTransform(Sprite:FlxSprite, Facing:FlxDirectionFlags)
    		Sprite.facing = Facing;

    	inline function flipXTransform(Sprite:FlxSprite, FlipX:Bool)
    		Sprite.flipX = FlipX;

    	inline function flipYTransform(Sprite:FlxSprite, FlipY:Bool)
    		Sprite.flipY = FlipY;

    	inline function movesTransform(Sprite:FlxSprite, Moves:Bool)
    		Sprite.moves = Moves;

    	inline function pixelPerfectTransform(Sprite:FlxSprite, PixelPerfect:Bool)
    		Sprite.pixelPerfectRender = PixelPerfect;

    	inline function gColorTransform(Sprite:FlxSprite, Color:Int)
    		Sprite.color = Color;

    	inline function blendTransform(Sprite:FlxSprite, Blend:BlendMode)
    		Sprite.blend = Blend;

    	inline function immovableTransform(Sprite:FlxSprite, Immovable:Bool)
    		Sprite.immovable = Immovable;

    	inline function visibleTransform(Sprite:FlxSprite, Visible:Bool)
    		Sprite.visible = Visible;

    	inline function activeTransform(Sprite:FlxSprite, Active:Bool)
    		Sprite.active = Active;

    	inline function solidTransform(Sprite:FlxSprite, Solid:Bool)
    		Sprite.solid = Solid;

    	inline function aliveTransform(Sprite:FlxSprite, Alive:Bool)
    		Sprite.alive = Alive;

    	inline function existsTransform(Sprite:FlxSprite, Exists:Bool)
    		Sprite.exists = Exists;

    	inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    public function findMaxX()
    	{
    		return length == 0 ? x : findMaxXHelper();
    	}
    function findMaxXHelper()
    	{
    		var value = Math.NEGATIVE_INFINITY;
    		for (member in group.members)
    		{
    			if (member == null)
    				continue;

    			var maxX:Float;
    			if (member.flixelType == SPRITEGROUP)
    				maxX = (cast member:FlxSpriteGroup).findMaxX();
    			else
    				maxX = member.x + member.width;

    			if (maxX > value)
    				value = maxX;
    		}
    		return value;
    	}
    public function findMaxY()
    	{
    		return length == 0 ? y : findMaxYHelper();
    	}
    function findMaxYHelper()
    	{
    		var value = Math.NEGATIVE_INFINITY;
    		for (member in group.members)
    		{
    			if (member == null)
    				continue;

    			var maxY:Float;
    			if (member.flixelType == SPRITEGROUP)
    				maxY = (cast member:FlxSpriteGroup).findMaxY();
    			else
    				maxY = member.y + member.height;

    			if (maxY > value)
    				value = maxY;
    		}
    		return value;
    	}
    public function findMinX()
    	{
    		return length == 0 ? x : findMinXHelper();
    	}
    function findMinXHelper()
    	{
    		var value = Math.POSITIVE_INFINITY;
    		for (member in group.members)
    		{
    			if (member == null)
    				continue;

    			var minX:Float;
    			if (member.flixelType == SPRITEGROUP)
    				minX = (cast member:FlxSpriteGroup).findMinX();
    			else
    				minX = member.x;

    			if (minX < value)
    				value = minX;
    		}
    		return value;
    	}
    public function findMinY()
    	{
    		return length == 0 ? y : findMinYHelper();
    	}
    function findMinYHelper()
    	{
    		var value = Math.POSITIVE_INFINITY;
    		for (member in group.members)
    		{
    			if (member == null)
    				continue;

    			var minY:Float;
    			if (member.flixelType == SPRITEGROUP)
    				minY = (cast member:FlxSpriteGroup).findMinY();
    			else
    				minY = member.y;

    			if (minY < value)
    				value = minY;
    		}
    		return value;
    	}
    inline function flipXTransform(Sprite:FlxSprite, FlipX:Bool)
    		Sprite.flipX = FlipX;

    	inline function flipYTransform(Sprite:FlxSprite, FlipY:Bool)
    		Sprite.flipY = FlipY;

    	inline function movesTransform(Sprite:FlxSprite, Moves:Bool)
    		Sprite.moves = Moves;

    	inline function pixelPerfectTransform(Sprite:FlxSprite, PixelPerfect:Bool)
    		Sprite.pixelPerfectRender = PixelPerfect;

    	inline function gColorTransform(Sprite:FlxSprite, Color:Int)
    		Sprite.color = Color;

    	inline function blendTransform(Sprite:FlxSprite, Blend:BlendMode)
    		Sprite.blend = Blend;

    	inline function immovableTransform(Sprite:FlxSprite, Immovable:Bool)
    		Sprite.immovable = Immovable;

    	inline function visibleTransform(Sprite:FlxSprite, Visible:Bool)
    		Sprite.visible = Visible;

    	inline function activeTransform(Sprite:FlxSprite, Active:Bool)
    		Sprite.active = Active;

    	inline function solidTransform(Sprite:FlxSprite, Solid:Bool)
    		Sprite.solid = Solid;

    	inline function aliveTransform(Sprite:FlxSprite, Alive:Bool)
    		Sprite.alive = Alive;

    	inline function existsTransform(Sprite:FlxSprite, Exists:Bool)
    		Sprite.exists = Exists;

    	inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    inline function flipYTransform(Sprite:FlxSprite, FlipY:Bool)
    		Sprite.flipY = FlipY;

    	inline function movesTransform(Sprite:FlxSprite, Moves:Bool)
    		Sprite.moves = Moves;

    	inline function pixelPerfectTransform(Sprite:FlxSprite, PixelPerfect:Bool)
    		Sprite.pixelPerfectRender = PixelPerfect;

    	inline function gColorTransform(Sprite:FlxSprite, Color:Int)
    		Sprite.color = Color;

    	inline function blendTransform(Sprite:FlxSprite, Blend:BlendMode)
    		Sprite.blend = Blend;

    	inline function immovableTransform(Sprite:FlxSprite, Immovable:Bool)
    		Sprite.immovable = Immovable;

    	inline function visibleTransform(Sprite:FlxSprite, Visible:Bool)
    		Sprite.visible = Visible;

    	inline function activeTransform(Sprite:FlxSprite, Active:Bool)
    		Sprite.active = Active;

    	inline function solidTransform(Sprite:FlxSprite, Solid:Bool)
    		Sprite.solid = Solid;

    	inline function aliveTransform(Sprite:FlxSprite, Alive:Bool)
    		Sprite.alive = Alive;

    	inline function existsTransform(Sprite:FlxSprite, Exists:Bool)
    		Sprite.exists = Exists;

    	inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    public inline function forEach(Function:T->Void, Recurse:Bool = false):Void
    	{
    		group.forEach(Function, Recurse);
    	}
    public inline function forEachAlive(Function:T->Void, Recurse:Bool = false):Void
    	{
    		group.forEachAlive(Function, Recurse);
    	}
    public inline function forEachDead(Function:T->Void, Recurse:Bool = false):Void
    	{
    		group.forEachDead(Function, Recurse);
    	}
    public inline function forEachExists(Function:T->Void, Recurse:Bool = false):Void
    	{
    		group.forEachExists(Function, Recurse);
    	}
    public function forEachOfType():Dynamic {
        throw new haxe.Exception("TODO flixel.group.FlxTypedSpriteGroup.forEachOfType");
    }
    inline function gColorTransform(Sprite:FlxSprite, Color:Int)
    		Sprite.color = Color;

    	inline function blendTransform(Sprite:FlxSprite, Blend:BlendMode)
    		Sprite.blend = Blend;

    	inline function immovableTransform(Sprite:FlxSprite, Immovable:Bool)
    		Sprite.immovable = Immovable;

    	inline function visibleTransform(Sprite:FlxSprite, Visible:Bool)
    		Sprite.visible = Visible;

    	inline function activeTransform(Sprite:FlxSprite, Active:Bool)
    		Sprite.active = Active;

    	inline function solidTransform(Sprite:FlxSprite, Solid:Bool)
    		Sprite.solid = Solid;

    	inline function aliveTransform(Sprite:FlxSprite, Alive:Bool)
    		Sprite.alive = Alive;

    	inline function existsTransform(Sprite:FlxSprite, Exists:Bool)
    		Sprite.exists = Exists;

    	inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    public inline function getFirstAlive():T
    	{
    		return group.getFirstAlive();
    	}
    public inline function getFirstAvailable(?ObjectClass:Class<T>, Force:Bool = false):T
    	{
    		return group.getFirstAvailable(ObjectClass, Force);
    	}
    public inline function getFirstDead():T
    	{
    		return group.getFirstDead();
    	}
    public inline function getFirstExisting():T
    	{
    		return group.getFirstExisting();
    	}
    public inline function getFirstNull():Int
    	{
    		return group.getFirstNull();
    	}
    public inline function getRandom(StartIndex:Int = 0, Length:Int = 0):T
    	{
    		return group.getRandom(StartIndex, Length);
    	}
    override function get_height():Float
    	{
    		if (length == 0)
    			return 0;

    		return findMaxYHelper() - findMinYHelper();
    	}
    inline function get_length():Int
    	{
    		return group.length;
    	}
    inline function get_maxSize():Int
    	{
    		return group.maxSize;
    	}
    inline function get_members():Array<T>
    	{
    		return group.members;
    	}
    override function get_pixels():BitmapData
    	{
    		return null;
    	}
    override function get_width():Float
    	{
    		if (length == 0)
    			return 0;

    		return findMaxXHelper() - findMinXHelper();
    	}
    inline function immovableTransform(Sprite:FlxSprite, Immovable:Bool)
    		Sprite.immovable = Immovable;

    	inline function visibleTransform(Sprite:FlxSprite, Visible:Bool)
    		Sprite.visible = Visible;

    	inline function activeTransform(Sprite:FlxSprite, Active:Bool)
    		Sprite.active = Active;

    	inline function solidTransform(Sprite:FlxSprite, Solid:Bool)
    		Sprite.solid = Solid;

    	inline function aliveTransform(Sprite:FlxSprite, Alive:Bool)
    		Sprite.alive = Alive;

    	inline function existsTransform(Sprite:FlxSprite, Exists:Bool)
    		Sprite.exists = Exists;

    	inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    override function initVars():Void
    	{
    		flixelType = SPRITEGROUP;

    		offset = new FlxCallbackPoint(offsetCallback);
    		origin = new FlxCallbackPoint(originCallback);
    		scale = new FlxCallbackPoint(scaleCallback);
    		scrollFactor = new FlxCallbackPoint(scrollFactorCallback);

    		scale.set(1, 1);
    		scrollFactor.set(1, 1);

    		initMotionVars();
    	}
    public function insert(Position:Int, Sprite:T):T
    	{
    		preAdd(Sprite);
    		return group.insert(Position, Sprite);
    	}
    override public function isOnScreen(?Camera:FlxCamera):Bool
    	{
    		for (sprite in group.members)
    		{
    			if (sprite != null && sprite.exists && sprite.visible && sprite.isOnScreen(Camera))
    				return true;
    		}

    		return false;
    	}
    public inline function iterator(?filter:T->Bool):FlxTypedGroupIterator<T>
    	{
    		return new FlxTypedGroupIterator<T>(members, filter);
    	}
    override public function kill():Void
    	{
    		_skipTransformChildren = true;
    		super.kill();
    		_skipTransformChildren = false;
    		group.kill();
    	}
    override public function loadGraphic(Graphic:FlxGraphicAsset, Animated:Bool = false, Width:Int = 0, Height:Int = 0, Unique:Bool = false,
    			?Key:String):FlxSprite
    	{
    		return this;
    	}
    override public function loadGraphicFromSprite(Sprite:FlxSprite):FlxSprite
    	{
    		#if FLX_DEBUG
    		throw "This function is not supported in FlxSpriteGroup";
    		#end
    		return this;
    	}
    override public function loadRotatedGraphic(Graphic:FlxGraphicAsset, Rotations:Int = 16, Frame:Int = -1, AntiAliasing:Bool = false,
    			AutoBuffer:Bool = false, ?Key:String):FlxSprite
    	{
    		#if FLX_DEBUG
    		throw "This function is not supported in FlxSpriteGroup";
    		#end
    		return this;
    	}
    override public function makeGraphic(Width:Int, Height:Int, Color:Int = FlxColor.WHITE, Unique:Bool = false, ?Key:String):FlxSprite
    	{
    		#if FLX_DEBUG
    		throw "This function is not supported in FlxSpriteGroup";
    		#end
    		return this;
    	}
    inline function movesTransform(Sprite:FlxSprite, Moves:Bool)
    		Sprite.moves = Moves;

    	inline function pixelPerfectTransform(Sprite:FlxSprite, PixelPerfect:Bool)
    		Sprite.pixelPerfectRender = PixelPerfect;

    	inline function gColorTransform(Sprite:FlxSprite, Color:Int)
    		Sprite.color = Color;

    	inline function blendTransform(Sprite:FlxSprite, Blend:BlendMode)
    		Sprite.blend = Blend;

    	inline function immovableTransform(Sprite:FlxSprite, Immovable:Bool)
    		Sprite.immovable = Immovable;

    	inline function visibleTransform(Sprite:FlxSprite, Visible:Bool)
    		Sprite.visible = Visible;

    	inline function activeTransform(Sprite:FlxSprite, Active:Bool)
    		Sprite.active = Active;

    	inline function solidTransform(Sprite:FlxSprite, Solid:Bool)
    		Sprite.solid = Solid;

    	inline function aliveTransform(Sprite:FlxSprite, Alive:Bool)
    		Sprite.alive = Alive;

    	inline function existsTransform(Sprite:FlxSprite, Exists:Bool)
    		Sprite.exists = Exists;

    	inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    public function multiTransformChildren_Float():Dynamic {
        throw new haxe.Exception("TODO flixel.group.FlxTypedSpriteGroup.multiTransformChildren_Float");
    }
    public function new(x = 0.0, y = 0.0, maxSize = 0)
    	{
    		initGroup(maxSize);
    		super(x, y);
    	}
    inline function offsetCallback(Offset:FlxPoint)
    		transformChildren(offsetTransform, Offset);

    	inline function originCallback(Origin:FlxPoint)
    		transformChildren(originTransform, Origin);

    	inline function scaleCallback(Scale:FlxPoint)
    		transformChildren(scaleTransform, Scale);

    	inline function scrollFactorCallback(ScrollFactor:FlxPoint)
    		transformChildren(scrollFactorTransform, ScrollFactor);

    	// NON-SUPPORTED FUNCTIONALITY
    	// THESE METHODS ARE OVERRIDDEN FOR SAFETY PURPOSES

    	/**
    	 * This functionality isn't supported in SpriteGroup
    	 * @return this sprite group
    	 */
    	override public function loadGraphicFromSprite(Sprite:FlxSprite):FlxSprite
    	{
    		#if FLX_DEBUG
    		throw "This function is not supported in FlxSpriteGroup";
    		#end
    		return this;
    	}
    inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    inline function originCallback(Origin:FlxPoint)
    		transformChildren(originTransform, Origin);

    	inline function scaleCallback(Scale:FlxPoint)
    		transformChildren(scaleTransform, Scale);

    	inline function scrollFactorCallback(ScrollFactor:FlxPoint)
    		transformChildren(scrollFactorTransform, ScrollFactor);

    	// NON-SUPPORTED FUNCTIONALITY
    	// THESE METHODS ARE OVERRIDDEN FOR SAFETY PURPOSES

    	/**
    	 * This functionality isn't supported in SpriteGroup
    	 * @return this sprite group
    	 */
    	override public function loadGraphicFromSprite(Sprite:FlxSprite):FlxSprite
    	{
    		#if FLX_DEBUG
    		throw "This function is not supported in FlxSpriteGroup";
    		#end
    		return this;
    	}
    inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    override public function overlapsPoint(point:FlxPoint, InScreenSpace:Bool = false, ?Camera:FlxCamera):Bool
    	{
    		var result:Bool = false;
    		for (sprite in group.members)
    		{
    			if (sprite != null && sprite.exists && sprite.visible)
    			{
    				result = result || sprite.overlapsPoint(point, InScreenSpace, Camera);
    			}
    		}

    		return result;
    	}
    inline function pixelPerfectTransform(Sprite:FlxSprite, PixelPerfect:Bool)
    		Sprite.pixelPerfectRender = PixelPerfect;

    	inline function gColorTransform(Sprite:FlxSprite, Color:Int)
    		Sprite.color = Color;

    	inline function blendTransform(Sprite:FlxSprite, Blend:BlendMode)
    		Sprite.blend = Blend;

    	inline function immovableTransform(Sprite:FlxSprite, Immovable:Bool)
    		Sprite.immovable = Immovable;

    	inline function visibleTransform(Sprite:FlxSprite, Visible:Bool)
    		Sprite.visible = Visible;

    	inline function activeTransform(Sprite:FlxSprite, Active:Bool)
    		Sprite.active = Active;

    	inline function solidTransform(Sprite:FlxSprite, Solid:Bool)
    		Sprite.solid = Solid;

    	inline function aliveTransform(Sprite:FlxSprite, Alive:Bool)
    		Sprite.alive = Alive;

    	inline function existsTransform(Sprite:FlxSprite, Exists:Bool)
    		Sprite.exists = Exists;

    	inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    override public function pixelsOverlapPoint(point:FlxPoint, Mask:Int = 0xFF, ?Camera:FlxCamera):Bool
    	{
    		var result:Bool = false;
    		for (sprite in group.members)
    		{
    			if (sprite != null && sprite.exists && sprite.visible)
    			{
    				result = result || sprite.pixelsOverlapPoint(point, Mask, Camera);
    			}
    		}

    		return result;
    	}
    function preAdd(sprite:T):Void
    	{
    		sprite.x += x;
    		sprite.y += y;
    		sprite.alpha *= alpha;
    		sprite.scrollFactor.copyFrom(scrollFactor);
    		sprite.cameras = _cameras; // _cameras instead of cameras because get_cameras() will not return null

    		if (clipRect != null)
    			clipRectTransform(sprite, clipRect);
    	}
    public inline function recycle(?ObjectClass:Class<T>, ?ObjectFactory:Void->T, Force:Bool = false, Revive:Bool = true):T
    	{
    		return group.recycle(ObjectClass, ObjectFactory, Force, Revive);
    	}
    public function remove(sprite:T, splice = false):T
    	{
    		sprite.x -= x;
    		sprite.y -= y;
    		// alpha
    		sprite.cameras = null;
    		return group.remove(sprite, splice);
    	}
    public inline function replace(oldObject:T, newObject:T):T
    	{
    		preAdd(newObject);
    		return group.replace(oldObject, newObject);
    	}
    override public function replaceColor(Color:Int, NewColor:Int, FetchPositions:Bool = false):Array<FlxPoint>
    	{
    		var positions:Array<FlxPoint> = null;
    		if (FetchPositions)
    		{
    			positions = new Array<FlxPoint>();
    		}

    		var spritePositions:Array<FlxPoint>;
    		for (sprite in group.members)
    		{
    			if (sprite != null)
    			{
    				spritePositions = sprite.replaceColor(Color, NewColor, FetchPositions);
    				if (FetchPositions)
    				{
    					positions = positions.concat(spritePositions);
    				}
    			}
    		}

    		return positions;
    	}
    override public function reset(X:Float, Y:Float):Void
    	{
    		for (sprite in group.members)
    		{
    			if (sprite != null)
    				sprite.reset(sprite.x + X - x, sprite.y + Y - y);
    		}

    		// prevent any transformations on children, mainly from setter overrides
    		_skipTransformChildren = true;

    		// recreate super.reset() but call super.revive instead of revive
    		touching = NONE;
    		wasTouching = NONE;
    		x = X;
    		y = Y;
    		// last.set(x, y); // null on sprite groups
    		velocity.zero();
    		super.revive();

    		_skipTransformChildren = false;
    	}
    public function resetHelpers():Dynamic {
        throw new haxe.Exception("TODO flixel.group.FlxTypedSpriteGroup.resetHelpers");
    }
    override public function revive():Void
    	{
    		_skipTransformChildren = true;
    		super.revive(); // calls set_exists and set_alive
    		_skipTransformChildren = false;
    		group.revive();
    	}
    inline function scaleCallback(Scale:FlxPoint)
    		transformChildren(scaleTransform, Scale);

    	inline function scrollFactorCallback(ScrollFactor:FlxPoint)
    		transformChildren(scrollFactorTransform, ScrollFactor);

    	// NON-SUPPORTED FUNCTIONALITY
    	// THESE METHODS ARE OVERRIDDEN FOR SAFETY PURPOSES

    	/**
    	 * This functionality isn't supported in SpriteGroup
    	 * @return this sprite group
    	 */
    	override public function loadGraphicFromSprite(Sprite:FlxSprite):FlxSprite
    	{
    		#if FLX_DEBUG
    		throw "This function is not supported in FlxSpriteGroup";
    		#end
    		return this;
    	}
    inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    inline function scrollFactorCallback(ScrollFactor:FlxPoint)
    		transformChildren(scrollFactorTransform, ScrollFactor);

    	// NON-SUPPORTED FUNCTIONALITY
    	// THESE METHODS ARE OVERRIDDEN FOR SAFETY PURPOSES

    	/**
    	 * This functionality isn't supported in SpriteGroup
    	 * @return this sprite group
    	 */
    	override public function loadGraphicFromSprite(Sprite:FlxSprite):FlxSprite
    	{
    		#if FLX_DEBUG
    		throw "This function is not supported in FlxSpriteGroup";
    		#end
    		return this;
    	}
    inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    override public function setPosition(X:Float = 0, Y:Float = 0):Void
    	{
    		// Transform children by the movement delta
    		var dx:Float = X - x;
    		var dy:Float = Y - y;
    		multiTransformChildren([xTransform, yTransform], [dx, dy]);

    		// don't transform children twice
    		_skipTransformChildren = true;
    		x = X; // this calls set_x
    		y = Y; // this calls set_y
    		_skipTransformChildren = false;
    	}
    override function set_active(Value:Bool):Bool
    	{
    		if (exists && active != Value)
    			transformChildren(activeTransform, Value);
    		return super.set_active(Value);
    	}
    override function set_alive(Value:Bool):Bool
    	{
    		if (alive != Value)
    			transformChildren(aliveTransform, Value);
    		return super.set_alive(Value);
    	}
    override function set_alpha(Value:Float):Float
    	{
    		Value = FlxMath.bound(Value, 0, 1);

    		if (exists && alpha != Value)
    		{
    			var factor:Float = (alpha > 0) ? Value / alpha : 0;
    			if (!directAlpha && alpha != 0)
    				transformChildren(alphaTransform, factor);
    			else
    				transformChildren(directAlphaTransform, Value);
    		}
    		return alpha = Value;
    	}
    override function set_angle(Value:Float):Float
    	{
    		if (exists && angle != Value)
    			transformChildren(angleTransform, Value - angle);// offset
    		return angle = Value;
    	}
    override function set_blend(Value:BlendMode):BlendMode
    	{
    		if (exists && blend != Value)
    			transformChildren(blendTransform, Value);
    		return blend = Value;
    	}
    override function set_camera(Value:FlxCamera):FlxCamera
    	{
    		if (camera != Value)
    			transformChildren(cameraTransform, Value);
    		return super.set_camera(Value);
    	}
    override function set_cameras(Value:Array<FlxCamera>):Array<FlxCamera>
    	{
    		if (_cameras != Value)
    			transformChildren(camerasTransform, Value);
    		return super.set_cameras(Value);
    	}
    override function set_clipRect(rect:FlxRect):FlxRect
    	{
    		if (exists)
    			transformChildren(clipRectTransform, rect);
    		return super.set_clipRect(rect);
    	}
    override function set_color(Value:Int):Int
    	{
    		if (exists && color != Value)
    			transformChildren(gColorTransform, Value);
    		return color = Value;
    	}
    override function set_exists(Value:Bool):Bool
    	{
    		if (exists != Value)
    			transformChildren(existsTransform, Value);
    		return super.set_exists(Value);
    	}
    override function set_facing(Value:FlxDirectionFlags):FlxDirectionFlags
    	{
    		if (exists && facing != Value)
    			transformChildren(facingTransform, Value);
    		return facing = Value;
    	}
    override function set_flipX(Value:Bool):Bool
    	{
    		if (exists && flipX != Value)
    			transformChildren(flipXTransform, Value);
    		return flipX = Value;
    	}
    override function set_flipY(Value:Bool):Bool
    	{
    		if (exists && flipY != Value)
    			transformChildren(flipYTransform, Value);
    		return flipY = Value;
    	}
    override function set_frame(Value:FlxFrame):FlxFrame
    	{
    		return Value;
    	}
    override function set_frames(Frames:FlxFramesCollection):FlxFramesCollection
    	{
    		return Frames;
    	}
    override function set_height(Value:Float):Float
    	{
    		return Value;
    	}
    override function set_immovable(Value:Bool):Bool
    	{
    		if (exists && immovable != Value)
    			transformChildren(immovableTransform, Value);
    		return immovable = Value;
    	}
    inline function set_maxSize(Size:Int):Int
    	{
    		return group.maxSize = Size;
    	}
    override function set_moves(Value:Bool):Bool
    	{
    		if (exists && moves != Value)
    			transformChildren(movesTransform, Value);
    		return moves = Value;
    	}
    override function set_pixelPerfectRender(Value:Bool):Bool
    	{
    		if (exists && pixelPerfectRender != Value)
    			transformChildren(pixelPerfectTransform, Value);
    		return super.set_pixelPerfectRender(Value);
    	}
    override function set_pixels(Value:BitmapData):BitmapData
    	{
    		return Value;
    	}
    override function set_solid(Value:Bool):Bool
    	{
    		if (exists && solid != Value)
    			transformChildren(solidTransform, Value);
    		return super.set_solid(Value);
    	}
    override function set_visible(Value:Bool):Bool
    	{
    		if (exists && visible != Value)
    			transformChildren(visibleTransform, Value);
    		return super.set_visible(Value);
    	}
    override function set_width(Value:Float):Float
    	{
    		return Value;
    	}
    override function set_x(Value:Float):Float
    	{
    		if (exists && x != Value)
    			transformChildren(xTransform, Value - x);// offset
    		return x = Value;
    	}
    override function set_y(Value:Float):Float
    	{
    		if (exists && y != Value)
    			transformChildren(yTransform, Value - y);// offset
    		return y = Value;
    	}
    inline function solidTransform(Sprite:FlxSprite, Solid:Bool)
    		Sprite.solid = Solid;

    	inline function aliveTransform(Sprite:FlxSprite, Alive:Bool)
    		Sprite.alive = Alive;

    	inline function existsTransform(Sprite:FlxSprite, Exists:Bool)
    		Sprite.exists = Exists;

    	inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    public inline function sort(Function:Int->T->T->Int, Order:Int = FlxSort.ASCENDING):Void
    	{
    		group.sort(Function, Order);
    	}
    override public inline function stamp(Brush:FlxSprite, X:Int = 0, Y:Int = 0):Void {}
    public function transformChildren_Array_flixel_FlxCamera():Dynamic {
        throw new haxe.Exception("TODO flixel.group.FlxTypedSpriteGroup.transformChildren_Array_flixel_FlxCamera");
    }
    public function transformChildren_Bool():Dynamic {
        throw new haxe.Exception("TODO flixel.group.FlxTypedSpriteGroup.transformChildren_Bool");
    }
    public function transformChildren_Float():Dynamic {
        throw new haxe.Exception("TODO flixel.group.FlxTypedSpriteGroup.transformChildren_Float");
    }
    public function transformChildren_Int():Dynamic {
        throw new haxe.Exception("TODO flixel.group.FlxTypedSpriteGroup.transformChildren_Int");
    }
    public function transformChildren_flixel_FlxCamera():Dynamic {
        throw new haxe.Exception("TODO flixel.group.FlxTypedSpriteGroup.transformChildren_flixel_FlxCamera");
    }
    public function transformChildren_flixel_math_FlxPoint():Dynamic {
        throw new haxe.Exception("TODO flixel.group.FlxTypedSpriteGroup.transformChildren_flixel_math_FlxPoint");
    }
    public function transformChildren_flixel_math_FlxRect():Dynamic {
        throw new haxe.Exception("TODO flixel.group.FlxTypedSpriteGroup.transformChildren_flixel_math_FlxRect");
    }
    public function transformChildren_openfl_display_BlendMode():Dynamic {
        throw new haxe.Exception("TODO flixel.group.FlxTypedSpriteGroup.transformChildren_openfl_display_BlendMode");
    }
    override public function update(elapsed:Float):Void
    	{
    		group.update(elapsed);

    		if (path != null && path.active)
    			path.update(elapsed);

    		if (moves)
    			updateMotion(elapsed);
    	}
    public function updateColorTransform():Dynamic {
        throw new haxe.Exception("TODO flixel.group.FlxTypedSpriteGroup.updateColorTransform");
    }
    inline function visibleTransform(Sprite:FlxSprite, Visible:Bool)
    		Sprite.visible = Visible;

    	inline function activeTransform(Sprite:FlxSprite, Active:Bool)
    		Sprite.active = Active;

    	inline function solidTransform(Sprite:FlxSprite, Solid:Bool)
    		Sprite.solid = Solid;

    	inline function aliveTransform(Sprite:FlxSprite, Alive:Bool)
    		Sprite.alive = Alive;

    	inline function existsTransform(Sprite:FlxSprite, Exists:Bool)
    		Sprite.exists = Exists;

    	inline function cameraTransform(Sprite:FlxSprite, Camera:FlxCamera)
    		Sprite.camera = Camera;

    	inline function camerasTransform(Sprite:FlxSprite, Cameras:Array<FlxCamera>)
    		Sprite.cameras = Cameras;

    	inline function offsetTransform(Sprite:FlxSprite, Offset:FlxPoint)
    		Sprite.offset.copyFrom(Offset);

    	inline function originTransform(Sprite:FlxSprite, Origin:FlxPoint)
    		Sprite.origin.set(x + origin.x - Sprite.x, y + origin.y - Sprite.y);

    	inline function scaleTransform(Sprite:FlxSprite, Scale:FlxPoint)
    		Sprite.scale.copyFrom(Scale);

    	inline function scrollFactorTransform(Sprite:FlxSprite, ScrollFactor:FlxPoint)
    		Sprite.scrollFactor.copyFrom(ScrollFactor);

    	function clipRectTransform(Sprite:FlxSprite, ClipRect:FlxRect)
    	{
    		if (ClipRect == null)
    			Sprite.clipRect = null;
    		else
    			Sprite.clipRect = FlxRect.get(ClipRect.x - Sprite.x + x, ClipRect.y - Sprite.y + y, ClipRect.width, ClipRect.height);
    	}
    inline function xTransform(Sprite:FlxSprite, X:Float)
    		Sprite.x += X; // addition

    	inline function yTransform(Sprite:FlxSprite, Y:Float)
    		Sprite.y += Y; // addition

    	inline function angleTransform(Sprite:FlxSprite, Angle:Float)
    		Sprite.angle += Angle; // addition

    	inline function alphaTransform(Sprite:FlxSprite, Alpha:Float)
    	{
    		if (Sprite.alpha != 0 || Alpha == 0)
    			Sprite.alpha *= Alpha; // multiplication
    		else
    			Sprite.alpha = 1 / Alpha; // direct set to avoid stuck sprites
    	}
    inline function yTransform(Sprite:FlxSprite, Y:Float)
    		Sprite.y += Y; // addition

    	inline function angleTransform(Sprite:FlxSprite, Angle:Float)
    		Sprite.angle += Angle; // addition

    	inline function alphaTransform(Sprite:FlxSprite, Alpha:Float)
    	{
    		if (Sprite.alpha != 0 || Alpha == 0)
    			Sprite.alpha *= Alpha; // multiplication
    		else
    			Sprite.alpha = 1 / Alpha; // direct set to avoid stuck sprites
    	}
}
