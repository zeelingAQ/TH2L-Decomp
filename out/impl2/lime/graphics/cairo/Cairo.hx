package lime.graphics.cairo;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Cairo {
    // ---- 字段（成员表实证，90 个）----
    public var fill:Dynamic;
    public var miterLimit:Dynamic;
    public var get_antialias:Dynamic;
    public var set_antialias:Dynamic;
    public var target:Dynamic;
    public var arc:Dynamic;
    public var arcNegative:Dynamic;
    public var clip:Dynamic;
    public var clipExtents:Dynamic;
    public var clipPreserve:Dynamic;
    public var closePath:Dynamic;
    public var copyPage:Dynamic;
    public var curveTo:Dynamic;
    public var fill:Dynamic;
    public var fillExtents:Dynamic;
    public var fillPreserve:Dynamic;
    public var getOperator:Dynamic;
    public var identityMatrix:Dynamic;
    public var inClip:Dynamic;
    public var inFill:Dynamic;
    public var inStroke:Dynamic;
    public var lineTo:Dynamic;
    public var mask:Dynamic;
    public var maskSurface:Dynamic;
    public var moveTo:Dynamic;
    public var newPath:Dynamic;
    public var paint:Dynamic;
    public var paintWithAlpha:Dynamic;
    public var popGroup:Dynamic;
    public var popGroupToSource:Dynamic;
    public var pushGroup:Dynamic;
    public var pushGroupWithContent:Dynamic;
    public var recreate:Dynamic;
    public var rectangle:Dynamic;
    public var relCurveTo:Dynamic;
    public var relLineTo:Dynamic;
    public var relMoveTo:Dynamic;
    public var resetClip:Dynamic;
    public var restore:Dynamic;
    public var rotate:Dynamic;
    public var save:Dynamic;
    public var scale:Dynamic;
    public var setFontSize:Dynamic;
    public var setOperator:Dynamic;
    public var setSourceRGB:Dynamic;
    public var setSourceRGBA:Dynamic;
    public var setSourceSurface:Dynamic;
    public var showGlyphs:Dynamic;
    public var showPage:Dynamic;
    public var showText:Dynamic;
    public var status:Dynamic;
    public var stroke:Dynamic;
    public var strokeExtents:Dynamic;
    public var strokePreserve:Dynamic;
    public var textPath:Dynamic;
    public var transform:Dynamic;
    public var translate:Dynamic;
    public var get_antialias:Dynamic;
    public var set_antialias:Dynamic;
    public var get_currentPoint:Dynamic;
    public var get_dash:Dynamic;
    public var set_dash:Dynamic;
    public var get_dashCount:Dynamic;
    public var get_fillRule:Dynamic;
    public var set_fillRule:Dynamic;
    public var get_fontFace:Dynamic;
    public var set_fontFace:Dynamic;
    public var get_fontOptions:Dynamic;
    public var set_fontOptions:Dynamic;
    public var get_groupTarget:Dynamic;
    public var get_hasCurrentPoint:Dynamic;
    public var get_lineCap:Dynamic;
    public var set_lineCap:Dynamic;
    public var get_lineJoin:Dynamic;
    public var set_lineJoin:Dynamic;
    public var get_lineWidth:Dynamic;
    public var set_lineWidth:Dynamic;
    public var get_matrix:Dynamic;
    public var set_matrix:Dynamic;
    public var get_miterLimit:Dynamic;
    public var set_miterLimit:Dynamic;
    public var get_source:Dynamic;
    public var set_source:Dynamic;
    public var get_target:Dynamic;
    public var get_tolerance:Dynamic;
    public var set_tolerance:Dynamic;
    public var version:Dynamic;
    public var versionString:Dynamic;
    public var get_version:Dynamic;
    public var get_versionString:Dynamic;

    public function arc(xc:Float, yc:Float, radius:Float, angle1:Float, angle2:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_arc(handle, xc, yc, radius, angle1, angle2);
    		#end
    	}
    public function arcNegative(xc:Float, yc:Float, radius:Float, angle1:Float, angle2:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_arc_negative(handle, xc, yc, radius, angle1, angle2);
    		#end
    	}
    public function clip():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_clip(handle);
    		#end
    	}
    public function clipExtents(x1:Float, y1:Float, x2:Float, y2:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_clip_extents(handle, x1, y1, x2, y2);
    		#end
    	}
    public function clipPreserve():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_clip_preserve(handle);
    		#end
    	}
    public function closePath():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_close_path(handle);
    		#end
    	}
    public function copyPage():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_copy_page(handle);
    		#end
    	}
    public function curveTo(x1:Float, y1:Float, x2:Float, y2:Float, x3:Float, y3:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_curve_to(handle, x1, y1, x2, y2, x3, y3);
    		#end
    	}
    public function fill():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_fill(handle);
    		#end
    	}
    public function fillExtents(x1:Float, y1:Float, x2:Float, y2:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_fill_extents(handle, x1, y1, x2, y2);
    		#end
    	}
    public function fillPreserve():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_fill_preserve(handle);
    		#end
    	}
    public function getOperator():CairoOperator
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		return NativeCFFI.lime_cairo_get_operator(handle);
    		#end

    		return cast 0;
    	}
    public function get_antialias():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_antialias");
    }
    public function get_currentPoint():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_currentPoint");
    }
    public function get_dash():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_dash");
    }
    public function get_dashCount():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_dashCount");
    }
    public function get_fillRule():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_fillRule");
    }
    public function get_fontFace():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_fontFace");
    }
    public function get_fontOptions():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_fontOptions");
    }
    public function get_groupTarget():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_groupTarget");
    }
    public function get_hasCurrentPoint():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_hasCurrentPoint");
    }
    public function get_lineCap():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_lineCap");
    }
    public function get_lineJoin():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_lineJoin");
    }
    public function get_lineWidth():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_lineWidth");
    }
    public function get_matrix():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_matrix");
    }
    public function get_miterLimit():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_miterLimit");
    }
    public function get_source():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_source");
    }
    public function get_target():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_target");
    }
    public function get_tolerance():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.get_tolerance");
    }
    private static function get_version():Int
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		return NativeCFFI.lime_cairo_version();
    		#else
    		return 0;
    		#end
    	}
    private static function get_versionString():String
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		#if hl
    		return @:privateAccess String.fromUTF8(NativeCFFI.lime_cairo_version_string());
    		#else
    		return NativeCFFI.lime_cairo_version_string();
    		#end
    		#else
    		return "";
    		#end
    	}
    public function identityMatrix():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_identity_matrix(handle);
    		#end
    	}
    public function inClip(x:Float, y:Float):Bool
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		return NativeCFFI.lime_cairo_in_clip(handle, x, y);
    		#else
    		return false;
    		#end
    	}
    public function inFill(x:Float, y:Float):Bool
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		return NativeCFFI.lime_cairo_in_fill(handle, x, y);
    		#else
    		return false;
    		#end
    	}
    public function inStroke(x:Float, y:Float):Bool
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		return NativeCFFI.lime_cairo_in_stroke(handle, x, y);
    		#else
    		return false;
    		#end
    	}
    public function lineTo(x:Float, y:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_line_to(handle, x, y);
    		#end
    	}
    public function mask(pattern:CairoPattern):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_mask(handle, pattern);
    		#end
    	}
    public function maskSurface(surface:CairoSurface, x:Float, y:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_mask_surface(handle, surface, x, y);
    		#end
    	}
    public function moveTo(x:Float, y:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_move_to(handle, x, y);
    		#end
    	}
    public function new(surface:CairoSurface = null):Void
    	{
    		if (surface != null)
    		{
    			#if (lime_cffi && lime_cairo && !macro)
    			handle = NativeCFFI.lime_cairo_create(surface);
    			#end
    		}
    	}
    public function newPath():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_new_path(handle);
    		#end
    	}
    public function paint():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_paint(handle);
    		#end
    	}
    public function paintWithAlpha(alpha:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_paint_with_alpha(handle, alpha);
    		#end
    	}
    public function popGroup():CairoPattern
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		return NativeCFFI.lime_cairo_pop_group(handle);
    		#else
    		return null;
    		#end
    	}
    public function popGroupToSource():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_pop_group_to_source(handle);
    		#end
    	}
    public function pushGroup():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_push_group(handle);
    		#end
    	}
    public function pushGroupWithContent(content:CairoContent):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_push_group_with_content(handle, content);
    		#end
    	}
    public function recreate():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.recreate");
    }
    public function rectangle(x:Float, y:Float, width:Float, height:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_rectangle(handle, x, y, width, height);
    		#end
    	}
    public function relCurveTo(dx1:Float, dy1:Float, dx2:Float, dy2:Float, dx3:Float, dy3:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_rel_curve_to(handle, dx1, dy1, dx2, dy2, dx3, dy3);
    		#end
    	}
    public function relLineTo(dx:Float, dy:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_rel_line_to(handle, dx, dy);
    		#end
    	}
    public function relMoveTo(dx:Float, dy:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_rel_move_to(handle, dx, dy);
    		#end
    	}
    public function resetClip():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_reset_clip(handle);
    		#end
    	}
    public function restore():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_restore(handle);
    		#end
    	}
    public function rotate(amount:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_rotate(handle, amount);
    		#end
    	}
    public function save():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_save(handle);
    		#end
    	}
    public function scale(x:Float, y:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_scale(handle, x, y);
    		#end
    	}
    public function setFontSize(size:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_set_font_size(handle, size);
    		#end
    	}
    public function setOperator(value:CairoOperator):CairoOperator
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_set_operator(handle, value);
    		#end

    		return value;
    	}
    public function setSourceRGB(r:Float, g:Float, b:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_set_source_rgb(handle, r, g, b);
    		#end
    	}
    public function setSourceRGBA(r:Float, g:Float, b:Float, a:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_set_source_rgba(handle, r, g, b, a);
    		#end
    	}
    public function setSourceSurface(surface:CairoSurface, x:Float, y:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_set_source_surface(handle, surface, x, y);
    		#end
    	}
    public function set_antialias():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.set_antialias");
    }
    public function set_dash():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.set_dash");
    }
    public function set_fillRule():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.set_fillRule");
    }
    public function set_fontFace():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.set_fontFace");
    }
    public function set_fontOptions():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.set_fontOptions");
    }
    public function set_lineCap():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.set_lineCap");
    }
    public function set_lineJoin():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.set_lineJoin");
    }
    public function set_lineWidth():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.set_lineWidth");
    }
    public function set_matrix():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.set_matrix");
    }
    public function set_miterLimit():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.set_miterLimit");
    }
    public function set_source():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.set_source");
    }
    public function set_tolerance():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.cairo.Cairo.set_tolerance");
    }
    public function showGlyphs(glyphs:Array<CairoGlyph>):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		#if hl
    		var _glyphs = new hl.NativeArray<CairoGlyph>(glyphs.length);
    		for (i in 0...glyphs.length)
    			_glyphs[i] = glyphs[i];
    		var glyphs = _glyphs;
    		#end
    		NativeCFFI.lime_cairo_show_glyphs(handle, glyphs);
    		#end
    	}
    public function showPage():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_show_page(handle);
    		#end
    	}
    public function showText(utf8:String):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_show_text(handle, utf8);
    		#end
    	}
    public function status():CairoStatus
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		return NativeCFFI.lime_cairo_status(handle);
    		#else
    		return cast 0;
    		#end
    	}
    public function stroke():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_stroke(handle);
    		#end
    	}
    public function strokeExtents(x1:Float, y1:Float, x2:Float, y2:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_stroke_extents(handle, x1, y1, x2, y2);
    		#end
    	}
    public function strokePreserve():Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_stroke_preserve(handle);
    		#end
    	}
    public function textPath(utf8:String):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_text_path(handle, utf8);
    		#end
    	}
    public function transform(matrix:Matrix3):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_transform(handle, matrix);
    		#end
    	}
    public function translate(x:Float, y:Float):Void
    	{
    		#if (lime_cffi && lime_cairo && !macro)
    		NativeCFFI.lime_cairo_translate(handle, x, y);
    		#end
    	}
}
