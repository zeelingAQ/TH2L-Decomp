package flxanimate.motion;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AdjustColor {
    // ---- 字段（成员表实证，4 个）----
    public var brightness:Dynamic;
    public var contrast:Dynamic;
    public var saturation:Dynamic;
    public var hue:Dynamic;

    public function allValuesAreSet()
    	{
    		return m_brightnessMatrix != null && m_contrastMatrix != null && m_saturationMatrix != null && m_hueMatrix != null;//[m_brightnessMatrix, m_contrastMatrix, m_saturationMatrix, m_hueMatrix].indexOf(null) == -1;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flxanimate.motion.AdjustColor.boot");
    }
    public function calculateFinalFlatArray()
    	{
    		if(calculateFinalMatrix())
    		{
    			return m_finalMatrix.getFlatArray();
    		}

    		return null;
    	}
    function calculateFinalMatrix()
    	{
    		if(!allValuesAreSet())
    			return false;

    		if (m_finalMatrix == null)
    			m_finalMatrix = new ColorMatrix();
    		else
    			m_finalMatrix.loadIdentity();

    		m_finalMatrix.multiply(m_brightnessMatrix);
    		m_finalMatrix.multiply(m_contrastMatrix);
    		m_finalMatrix.multiply(m_saturationMatrix);
    		m_finalMatrix.multiply(m_hueMatrix);

    		return true;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flxanimate.motion.AdjustColor.new");
    }
    public function set_brightness(v:Dynamic):Dynamic {
        return brightness = v;
    }
    public function set_contrast(v:Dynamic):Dynamic {
        return contrast = v;
    }
    public function set_hue(v:Dynamic):Dynamic {
        return hue = v;
    }
    public function set_saturation(v:Dynamic):Dynamic {
        return saturation = v;
    }
}
