package flxanimate.motion;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ColorMatrix {

    public function getFlatArray()
    	{
    		if (m_matrix == null) return null;

    		var index = 0;
    		var ptr = [];
    		for (i in 0...4)
    		{
    			for (j in 0...5)
    			{
    				ptr[index] = m_matrix[i][j];

    				index++;
    			}
    		}

    		return ptr;
    	}
    public function new()
    	{
    		super(5, 5);
    		loadIdentity();
    	}
    public function setBrightnessMatrix(value:Float)
    	{
    		if (m_matrix == null) return;

    		m_matrix[0][4] = value;
    		m_matrix[1][4] = value;
    		m_matrix[2][4] = value;
    	}
    public function setContrastMatrix(value:Float)
    	{
    		if (m_matrix == null) return;

    		var brightness = 0.5 * (127.0 - value);
    		value /= 127;

    		m_matrix[0][0] = value;
    		m_matrix[1][1] = value;
    		m_matrix[2][2] = value;

    		setBrightnessMatrix(brightness);
    	}
    public function setHueMatrix(angle:Float)
    	{
    		if (m_matrix == null) return;

    		loadIdentity();

    		var baseMat = new DynamicMatrix(3, 3);
    		var cosBaseMat = new DynamicMatrix(3, 3);
    		var sinBaseMat = new DynamicMatrix(3, 3);

    		var cosValue = Math.cos(angle);
    		var sinValue = Math.sin(angle);

    		var lumR = 0.213;
    		var lumG = 0.715;
    		var lumB = 0.072;

    		baseMat.setValue(0, 0, lumR);
    		baseMat.setValue(1, 0, lumR);
    		baseMat.setValue(2, 0, lumR);

    		baseMat.setValue(0, 1, lumG);
    		baseMat.setValue(1, 1, lumG);
    		baseMat.setValue(2, 1, lumG);

    		baseMat.setValue(0, 2, lumB);
    		baseMat.setValue(1, 2, lumB);
    		baseMat.setValue(2, 2, lumB);

    		cosBaseMat.setValue(0, 0, (1 - lumR));
    		cosBaseMat.setValue(1, 0, -lumR);
    		cosBaseMat.setValue(2, 0, -lumR);

    		cosBaseMat.setValue(0, 1, -lumG);
    		cosBaseMat.setValue(1, 1, (1 - lumG));
    		cosBaseMat.setValue(2, 1, -lumG);

    		cosBaseMat.setValue(0, 2, -lumB);
    		cosBaseMat.setValue(1, 2, -lumB);
    		cosBaseMat.setValue(2, 2, (1 - lumB));

    		cosBaseMat.multiplyNumber(cosValue);

    		sinBaseMat.setValue(0, 0, -lumR);
    		sinBaseMat.setValue(1, 0, lumR - lumB + 0.002);
    		sinBaseMat.setValue(2, 0, -(1 - lumR));

    		sinBaseMat.setValue(0, 1, -lumG);
    		sinBaseMat.setValue(1, 1, lumR - lumB - 0.001);
    		sinBaseMat.setValue(2, 1, lumG);

    		sinBaseMat.setValue(0, 2, (1 - lumB));
    		sinBaseMat.setValue(1, 2, -(lumR + lumB) + 0.002);
    		sinBaseMat.setValue(2, 2, lumB);

    		sinBaseMat.multiplyNumber(sinValue);

    		baseMat.add(cosBaseMat);
    		baseMat.add(sinBaseMat);

    		for (i in 0...3)
    		{
    			for (j in 0...3)
    			{
    				m_matrix[i][j] = baseMat.getValue(i, j);
    			}
    		}
    	}
    public function setSaturationMatrix(value:Float)
    	{
    		if (m_matrix == null) return;

    		var subVal = 1.0 - value;

    		var mulVal = subVal * lumR;
    		m_matrix[0][0] = mulVal + value;
    		m_matrix[1][0] = mulVal;
    		m_matrix[2][0] = mulVal;

    		mulVal = subVal * lumG;
    		m_matrix[0][1] = mulVal;
    		m_matrix[1][1] = mulVal + value;
    		m_matrix[2][1] = mulVal;

    		mulVal = subVal * lumB;
    		m_matrix[0][2] = mulVal;
    		m_matrix[1][2] = mulVal;
    		m_matrix[2][2] = mulVal + value;
    	}
}
