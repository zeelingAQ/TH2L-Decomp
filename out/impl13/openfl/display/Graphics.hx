package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Graphics {

    public function __calculateBezierCubicPoint():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Graphics.__calculateBezierCubicPoint");
    }
    public function __calculateBezierQuadPoint():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Graphics.__calculateBezierQuadPoint");
    }
    @:noCompletion private function __cleanup():Void
    	{
    		#if (js && html5)
    		if (__bounds != null && __canvas != null)
    		{
    			__dirty = true;
    			__transformDirty = true;
    		}
    		#else
    		if (__bounds != null)
    		{
    			__dirty = true;
    			__transformDirty = true;
    		}
    		#end

    		__bitmap = null;

    		#if (js && html5)
    		if (__canvas != null)
    		{
    			__canvas.width = 0;
    			__canvas.height = 0;
    			__canvas = null;
    		}

    		if (__context != null)
    		{
    			__context.clearRect(0, 0, 0, 0);
    			__context = null;
    		}
    		#else
    		__cairo = null;
    		#end
    	}
    @:noCompletion private function __findExtrema(p1:Float, p2:Float, p3:Float, p4:Float):{min:Float, max:Float}
    	{
    		var solutions:Array<Float> = [];
    		if (!(((p2 < p4 && p2 > p1) || (p2 > p4 && p2 < p1)) && ((p3 < p4 && p3 > p1) || (p3 > p4 && p3 < p1))))
    		{
    			// The derivative of a cubic Bézier curve is a quadratic Bézier curve.
    			// f(t) = a * t * t + b * t + c = 0
    			var a = -p1 + 3 * p2 + p4 - 3 * p3;
    			var b = 2 * p1 - 4 * p2 + 2 * p3;
    			var c = p2 - p1;
    			// d is a discriminant
    			var d = b * b - 4 * a * c;
    			if (a == 0)
    			{
    				var t = -c / b;
    				if (t > 0 && t < 1)
    				{
    					solutions.push(__calculateBezierCubicPoint(t, p1, p2, p3, p4));
    				}
    			}
    			else if (d >= 0)
    			{
    				var t1 = (-b + Math.sqrt(d)) / (2 * a);
    				var t2 = (-b - Math.sqrt(d)) / (2 * a);
    				if (t1 > 0 && t1 < 1)
    				{
    					solutions.push(__calculateBezierCubicPoint(t1, p1, p2, p3, p4));
    				}
    				if (t2 > 0 && t2 < 1)
    				{
    					solutions.push(__calculateBezierCubicPoint(t2, p1, p2, p3, p4));
    				}
    			}
    		}
    		var min = p1;
    		var max = p1;
    		solutions.push(p4);
    		for (val in solutions)
    		{
    			if (val < min)
    			{
    				min = val;
    			}
    			if (val > max)
    			{
    				max = val;
    			}
    		}
    		return {min: min, max: max};
    	}
    @:noCompletion private function __getBounds(rect:Rectangle, matrix:Matrix):Void
    	{
    		// What Flash reports: __bounds also holds the padding a stroke needs to render whole
    		var logical = __logicalBounds != null ? __logicalBounds : __bounds;
    		if (logical == null) return;

    		var bounds = Rectangle.__pool.get();
    		logical.__transform(bounds, matrix);
    		rect.__expand(bounds.x, bounds.y, bounds.width, bounds.height);
    		Rectangle.__pool.release(bounds);
    	}
    @:noCompletion private function __hitTest(x:Float, y:Float, shapeFlag:Bool, matrix:Matrix):Bool
    	{
    		if (__bounds == null) return false;

    		var px = matrix.__transformInverseX(x, y);
    		var py = matrix.__transformInverseY(x, y);

    		if (px > __bounds.x && py > __bounds.y && __bounds.contains(px, py))
    		{
    			if (shapeFlag)
    			{
    				var hit = __hitTestFilledRects(px, py);
    				if (hit >= 0) return hit == 1;

    				if (__renderTransform == null)
    				{
    					__renderTransform = new Matrix();
    				}

    				if (__worldTransform == null)
    				{
    					__worldTransform = new Matrix();
    				}

    				#if (js && html5)
    				return CanvasGraphics.hitTest(this, px, py);
    				#elseif (lime_cffi)
    				return CairoGraphics.hitTest(this, px, py);
    				#end
    			}

    			return true;
    		}

    		return false;
    	}
    @:noCompletion private function __inflateBounds(x:Float, y:Float):Void
    	{
    		if (__bounds == null)
    		{
    			__bounds = new Rectangle(x, y, 0, 0);
    			__transformDirty = true;
    			return;
    		}

    		if (x < __bounds.x)
    		{
    			__bounds.width += __bounds.x - x;
    			__bounds.x = x;
    			__transformDirty = true;
    		}

    		if (y < __bounds.y)
    		{
    			__bounds.height += __bounds.y - y;
    			__bounds.y = y;
    			__transformDirty = true;
    		}

    		if (x > __bounds.x + __bounds.width)
    		{
    			__bounds.width = x - __bounds.x;
    		}

    		if (y > __bounds.y + __bounds.height)
    		{
    			__bounds.height = y - __bounds.y;
    		}
    	}
    public function readGraphicsData(recurse:Bool = true):Vector<IGraphicsData>
    	{
    		var graphicsData = new Vector<IGraphicsData>();
    		__owner.__readGraphicsData(graphicsData, recurse);
    		return graphicsData;
    	}
    @:noCompletion private function __update(displayMatrix:Matrix, pixelRatio:Float):Void
    	{
    		if (__bounds == null || __bounds.width <= 0 || __bounds.height <= 0)
    		{
    			if (__width >= 1 || __height >= 1) __dirty = true;
    			__width = 0;
    			__height = 0;
    			return;
    		}

    		var parentTransform = __owner.__renderTransform;
    		if (parentTransform == null) return;

    		var scaleX = pixelRatio, scaleY = pixelRatio;

    		#if (openfl_force_hw_graphics || force_hw_graphics)
    		var calculateScale = true;
    		#else
    		var calculateScale = __owner.__worldScale9Grid == null;
    		#end
    		if (calculateScale)
    		{
    			if (parentTransform.b == 0)
    			{
    				scaleX = Math.abs(parentTransform.a);
    			}
    			else
    			{
    				scaleX = Math.sqrt(parentTransform.a * parentTransform.a + parentTransform.b * parentTransform.b);
    			}

    			if (parentTransform.c == 0)
    			{
    				scaleY = Math.abs(parentTransform.d);
    			}
    			else
    			{
    				scaleY = Math.sqrt(parentTransform.c * parentTransform.c + parentTransform.d * parentTransform.d);
    			}

    			if (displayMatrix != null)
    			{
    				if (displayMatrix.b == 0)
    				{
    					scaleX *= displayMatrix.a;
    				}
    				else
    				{
    					scaleX *= Math.sqrt(displayMatrix.a * displayMatrix.a + displayMatrix.b * displayMatrix.b);
    				}

    				if (displayMatrix.c == 0)
    				{
    					scaleY *= displayMatrix.d;
    				}
    				else
    				{
    					scaleY *= Math.sqrt(displayMatrix.c * displayMatrix.c + displayMatrix.d * displayMatrix.d);
    				}
    			}
    		}
    		#if (!openfl_legacy_scale9grid && !openfl_force_hw_graphics && !force_hw_graphics)
    		else // has scale9Grid
    		{
    			// same as __bitmapScaleX and __bitmapScaleY, but they may not have
    			// been updated by CairoGraphics and CanvasGraphics yet.
    			scaleX = Math.abs(__owner.scaleX) * pixelRatio;
    			scaleY = Math.abs(__owner.scaleY) * pixelRatio;
    		}
    		#end

    		#if openfl_disable_graphics_upscaling
    		if (__owner.__worldScale9Grid == null)
    		{
    			if (scaleX > 1) scaleX = 1;
    			if (scaleY > 1) scaleY = 1;
    		}
    		#end

    		var width = Math.abs(__bounds.width * scaleX);
    		var height = Math.abs(__bounds.height * scaleY);

    		if (width < 1 || height < 1)
    		{
    			if (__width >= 1 || __height >= 1) __dirty = true;
    			__width = 0;
    			__height = 0;
    			return;
    		}

    		if (maxTextureWidth != null && width > maxTextureWidth)
    		{
    			width = maxTextureWidth;
    			scaleX = maxTextureWidth / __bounds.width;
    		}

    		if (maxTextureWidth != null && height > maxTextureHeight)
    		{
    			height = maxTextureHeight;
    			scaleY = maxTextureHeight / __bounds.height;
    		}

    		var inverseA:Float;
    		var inverseD:Float;

    		if (__renderTransform == null)
    		{
    			__renderTransform = new Matrix();
    		}

    		if (__worldTransform == null)
    		{
    			__worldTransform = new Matrix();
    		}

    		if (__owner.__worldScale9Grid != null)
    		{
    			__renderTransform.a = pixelRatio;
    			__renderTransform.d = pixelRatio;
    			inverseA = 1 / pixelRatio;
    			inverseD = 1 / pixelRatio;
    		}
    		else
    		{
    			__renderTransform.a = width / __bounds.width;
    			__renderTransform.d = height / __bounds.height;
    			inverseA = (1 / __renderTransform.a);
    			inverseD = (1 / __renderTransform.d);
    		}

    		// Inlined & simplified `__worldTransform.concat (parentTransform)` below:
    		__worldTransform.a = inverseA * parentTransform.a;
    		__worldTransform.b = inverseA * parentTransform.b;
    		__worldTransform.c = inverseD * parentTransform.c;
    		__worldTransform.d = inverseD * parentTransform.d;

    		var x = __bounds.x;
    		var y = __bounds.y;
    		var tx = x * parentTransform.a + y * parentTransform.c + parentTransform.tx;
    		var ty = x * parentTransform.b + y * parentTransform.d + parentTransform.ty;

    		#if openfl_disable_graphics_pixel_snapping
    		__worldTransform.tx = tx;
    		__worldTransform.ty = ty;
    		#else
    		// round the world position for crisp graphics rendering
    		if (pixelRatio > 1.0)
    		{
    			// on HiDPI screens, we can round to the nearest device pixel
    			// instead of the nearest stage pixel because device pixels have
    			// more precision.
    			// rendering will still be crisp, and animations will be smoother.
    			var nativePixelSize = 1 / pixelRatio;
    			__worldTransform.tx = Math.fround(tx / nativePixelSize) * nativePixelSize;
    			__worldTransform.ty = Math.fround(ty / nativePixelSize) * nativePixelSize;
    		}
    		else
    		{
    			__worldTransform.tx = Math.fround(tx);
    			__worldTransform.ty = Math.fround(ty);
    		}

    		// Offset the rendering with the subpixel offset removed by Math.round above
    		__renderTransform.tx = __worldTransform.__transformInverseX(tx, ty);
    		__renderTransform.ty = __worldTransform.__transformInverseY(tx, ty);
    		#end

    		// Calculate the size to contain the graphics and an extra subpixel
    		// We used to add tx and ty from __renderTransform instead of 1.0
    		// but it improves performance if we keep the size consistent when the
    		// extra pixel isn't needed
    		var newWidth = Math.ceil(width + 1.0);
    		var newHeight = Math.ceil(height + 1.0);

    		// Mark dirty if render size changed
    		if (newWidth != __width || newHeight != __height)
    		{
    			#if !openfl_disable_graphics_upscaling
    			__dirty = true;
    			#end
    		}

    		__width = newWidth;
    		__height = newHeight;
    	}
    public function beginBitmapFill(bitmap:BitmapData, matrix:Matrix = null, repeat:Bool = true, smooth:Bool = false):Void
    	{
    		__commands.beginBitmapFill(bitmap, matrix != null ? matrix.clone() : null, repeat, smooth);

    		__visible = true;
    	}
    public function beginFill(color:Int = 0, alpha:Float = 1):Void
    	{
    		__commands.beginFill(color & 0xFFFFFF, alpha);

    		if (alpha > 0) __visible = true;
    	}
    public function beginGradientFill(type:GradientType, colors:Array<Int>, alphas:Array<Float>, ratios:Array<Int>, matrix:Matrix = null,
    			spreadMethod:SpreadMethod = SpreadMethod.PAD, interpolationMethod:InterpolationMethod = InterpolationMethod.RGB, focalPointRatio:Float = 0):Void
    	{
    		if (colors == null || colors.length == 0) return;

    		if (alphas == null)
    		{
    			alphas = [];

    			for (i in 0...colors.length)
    			{
    				alphas.push(1);
    			}
    		}

    		if (ratios == null)
    		{
    			ratios = [];

    			for (i in 0...colors.length)
    			{
    				ratios.push(Math.ceil((i / (colors.length - 1)) * 255));
    			}
    		}

    		if (alphas.length < colors.length || ratios.length < colors.length) return;

    		__commands.beginGradientFill(type, colors, alphas, ratios, matrix, spreadMethod, interpolationMethod, focalPointRatio);

    		for (alpha in alphas)
    		{
    			if (alpha > 0)
    			{
    				__visible = true;
    				break;
    			}
    		}
    	}
    public function beginShaderFill(shader:Shader, matrix:Matrix = null):Void
    	{
    		if (shader != null)
    		{
    			#if lime
    			var shaderBuffer = __shaderBufferPool.get();
    			__usedShaderBuffers.add(shaderBuffer);
    			shaderBuffer.update(cast shader);

    			__commands.beginShaderFill(shaderBuffer);
    			#end
    		}
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Graphics.boot");
    }
    public function clear():Void
    	{
    		#if lime
    		for (shaderBuffer in __usedShaderBuffers)
    		{
    			__shaderBufferPool.release(shaderBuffer);
    		}
    		#end

    		__usedShaderBuffers.clear();
    		__commands.clear();
    		__strokePadding = 0;
    		__logicalStrokePadding = 0;
    		__logicalBounds = null;

    		if (__bounds != null)
    		{
    			__dirty = true;
    			__transformDirty = true;
    			__bounds = null;
    		}

    		__visible = false;
    		__positionX = 0;
    		__positionY = 0;

    		#if (js && html5)
    		moveTo(0, 0);
    		#end
    	}
    public function copyFrom(sourceGraphics:Graphics):Void
    	{
    		__bounds = sourceGraphics.__bounds != null ? sourceGraphics.__bounds.clone() : null;
    		__logicalBounds = sourceGraphics.__logicalBounds != null ? sourceGraphics.__logicalBounds.clone() : null;
    		__commands = sourceGraphics.__commands.copy();
    		__dirty = true;
    		__strokePadding = sourceGraphics.__strokePadding;
    		__logicalStrokePadding = sourceGraphics.__logicalStrokePadding;
    		__positionX = sourceGraphics.__positionX;
    		__positionY = sourceGraphics.__positionY;
    		__transformDirty = true;
    		__visible = sourceGraphics.__visible;
    	}
    public function cubicCurveTo(controlX1:Float, controlY1:Float, controlX2:Float, controlY2:Float, anchorX:Float, anchorY:Float):Void
    	{
    		var xs = __findExtrema(__positionX, controlX1, controlX2, anchorX);
    		var ys = __findExtrema(__positionY, controlY1, controlY2, anchorY);

    		__inflateBounds(xs.min - __strokePadding, ys.min - __strokePadding);
    		__inflateBounds(xs.max + __strokePadding, ys.max + __strokePadding);
    		__inflateLogicalBounds(xs.min, ys.min, xs.max, ys.max);

    		__positionX = anchorX;
    		__positionY = anchorY;

    		__commands.cubicCurveTo(controlX1, controlY1, controlX2, controlY2, anchorX, anchorY);

    		__dirty = true;
    	}
    public function curveTo(controlX:Float, controlY:Float, anchorX:Float, anchorY:Float):Void
    	{
    		__inflateBounds(__positionX - __strokePadding, __positionY - __strokePadding);
    		__inflateBounds(__positionX + __strokePadding, __positionY + __strokePadding);
    		__inflateLogicalBounds(__positionX, __positionY, __positionX, __positionY);

    		var ix:Float;
    		var iy:Float;

    		if ((controlX < anchorX && controlX > __positionX) || (controlX > anchorX && controlX < __positionX))
    		{
    			ix = anchorX;
    		}
    		else
    		{
    			var tx = ((__positionX - controlX) / (__positionX - 2 * controlX + anchorX));
    			ix = __calculateBezierQuadPoint(tx, __positionX, controlX, anchorX);
    		}

    		if ((controlY < anchorY && controlY > __positionY) || (controlY > anchorY && controlY < __positionY))
    		{
    			iy = anchorY;
    		}
    		else
    		{
    			var ty = ((__positionY - controlY) / (__positionY - (2 * controlY) + anchorY));
    			iy = __calculateBezierQuadPoint(ty, __positionY, controlY, anchorY);
    		}

    		__inflateBounds(ix - __strokePadding, iy - __strokePadding);
    		__inflateBounds(ix + __strokePadding, iy + __strokePadding);
    		__inflateLogicalBounds(ix, iy, ix, iy);

    		__positionX = anchorX;
    		__positionY = anchorY;

    		__inflateBounds(__positionX - __strokePadding, __positionY - __strokePadding);
    		__inflateBounds(__positionX + __strokePadding, __positionY + __strokePadding);
    		__inflateLogicalBounds(__positionX, __positionY, __positionX, __positionY);

    		__commands.curveTo(controlX, controlY, anchorX, anchorY);

    		__dirty = true;
    	}
    public function drawCircle(x:Float, y:Float, radius:Float):Void
    	{
    		if (radius <= 0) return;

    		__inflateBounds(x - radius - __strokePadding, y - radius - __strokePadding);
    		__inflateBounds(x + radius + __strokePadding, y + radius + __strokePadding);
    		__inflateLogicalBounds(x - radius, y - radius, x + radius, y + radius);

    		__commands.drawCircle(x, y, radius);

    		__dirty = true;
    	}
    public function drawEllipse(x:Float, y:Float, width:Float, height:Float):Void
    	{
    		if (width <= 0 || height <= 0) return;

    		__inflateBounds(x - __strokePadding, y - __strokePadding);
    		__inflateBounds(x + width + __strokePadding, y + height + __strokePadding);
    		__inflateLogicalBounds(x, y, x + width, y + height);

    		__commands.drawEllipse(x, y, width, height);

    		__dirty = true;
    	}
    public function drawGraphicsData(graphicsData:Vector<IGraphicsData>):Void
    	{
    		var fill:GraphicsSolidFill;
    		var bitmapFill:GraphicsBitmapFill;
    		var gradientFill:GraphicsGradientFill;
    		var shaderFill:GraphicsShaderFill;
    		var stroke:GraphicsStroke;
    		var path:GraphicsPath;
    		var trianglePath:GraphicsTrianglePath;
    		var quadPath:GraphicsQuadPath;

    		for (graphics in graphicsData)
    		{
    			switch (graphics.__graphicsDataType)
    			{
    				case SOLID:
    					fill = cast graphics;
    					beginFill(fill.color, fill.alpha);

    				case BITMAP:
    					bitmapFill = cast graphics;
    					beginBitmapFill(bitmapFill.bitmapData, bitmapFill.matrix, bitmapFill.repeat, bitmapFill.smooth);

    				case GRADIENT:
    					gradientFill = cast graphics;
    					beginGradientFill(gradientFill.type, gradientFill.colors, gradientFill.alphas, gradientFill.ratios, gradientFill.matrix,
    						gradientFill.spreadMethod, gradientFill.interpolationMethod, gradientFill.focalPointRatio);

    				case SHADER:
    					shaderFill = cast graphics;
    					beginShaderFill(shaderFill.shader, shaderFill.matrix);

    				case STROKE:
    					stroke = cast graphics;

    					if (stroke.fill != null)
    					{
    						var thickness:Null<Float> = stroke.thickness;

    						if (Math.isNaN(thickness))
    						{
    							thickness = null;
    						}

    						switch (stroke.fill.__graphicsFillType)
    						{
    							case SOLID_FILL:
    								fill = cast stroke.fill;
    								lineStyle(thickness, fill.color, fill.alpha, stroke.pixelHinting, stroke.scaleMode, stroke.caps, stroke.joints,
    									stroke.miterLimit);

    							case BITMAP_FILL:
    								bitmapFill = cast stroke.fill;
    								lineStyle(thickness, 0, 1, stroke.pixelHinting, stroke.scaleMode, stroke.caps, stroke.joints, stroke.miterLimit);
    								lineBitmapStyle(bitmapFill.bitmapData, bitmapFill.matrix, bitmapFill.repeat, bitmapFill.smooth);

    							case GRADIENT_FILL:
    								gradientFill = cast stroke.fill;
    								lineStyle(thickness, 0, 1, stroke.pixelHinting, stroke.scaleMode, stroke.caps, stroke.joints, stroke.miterLimit);
    								lineGradientStyle(gradientFill.type, gradientFill.colors, gradientFill.alphas, gradientFill.ratios, gradientFill.matrix,
    									gradientFill.spreadMethod, gradientFill.interpolationMethod, gradientFill.focalPointRatio);

    							default:
    						}
    					}
    					else
    					{
    						lineStyle();
    					}

    				case PATH:
    					path = cast graphics;
    					drawPath(path.commands, path.data, path.winding);

    				case TRIANGLE_PATH:
    					trianglePath = cast graphics;
    					drawTriangles(trianglePath.vertices, trianglePath.indices, trianglePath.uvtData, trianglePath.culling);

    				case END:
    					endFill();

    				case QUAD_PATH:
    					quadPath = cast graphics;
    					drawQuads(quadPath.rects, quadPath.indices, quadPath.transforms);
    			}
    		}
    	}
    public function drawPath(commands:Vector<Int>, data:Vector<Float>, winding:GraphicsPathWinding = GraphicsPathWinding.EVEN_ODD):Void
    	{
    		var dataIndex = 0;

    		if (winding == GraphicsPathWinding.NON_ZERO) __commands.windingNonZero();

    		for (command in commands)
    		{
    			switch (command)
    			{
    				case GraphicsPathCommand.MOVE_TO:
    					moveTo(data[dataIndex], data[dataIndex + 1]);
    					dataIndex += 2;

    				case GraphicsPathCommand.LINE_TO:
    					lineTo(data[dataIndex], data[dataIndex + 1]);
    					dataIndex += 2;

    				case GraphicsPathCommand.WIDE_MOVE_TO:
    					moveTo(data[dataIndex + 2], data[dataIndex + 3]);
    					break;
    					dataIndex += 4;

    				case GraphicsPathCommand.WIDE_LINE_TO:
    					lineTo(data[dataIndex + 2], data[dataIndex + 3]);
    					break;
    					dataIndex += 4;

    				case GraphicsPathCommand.CURVE_TO:
    					curveTo(data[dataIndex], data[dataIndex + 1], data[dataIndex + 2], data[dataIndex + 3]);
    					dataIndex += 4;

    				case GraphicsPathCommand.CUBIC_CURVE_TO:
    					cubicCurveTo(data[dataIndex], data[dataIndex + 1], data[dataIndex + 2], data[dataIndex + 3], data[dataIndex + 4], data[dataIndex + 5]);
    					dataIndex += 6;

    				default:
    			}
    		}

    		// TODO: Reset to EVEN_ODD after current path is filled?
    		// if (winding == GraphicsPathWinding.NON_ZERO) __commands.windingEvenOdd ();
    	}
    public function drawQuads(rects:Vector<Float>, indices:Vector<Int> = null, transforms:Vector<Float> = null):Void
    	{
    		if (rects == null) return;

    		var hasIndices = (indices != null);
    		var transformABCD = false, transformXY = false;

    		var length = hasIndices ? indices.length : Math.floor(rects.length / 4);
    		if (length == 0) return;

    		if (transforms != null)
    		{
    			if (transforms.length >= length * 6)
    			{
    				transformABCD = true;
    				transformXY = true;
    			}
    			else if (transforms.length >= length * 4)
    			{
    				transformABCD = true;
    			}
    			else if (transforms.length >= length * 2)
    			{
    				transformXY = true;
    			}
    		}

    		var tileRect = Rectangle.__pool.get();
    		var tileTransform = Matrix.__pool.get();

    		var minX = Math.POSITIVE_INFINITY;
    		var minY = Math.POSITIVE_INFINITY;
    		var maxX = Math.NEGATIVE_INFINITY;
    		var maxY = Math.NEGATIVE_INFINITY;

    		var ri:Int;
    		var ti:Int;

    		for (i in 0...length)
    		{
    			ri = (hasIndices ? (indices[i] * 4) : i * 4);
    			if (ri < 0) continue;
    			tileRect.setTo(0, 0, rects[ri + 2], rects[ri + 3]);

    			if (tileRect.width <= 0 || tileRect.height <= 0)
    			{
    				continue;
    			}

    			if (transformABCD && transformXY)
    			{
    				ti = i * 6;
    				tileTransform.setTo(transforms[ti], transforms[ti + 1], transforms[ti + 2], transforms[ti + 3], transforms[ti + 4], transforms[ti + 5]);
    			}
    			else if (transformABCD)
    			{
    				ti = i * 4;
    				tileTransform.setTo(transforms[ti], transforms[ti + 1], transforms[ti + 2], transforms[ti + 3], tileRect.x, tileRect.y);
    			}
    			else if (transformXY)
    			{
    				ti = i * 2;
    				tileTransform.tx = transforms[ti];
    				tileTransform.ty = transforms[ti + 1];
    			}
    			else
    			{
    				tileTransform.tx = rects[ri];
    				tileTransform.ty = rects[ri + 1];
    			}

    			tileRect.__transform(tileRect, tileTransform);

    			if (minX > tileRect.x) minX = tileRect.x;
    			if (minY > tileRect.y) minY = tileRect.y;
    			if (maxX < tileRect.right) maxX = tileRect.right;
    			if (maxY < tileRect.bottom) maxY = tileRect.bottom;
    		}

    		__inflateBounds(minX, minY);
    		__inflateBounds(maxX, maxY);
    		__inflateLogicalBounds(minX, minY, maxX, maxY, false);

    		__commands.drawQuads(rects, indices, transforms);

    		__dirty = true;
    		__visible = true;

    		Rectangle.__pool.release(tileRect);
    		Matrix.__pool.release(tileTransform);
    	}
    public function drawRect(x:Float, y:Float, width:Float, height:Float):Void
    	{
    		if (width == 0 && height == 0) return;

    		var xSign = width < 0 ? -1 : 1;
    		var ySign = height < 0 ? -1 : 1;

    		__inflateBounds(x - __strokePadding * xSign, y - __strokePadding * ySign);
    		__inflateBounds(x + width + __strokePadding * xSign, y + height + __strokePadding * ySign);
    		__inflateLogicalBounds(x, y, x + width, y + height);

    		__commands.drawRect(x, y, width, height);

    		__dirty = true;
    	}
    public function drawRoundRect(x:Float, y:Float, width:Float, height:Float, ellipseWidth:Float, ellipseHeight:Null<Float> = null):Void
    	{
    		if (width == 0 && height == 0) return;

    		var xSign = width < 0 ? -1 : 1;
    		var ySign = height < 0 ? -1 : 1;

    		__inflateBounds(x - __strokePadding * xSign, y - __strokePadding * ySign);
    		__inflateBounds(x + width + __strokePadding * xSign, y + height + __strokePadding * ySign);
    		__inflateLogicalBounds(x, y, x + width, y + height);

    		__commands.drawRoundRect(x, y, width, height, ellipseWidth, ellipseHeight);

    		__dirty = true;
    	}
    public function drawRoundRectComplex(x:Float, y:Float, width:Float, height:Float, topLeftRadius:Float, topRightRadius:Float, bottomLeftRadius:Float,
    			bottomRightRadius:Float):Void
    	{
    		if (width <= 0 || height <= 0) return;

    		__inflateBounds(x - __strokePadding, y - __strokePadding);
    		__inflateBounds(x + width + __strokePadding, y + height + __strokePadding);
    		__inflateLogicalBounds(x, y, x + width, y + height);

    		var xw = x + width;
    		var yh = y + height;
    		var minSize = width < height ? width * 2 : height * 2;
    		topLeftRadius = topLeftRadius < minSize ? topLeftRadius : minSize;
    		topRightRadius = topRightRadius < minSize ? topRightRadius : minSize;
    		bottomLeftRadius = bottomLeftRadius < minSize ? bottomLeftRadius : minSize;
    		bottomRightRadius = bottomRightRadius < minSize ? bottomRightRadius : minSize;

    		var anchor = (1 - Math.sin(45 * (Math.PI / 180)));
    		var control = (1 - Math.tan(22.5 * (Math.PI / 180)));

    		var a = bottomRightRadius * anchor;
    		var s = bottomRightRadius * control;
    		moveTo(xw, yh - bottomRightRadius);
    		curveTo(xw, yh - s, xw - a, yh - a);
    		curveTo(xw - s, yh, xw - bottomRightRadius, yh);

    		a = bottomLeftRadius * anchor;
    		s = bottomLeftRadius * control;
    		lineTo(x + bottomLeftRadius, yh);
    		curveTo(x + s, yh, x + a, yh - a);
    		curveTo(x, yh - s, x, yh - bottomLeftRadius);

    		a = topLeftRadius * anchor;
    		s = topLeftRadius * control;
    		lineTo(x, y + topLeftRadius);
    		curveTo(x, y + s, x + a, y + a);
    		curveTo(x + s, y, x + topLeftRadius, y);

    		a = topRightRadius * anchor;
    		s = topRightRadius * control;
    		lineTo(xw - topRightRadius, y);
    		curveTo(xw - s, y, xw - a, y + a);
    		curveTo(xw, y + s, xw, y + topRightRadius);
    		lineTo(xw, yh - bottomRightRadius);

    		__dirty = true;
    	}
    public function drawTriangles(vertices:Vector<Float>, indices:Vector<Int> = null, uvtData:Vector<Float> = null,
    			culling:TriangleCulling = TriangleCulling.NONE):Void
    	{
    		if (vertices == null || vertices.length == 0) return;

    		var vertLength = Std.int(vertices.length / 2);

    		if (indices == null)
    		{
    			// TODO: Allow null indices

    			if (vertLength % 3 != 0)
    			{
    				throw new ArgumentError("Not enough vertices to close a triangle.");
    			}

    			indices = new Vector<Int>();

    			for (i in 0...vertLength)
    			{
    				indices.push(i);
    			}
    		}

    		if (culling == null)
    		{
    			culling = NONE;
    		}

    		var x:Float;
    		var y:Float;
    		var minX = Math.POSITIVE_INFINITY;
    		var minY = Math.POSITIVE_INFINITY;
    		var maxX = Math.NEGATIVE_INFINITY;
    		var maxY = Math.NEGATIVE_INFINITY;

    		for (i in 0...vertLength)
    		{
    			x = vertices[i * 2];
    			y = vertices[i * 2 + 1];

    			if (minX > x) minX = x;
    			if (minY > y) minY = y;
    			if (maxX < x) maxX = x;
    			if (maxY < y) maxY = y;
    		}

    		__inflateBounds(minX, minY);
    		__inflateBounds(maxX, maxY);
    		__inflateLogicalBounds(minX, minY, maxX, maxY, false);

    		__commands.drawTriangles(vertices != null ? vertices.copy() : null, indices != null ? indices.copy() : null, uvtData != null ? uvtData.copy() : null,
    			culling);

    		__dirty = true;
    		__visible = true;
    	}
    public function endFill():Void
    	{
    		__commands.endFill();
    	}
    public function lineBitmapStyle(bitmap:BitmapData, matrix:Matrix = null, repeat:Bool = true, smooth:Bool = false):Void
    	{
    		__commands.lineBitmapStyle(bitmap, matrix != null ? matrix.clone() : null, repeat, smooth);
    	}
    public function lineGradientStyle(type:GradientType, colors:Array<Int>, alphas:Array<Float>, ratios:Array<Int>, matrix:Matrix = null,
    			spreadMethod:SpreadMethod = SpreadMethod.PAD, interpolationMethod:InterpolationMethod = InterpolationMethod.RGB, focalPointRatio:Float = 0):Void
    	{
    		if (alphas == null)
    		{
    			alphas = [];

    			for (i in 0...colors.length)
    			{
    				alphas.push(1);
    			}
    		}

    		if (ratios == null)
    		{
    			ratios = [];

    			for (i in 0...colors.length)
    			{
    				ratios.push(Math.ceil((i / (colors.length - 1)) * 255));
    			}
    		}
    		__commands.lineGradientStyle(type, colors, alphas, ratios, matrix, spreadMethod, interpolationMethod, focalPointRatio);
    	}
    public function lineStyle(thickness:Null<Float> = null, color:Int = 0, alpha:Float = 1, pixelHinting:Bool = false,
    			scaleMode:LineScaleMode = LineScaleMode.NORMAL, caps:CapsStyle = null, joints:JointStyle = null, miterLimit:Float = 3):Void
    	{
    		if (caps == null)
    		{
    			caps = CapsStyle.ROUND;
    		}

    		if (joints == null)
    		{
    			joints = JointStyle.ROUND;
    		}

    		if (thickness != null)
    		{
    			if (joints == JointStyle.MITER)
    			{
    				if (thickness > __strokePadding) __strokePadding = Math.ceil(thickness);
    			}
    			else
    			{
    				if (thickness / 2 > __strokePadding) __strokePadding = Math.ceil(thickness / 2);
    			}

    			// Flash's bounds take half the thickness rounded to a whole pixel, half to even, whatever the joints
    			var rounded = Math.fround(thickness);
    			if (rounded - thickness == 0.5 && rounded % 2 != 0) rounded--;
    			if (rounded / 2 > __logicalStrokePadding) __logicalStrokePadding = rounded / 2;
    		}

    		__commands.lineStyle(thickness, color, alpha, pixelHinting, scaleMode, caps, joints, miterLimit);

    		if (thickness != null) __visible = true;
    	}
    public function lineTo(x:Float, y:Float):Void
    	{
    		if (!Math.isFinite(x) || !Math.isFinite(y))
    		{
    			return;
    		}

    		// TODO: Should we consider the origin instead, instead of inflating in all directions?

    		__inflateBounds(__positionX - __strokePadding, __positionY - __strokePadding);
    		__inflateBounds(__positionX + __strokePadding, __positionY + __strokePadding);
    		__inflateLogicalBounds(__positionX, __positionY, __positionX, __positionY);

    		__positionX = x;
    		__positionY = y;

    		__inflateBounds(__positionX - __strokePadding, __positionY - __strokePadding);
    		__inflateBounds(__positionX + __strokePadding * 2, __positionY + __strokePadding);
    		__inflateLogicalBounds(__positionX, __positionY, __positionX, __positionY);

    		__commands.lineTo(x, y);

    		__dirty = true;
    	}
    public function moveTo(x:Float, y:Float):Void
    	{
    		__positionX = x;
    		__positionY = y;

    		__commands.moveTo(x, y);
    	}
    public function new() {
        throw new haxe.Exception("TODO openfl.display.Graphics.new");
    }
    @:dox(hide) @:noCompletion public function overrideBlendMode(blendMode:BlendMode):Void
    	{
    		if (blendMode == null) blendMode = NORMAL;
    		__commands.overrideBlendMode(blendMode);
    	}
    public function readGraphicsData(recurse:Bool = true):Vector<IGraphicsData>
    	{
    		var graphicsData = new Vector<IGraphicsData>();
    		__owner.__readGraphicsData(graphicsData, recurse);
    		return graphicsData;
    	}
    @:noCompletion private function set___dirty(value:Bool):Bool
    	{
    		if (value && __owner != null)
    		{
    			@:privateAccess __owner.__setRenderDirty();
    		}

    		if (value)
    		{
    			__softwareDirty = true;
    			__hardwareDirty = true;
    			__hitTestRectsLength = -1;
    		}

    		return __dirty = value;
    	}
}
