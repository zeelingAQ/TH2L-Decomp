package lime.net;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class HTTPRequestHeader {

    public function new(name:String, value:String = "")
    	{
    		this.name = name;
    		this.value = value;
    	}
}
