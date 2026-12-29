package haxe.xml;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Printer {

    public function hasChildren():Dynamic {
        throw new haxe.Exception("TODO haxe.xml.Printer.hasChildren");
    }
    public function new(tabString = "\t") {
    		tabs = "";
    		this.tabString = tabString;
    	}
    static public function print(xml:Xml, pretty = false) {
    		var printer = new Printer(pretty);
    		printer.writeNode(xml, "");
    		return printer.output.toString();
    	}
    public function writeNode():Dynamic {
        throw new haxe.Exception("TODO haxe.xml.Printer.writeNode");
    }
}
