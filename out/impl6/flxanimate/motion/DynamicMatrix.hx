package flxanimate.motion;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DynamicMatrix {

    public function add(inMatrix:DynamicMatrix)
    	{
    		if (m_matrix == null || inMatrix == null)
    			return false;

    		var inHeight = inMatrix.getHeight();
    		var inWidth = inMatrix.getWidth();
    		if (m_width != inWidth || inHeight != m_height)
    			return false;

    		for (i in 0...m_height)
    		{
    			for (j in 0...m_width)
    			{
    				m_matrix[i][j] += inMatrix.getValue(i, j);
    			}
    		}

    		return true;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flxanimate.motion.DynamicMatrix.boot");
    }
    function create(width:Int, height:Int)
    	{
    		if (width <= 0 || height <= 0) return;
    		m_width = width;
    		m_height = height;
    		m_matrix = new Vector(height, true);
    		for (i in 0...height)
    		{
    			m_matrix[i] = new Vector(width, true);
    			for (j in 0...width)
    			{
    				m_matrix[i][j] = 0;
    			}
    		}
    	}
    public function getHeight():Dynamic {
        throw new haxe.Exception("TODO flxanimate.motion.DynamicMatrix.getHeight");
    }
    public function getValue(row:Int, col:Int)
    	{
    		var value:Float = 0;

    		value = m_matrix[row][col];

    		return value;
    	}
    public function getWidth():Dynamic {
        throw new haxe.Exception("TODO flxanimate.motion.DynamicMatrix.getWidth");
    }
    public function loadIdentity()
    	{
    		if (m_matrix != null)
    		{
    			for (i in 0...m_height)
    			{
    				for (j in 0...m_width)
    				{
    					m_matrix[i][j] = (i == j) ? 1 : 0;
    				}
    			}
    		}
    	}
    public function loadZeros()
    	{
    		if (m_matrix != null)
    			multiplyNumber(0);
    	}
    public function multiply(inMatrix:DynamicMatrix, order:Int = 0)
    	{
    		if (m_matrix == null || inMatrix == null)
    			return false;

    		var inHeight = inMatrix.getHeight();
    		var inWidth = inMatrix.getWidth();

    		var width = (order == MATRIX_ORDER_APPEND) ? inWidth : inMatrix.getWidth();
    		var height = (order == MATRIX_ORDER_APPEND) ? inHeight : m_height;

    		if (width != height)
    			return false;

    		var result = new DynamicMatrix(width, height);
    		for (i in 0...height)
    		{
    			for (j in 0...width)
    			{
    				var total:Float = 0;
    				var k = 0, m = 0;
    				while (k < Math.max(m_height, inHeight) && m < Math.max(m_width, inWidth))
    				{
    					total += inMatrix.getValue(k, j) * m_matrix[i][m];
    					k++;
    					m++;
    				}
    				result.setValue(i, j, total);
    			}
    		}

    		m_matrix = null;

    		create(width, height);

    		for (i in 0...inHeight)
    		{
    			for (j in 0...m_width)
    			{
    				m_matrix[i][j] = result.getValue(i, j);
    			}
    		}
    		return true;
    	}
    public function multiplyNumber(value:Float)
    	{
    		if (m_matrix == null)
    			return false;

    		for (i in 0...m_height)
    		{
    			for (j in 0...m_width)
    			{
    				m_matrix[i][j] *= value;
    			}
    		}

    		return true;
    	}
    public function new(width:Int, height:Int)
    	{
    		create(width, height);
    	}
    public function setValue(row:Int, col:Int, value:Float)
    	{
    		if (row >= 0 && row < m_height && col >= 0 && col <= m_width)
    			m_matrix[row][col] = value;
    	}
}
