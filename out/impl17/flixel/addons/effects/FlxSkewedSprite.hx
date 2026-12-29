package flixel.addons.effects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxSkewedSprite {

    override public function destroy():Void
    	{
    		skew = FlxDestroyUtil.put(skew);
    		_skewMatrix = null;
    		transformMatrix = null;

    		super.destroy();
    	}
    override function drawComplex(camera:FlxCamera):Void
    	{
    		_frame.prepareMatrix(_matrix, FlxFrameAngle.ANGLE_0, checkFlipX(), checkFlipY());
    		_matrix.translate(-origin.x, -origin.y);
    		_matrix.scale(scale.x, scale.y);

    		if (matrixExposed)
    		{
    			_matrix.concat(transformMatrix);
    		}
    		else
    		{
    			if (bakedRotationAngle <= 0)
    			{
    				updateTrig();

    				if (angle != 0)
    					_matrix.rotateWithTrig(_cosAngle, _sinAngle);
    			}

    			updateSkewMatrix();
    			_matrix.concat(_skewMatrix);
    		}

    		getScreenPosition(_point, camera);
    		_point -= offset;
    		_point += origin;
    		if (isPixelPerfectRender(camera))
    			_point.floor();

    		_matrix.translate(_point.x, _point.y);
    		camera.drawPixels(_frame, framePixels, _matrix, colorTransform, blend, antialiasing, shader);
    	}
    override public function isSimpleRender(?camera:FlxCamera):Bool
    	{
    		if (FlxG.renderBlit)
    		{
    			return super.isSimpleRender(camera) && (skew.x == 0) && (skew.y == 0) && !matrixExposed;
    		}
    		else
    		{
    			return false;
    		}
    	}
    public function new() {
        throw new haxe.Exception("TODO flixel.addons.effects.FlxSkewedSprite.new");
    }
    function updateSkewMatrix():Void
    	{
    		_skewMatrix.identity();

    		if (skew.x != 0 || skew.y != 0)
    		{
    			_skewMatrix.b = Math.tan(skew.y * FlxAngle.TO_RAD);
    			_skewMatrix.c = Math.tan(skew.x * FlxAngle.TO_RAD);
    		}
    	}
}
