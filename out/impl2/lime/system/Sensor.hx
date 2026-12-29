package lime.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Sensor {
    // ---- 字段（成员表实证，2 个）----
    public var getSensors:Dynamic;
    public var registerSensor:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.system.Sensor.boot");
    }
    public static function getSensors(type:SensorType = null):Array<Sensor>
    	{
    		if (type == null)
    		{
    			return sensors.copy();
    		}
    		else
    		{
    			var result = [];

    			for (sensor in sensors)
    			{
    				if (sensor.type == type)
    				{
    					result.push(sensor);
    				}
    			}

    			return result;
    		}
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO lime.system.Sensor.new");
    }
    private static function registerSensor(type:SensorType, id:Int):Sensor
    	{
    		var sensor = new Sensor(type, id);

    		sensors.push(sensor);
    		sensorByID.set(id, sensor);

    		return sensor;
    	}
}
