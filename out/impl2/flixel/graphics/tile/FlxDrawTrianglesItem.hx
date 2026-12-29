package flixel.graphics.tile;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxDrawTrianglesItem {
    // ---- 字段（成员表实证，8 个）----
    public var render:Dynamic;
    public var reset:Dynamic;
    public var dispose:Dynamic;
    public var addTriangles:Dynamic;
    public var setParameterValue:Dynamic;
    public var addQuad:Dynamic;
    public var get_numVertices:Dynamic;
    public var get_numTriangles:Dynamic;

    override public function addQuad(frame:FlxFrame, matrix:FlxMatrix, ?transform:ColorTransform):Void
    	{
    		final prevVerticesPos = verticesPosition;
    		final prevNumberOfVertices = numVertices;

    		final w = frame.frame.width;
    		final h = frame.frame.height;
    		vertices[prevVerticesPos + 0] = matrix.transformX(0, 0); // left
    		vertices[prevVerticesPos + 1] = matrix.transformY(0, 0); // top
    		vertices[prevVerticesPos + 2] = matrix.transformX(w, 0); // right
    		vertices[prevVerticesPos + 3] = matrix.transformY(w, 0); // top
    		vertices[prevVerticesPos + 4] = matrix.transformX(0, h); // left
    		vertices[prevVerticesPos + 5] = matrix.transformY(0, h); // bottom
    		vertices[prevVerticesPos + 6] = matrix.transformX(w, h); // right
    		vertices[prevVerticesPos + 7] = matrix.transformY(w, h); // bottom

    		uvtData[prevVerticesPos + 0] = frame.uv.left;
    		uvtData[prevVerticesPos + 1] = frame.uv.top;
    		uvtData[prevVerticesPos + 2] = frame.uv.right;
    		uvtData[prevVerticesPos + 3] = frame.uv.top;
    		uvtData[prevVerticesPos + 4] = frame.uv.left;
    		uvtData[prevVerticesPos + 5] = frame.uv.bottom;
    		uvtData[prevVerticesPos + 6] = frame.uv.right;
    		uvtData[prevVerticesPos + 7] = frame.uv.bottom;

    		final prevIndicesPos = indicesPosition;
    		indices[prevIndicesPos + 0] = prevNumberOfVertices + 0; // TL
    		indices[prevIndicesPos + 1] = prevNumberOfVertices + 1; // TR
    		indices[prevIndicesPos + 2] = prevNumberOfVertices + 2; // BL
    		indices[prevIndicesPos + 3] = prevNumberOfVertices + 1; // TR
    		indices[prevIndicesPos + 4] = prevNumberOfVertices + 2; // BL
    		indices[prevIndicesPos + 5] = prevNumberOfVertices + 3; // BR

    		alphas.pushMany(INDICES_PER_QUAD, transform);

    		if (colored)
    		{
    			if (colorMultipliers.numIndices < indicesPosition)
    				colorMultipliers.padTo(indicesPosition);

    			colorMultipliers.pushMany(INDICES_PER_QUAD, transform);
    		}

    		if (hasColorOffsets)
    		{
    			if (colorOffsets.numIndices < indicesPosition)
    				colorOffsets.padTo(indicesPosition);

    			colorOffsets.pushMany(INDICES_PER_QUAD, transform);
    		}

    		verticesPosition += 8;
    		indicesPosition += 6;
    	}
    public function addTriangles(vertices:DrawData<Float>, indices:DrawData<Int>, uvtData:DrawData<Float>, ?colors:DrawData<Int>, ?position:FlxPoint,
    			?cameraBounds:FlxRect, ?transform:ColorTransform):Void
    	{
    		if (position == null)
    			position = point.zero();

    		if (cameraBounds == null)
    			cameraBounds = rect.set(0, 0, FlxG.width, FlxG.height);

    		var verticesLength:Int = vertices.length;
    		var prevVerticesLength:Int = this.vertices.length;
    		var numberOfVertices:Int = Std.int(verticesLength / 2);
    		var prevIndicesLength:Int = this.indices.length;
    		var prevUVTDataLength:Int = this.uvtData.length;
    		var prevNumberOfVertices:Int = this.numVertices;

    		var tempX:Float, tempY:Float;
    		var i:Int = 0;
    		var currentVertexPosition:Int = prevVerticesLength;

    		while (i < verticesLength)
    		{
    			tempX = position.x + vertices[i];
    			tempY = position.y + vertices[i + 1];

    			this.vertices[currentVertexPosition++] = tempX;
    			this.vertices[currentVertexPosition++] = tempY;

    			if (i == 0)
    			{
    				bounds.set(tempX, tempY, 0, 0);
    			}
    			else
    			{
    				inflateBounds(bounds, tempX, tempY);
    			}

    			i += 2;
    		}

    		var indicesLength:Int = indices.length;
    		if (!cameraBounds.overlaps(bounds))
    		{
    			this.vertices.splice(this.vertices.length - verticesLength, verticesLength);
    		}
    		else
    		{
    			var uvtDataLength:Int = uvtData.length;
    			for (i in 0...uvtDataLength)
    			{
    				this.uvtData[prevUVTDataLength + i] = uvtData[i];
    			}

    			for (i in 0...indicesLength)
    			{
    				this.indices[prevIndicesLength + i] = indices[i] + prevNumberOfVertices;
    			}

    			alphas.pushMany(indicesLength, transform);

    			if (colored)
    			{
    				if (colorMultipliers.numIndices < indicesPosition)
    					colorMultipliers.padTo(indicesPosition);

    				if (colors != null && colors.length < indicesLength && colors.length > 0)
    					FlxG.log.warn('Expected a color for each indice pair ($indicesLength), got ${colors.length}');

    				if (colors != null && colors.length == indicesLength)
    					colorMultipliers.pushColors(colors, transform);
    				else
    					colorMultipliers.pushMany(indicesLength, transform);
    			}

    			if (hasColorOffsets)
    			{
    				if (colorOffsets.numIndices < indicesPosition)
    					colorOffsets.padTo(indicesPosition);

    				colorOffsets.pushMany(indicesLength, transform);
    			}

    			verticesPosition += verticesLength;
    			indicesPosition += indicesLength;
    		}

    		position.putWeak();
    		cameraBounds.putWeak();
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.tile.FlxDrawTrianglesItem.boot");
    }
    override public function dispose():Void
    	{
    		super.dispose();

    		vertices = null;
    		indices = null;
    		uvtData = null;
    		bounds = null;
    		alphas.clear();
    		colorMultipliers.clear();
    		colorOffsets.clear();
    	}
    override function get_numTriangles():Int
    	{
    		return Std.int(indices.length / 3);
    	}
    override function get_numVertices():Int
    	{
    		return Std.int(vertices.length / 2);
    	}
    public static inline function inflateBounds(bounds:FlxRect, x:Float, y:Float):FlxRect
    	{
    		if (x < bounds.x)
    		{
    			bounds.width += bounds.x - x;
    			bounds.x = x;
    		}

    		if (y < bounds.y)
    		{
    			bounds.height += bounds.y - y;
    			bounds.y = y;
    		}

    		if (x > bounds.x + bounds.width)
    		{
    			bounds.width = x - bounds.x;
    		}

    		if (y > bounds.y + bounds.height)
    		{
    			bounds.height = y - bounds.y;
    		}

    		return bounds;
    	}
    public function new()
    	{
    		super();
    		type = FlxDrawItemType.TRIANGLES;
    	}
    override public function render(camera:FlxCamera):Void
    	{
    		if (numTriangles <= 0)
    			return;

    		#if !flash
    		var shader = shader != null ? shader : graphics.shader;
    		shader.bitmap.input = graphics.bitmap;
    		shader.bitmap.filter = (camera.antialiasing || antialiasing) ? LINEAR : NEAREST;
    		shader.bitmap.wrap = REPEAT; // in order to prevent breaking tiling behaviour in classes that use drawTriangles
    		shader.alpha.value = alphas.toShaderValue();
    		shader.colorMultiplier.value = colored ? colorMultipliers.toShaderValue() : null;
    		shader.colorOffset.value = hasColorOffsets ? colorOffsets.toShaderValue() : null;

    		setParameterValue(shader.hasAlpha, true);
    		setParameterValue(shader.hasColorMults, colored);
    		setParameterValue(shader.hasColorOffsets, hasColorOffsets);

    		// deprecated
    		setParameterValue(shader.hasTransform, true);
    		setParameterValue(shader.hasColorTransform, colored || hasColorOffsets);

    		camera.canvas.graphics.overrideBlendMode(blend);

    		camera.canvas.graphics.beginShaderFill(shader);
    		#else
    		camera.canvas.graphics.beginBitmapFill(graphics.bitmap, null, true, (camera.antialiasing || antialiasing));
    		#end

    		camera.canvas.graphics.drawTriangles(vertices, indices, uvtData, TriangleCulling.NONE);
    		camera.canvas.graphics.endFill();

    		#if FLX_DEBUG
    		if (FlxG.debugger.drawDebug)
    		{
    			var gfx:Graphics = camera.debugLayer.graphics;
    			gfx.lineStyle(1, FlxColor.BLUE, 0.5);
    			gfx.drawTriangles(vertices, indices, uvtData);
    		}
    		#end

    		super.render(camera);
    	}
    override public function reset():Void
    	{
    		super.reset();
    		vertices.length = 0;
    		indices.length = 0;
    		uvtData.length = 0;

    		verticesPosition = 0;
    		indicesPosition = 0;
    		alphas.clear();
    		colorMultipliers.clear();
    		colorOffsets.clear();
    	}
    inline function setParameterValue(parameter:ShaderParameter<Bool>, value:Bool):Void
    	{
    		if (parameter.value == null)
    			parameter.value = [];
    		parameter.value[0] = value;
    	}
}
