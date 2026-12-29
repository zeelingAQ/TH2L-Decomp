package haxe.io;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Path {

    public static function addTrailingSlash(path:String):String {
    		if (path.length == 0)
    			return "/";
    		var c1 = path.lastIndexOf("/");
    		var c2 = path.lastIndexOf("\\");
    		return if (c1 < c2) {
    			if (c2 != path.length - 1)
    				path + "\\";
    			else
    				path;
    		} else {
    			if (c1 != path.length - 1)
    				path + "/";
    			else
    				path;
    		}
    	}
    public static function directory(path):String {
    		var s = new Path(path);
    		if (s.dir == null)
    			return "";
    		return s.dir;
    	}
    public static function extension(path):String {
    		var s = new Path(path);
    		if (s.ext == null)
    			return "";
    		return s.ext;
    	}
    public static function isAbsolute(path:String):Bool {
    		if (StringTools.startsWith(path, '/'))
    			return true;
    		if (path.charAt(1) == ':')
    			return true;
    		if (StringTools.startsWith(path, '\\\\'))
    			return true;
    		return false;
    	}
    static function join(path:String, paths:Rest<String>):String;
    public function new(path:String) {
    		switch (path) {
    			case "." | "..":
    				dir = path;
    				file = "";
    				return;
    		}
    		var c1 = path.lastIndexOf("/");
    		var c2 = path.lastIndexOf("\\");
    		if (c1 < c2) {
    			dir = path.substr(0, c2);
    			path = path.substr(c2 + 1);
    			backslash = true;
    		} else if (c2 < c1) {
    			dir = path.substr(0, c1);
    			path = path.substr(c1 + 1);
    		} else
    			dir = null;
    		var cp = path.lastIndexOf(".");
    		if (cp != -1) {
    			ext = path.substr(cp + 1);
    			file = path.substr(0, cp);
    		} else {
    			ext = null;
    			file = path;
    		}
    	}
    public static function normalize(path:String):String {
    		var slash = "/";
    		path = path.split("\\").join(slash);
    		if (path == slash)
    			return slash;
    public static function removeTrailingSlashes(path:String):String {
    		while (true) {
    			switch (path.charCodeAt(path.length - 1)) {
    				case '/'.code | '\\'.code:
    					path = path.substr(0, -1);
    				case _:
    					break;
    			}
    		}
    		return path;
    	}
    public function toString():String {
    		return (if (dir == null) "" else dir + if (backslash) "\\" else "/") + file + (if (ext == null) "" else "." + ext);
    	}
    public static function withoutDirectory(path):String {
    		var s = new Path(path);
    		s.dir = null;
    		return s.toString();
    	}
    public static function withoutExtension(path:String):String {
    		var s = new Path(path);
    		s.ext = null;
    		return s.toString();
    	}
}
