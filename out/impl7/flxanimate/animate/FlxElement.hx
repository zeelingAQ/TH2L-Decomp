package flxanimate.animate;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxElement {
    // ---- 字段（成员表实证，2 个）----
    public var bitmap:Dynamic;
    public var matrix:Dynamic;

    override public function destroy()
    	{
    		super.destroy();
    		_parent = null;
    		if (symbol != null) {
    			symbol.destroy();
    			symbol = null;
    		}
    		bitmap = null;
    		matrix = null;
    	}
    public static function fromJSON(element:Element)
    	{
    		var symbol = element.SI != null;
    		var params:SymbolParameters = null;
    		if (symbol)
    		{
    			params = new SymbolParameters();
    			params.instance = element.SI.IN;
    			params.type = switch (element.SI.ST)
    			{
    				case movieclip, "movieclip": MovieClip;
    				case button, "button": Button;
    				default: Graphic;
    			}

    			var _bl = params.instance.indexOf("_bl");
    			if (_bl != -1)
    			{
    				_bl += 3;

    				var end = params.instance.indexOf("_", _bl);
    				params.blendMode = cast Std.parseInt(params.instance.substring(_bl, end));

    				params.instance = params.instance.substring(end + 1);
    			}
    			var lp:LoopType = (element.SI.LP == null) ? loop : element.SI.LP.split("R")[0];
    			params.loop = switch (lp) // remove the reverse sufix
    			{
    				case playonce, "playonce": PlayOnce;
    				case singleframe, "singleframe": SingleFrame;
    				default: Loop;
    			}
    			params.reverse = (element.SI.LP == null) ? false : StringTools.contains(element.SI.LP, "R");
    			params.firstFrame = element.SI.FF ?? 0;
    			params.colorEffect = AnimationData.fromColorJson(element.SI.C);
    			params.name = element.SI.SN;
    			params.transformationPoint = FlxPoint.weak(element.SI.TRP.x, element.SI.TRP.y);
    			params.filters = AnimationData.fromFilterJson(element.SI.F);
    		}

    		var m3d = (symbol) ? element.SI.M3D : element.ASI.M3D;
    		var m:Array<Float> = [];

    		if (m3d == null)
    		{
    			// Initialize with identity matrix if m3d is null
    			m = [1, 0, 0, 1, 0, 0];
    		}
    		else if (Std.isOfType(m3d, Array))
    		{
    			m = [m3d[0], m3d[1], m3d[4], m3d[5], m3d[12], m3d[13]];
    		}
    		else
    		{
    			// Assuming m3d is an object with properties m00, m01, m02, etc.
    			m = [for(field in matrixNames) Reflect.field(m3d, field)];
    		}

    		var pos = symbol ? element.SI.bitmap.POS : element.ASI.POS;
    		if (pos == null)
    			pos = {x: 0, y: 0};
    		return new FlxElement((symbol) ? element.SI.bitmap.N : element.ASI.N, params, new FlxMatrix(m[0], m[1], m[2], m[3], m[4] + pos.x, m[5] + pos.y));
    	}
    public function new(?bitmap:String = null, ?symbol:SymbolParameters = null, ?matrix:FlxMatrix = null)
    	{
    		super();
    		this.bitmap = bitmap;
    		this.symbol = symbol;
    		if (symbol != null)
    			symbol._parent = this;
    		this.matrix = (matrix == null) ? new FlxMatrix() : matrix;
    	}
    public function set_bitmap(v:Dynamic):Dynamic {
        return bitmap = v;
    }
    public function set_matrix(v:Dynamic):Dynamic {
        return matrix = v;
    }
    override public function toString()
    	{
    		return '{matrix: $matrix, bitmap: $bitmap}';
    	}
    public function updateRender(elapsed:Float, curFrame:Int, dictionary:Map<String, FlxSymbol>, ?swfRender:Bool = false)
    	{
    		update(elapsed);

    		if (symbol != null && dictionary.exists(symbol.name))
    		{
    			var length = dictionary[symbol.name].length;
    			var curFF = curFrame + symbol.firstFrame;

    			curFF = switch (symbol.loop)
    			{
    				case Loop: curFF % length;
    				case PlayOnce: cast FlxMath.bound(curFF, 0, length - 1);
    				default: symbol.firstFrame;
    			}

    			symbol.update(curFF);
    			@:privateAccess
    			if (symbol._renderDirty && _parent != null && _parent._cacheAsBitmap)
    			{
    				symbol._renderDirty = false;
    				_parent._renderDirty = true;
    			}
    			dictionary[symbol.name].updateRender(elapsed, curFF, dictionary, swfRender);
    		}
    	}
}
