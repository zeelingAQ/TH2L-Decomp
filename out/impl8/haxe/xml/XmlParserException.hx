package haxe.xml;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class XmlParserException {

    public function new(message:String, xml:String, position:Int) {
    		this.xml = xml;
    		this.message = message;
    		this.position = position;
    		lineNumber = 1;
    		positionAtLine = 0;

    		for (i in 0...position) {
    			var c = (xml : NativeString).fastCodeAt(i);
    			if (c == '\n'.code) {
    				lineNumber++;
    				positionAtLine = 0;
    			} else {
    				if (c != '\r'.code)
    					positionAtLine++;
    			}
    		}
    	}
    public function toString():String {
    		return Type.getClassName(Type.getClass(this)) + ": " + message + " at line " + lineNumber + " char " + positionAtLine;
    	}
    }
}
