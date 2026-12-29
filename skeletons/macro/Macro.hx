package macro;

// 反编译骨架：类/方法名取自官方 FreakEngine.exe 反射字符串（官方该 tua 类 3 个方法名，我方已有 0 个）
// 缺 3 个：log, get_definePath, boot
// 方法体/参数/返回类型未知，需读反汇编或按 psych 语义重写。

class Macro {
    public function log():Dynamic {
        throw new haxe.Exception("TODO Macro.log");
    }

    public function get_definePath():Dynamic {
        throw new haxe.Exception("TODO Macro.get_definePath");
    }

    public function boot():Dynamic {
        throw new haxe.Exception("TODO Macro.boot");
    }

}
