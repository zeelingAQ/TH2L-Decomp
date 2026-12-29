package tea;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SScript {
    // ---- 字段（成员表实证，5 个）----
    public var variables:Dynamic;
    public var customOrigin:Dynamic;
    public var packagePath:Dynamic;
    public var defaultTypeCheck:Dynamic;
    public var defaultDebug:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.boot");
    }
    public function call():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.call");
    }
    public function clear():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.clear");
    }
    public function destroy():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.destroy");
    }
    public function doFile():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.doFile");
    }
    public function doString():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.doString");
    }
    public function execute():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.execute");
    }
    public function exists():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.exists");
    }
    public function get():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.get");
    }
    public function get_BlankReg():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.get_BlankReg");
    }
    public function get_packagePath():Dynamic {
        return packagePath;
    }
    public function get_parsingExceptions():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.get_parsingExceptions");
    }
    public function get_variables():Dynamic {
        return variables;
    }
    public function listScripts():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.listScripts");
    }
    public function locals():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.locals");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.new");
    }
    public function preset():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.preset");
    }
    public function resetInterp():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.resetInterp");
    }
    public function set():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.set");
    }
    public function setClass():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.setClass");
    }
    public function setClassString():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.setClassString");
    }
    public function setPackagePath():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.setPackagePath");
    }
    public function setSpecialObject():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.setSpecialObject");
    }
    public function set_customOrigin(v:Dynamic):Dynamic {
        return customOrigin = v;
    }
    public function set_defaultDebug(v:Dynamic):Dynamic {
        return defaultDebug = v;
    }
    public function set_defaultTypeCheck(v:Dynamic):Dynamic {
        return defaultTypeCheck = v;
    }
    public function toString():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.toString");
    }
    public function unset():Dynamic {
        throw new haxe.Exception("TODO tea.SScript.unset");
    }
}
