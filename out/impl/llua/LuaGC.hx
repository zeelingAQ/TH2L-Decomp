package llua;

// 反编译移植：方法名与顺序来自官方 exe；方法体来自 （无底座） 的同名方法（逐字搬运，未做语义改写）。
// 命中 0 / 19，未命中 19（见文件尾 TODO）。

class LuaGC {
    public function onStateOpened():Dynamic {
        throw new haxe.Exception("TODO LuaGC.onStateOpened");
    }

    public function stepFrame():Dynamic {
        throw new haxe.Exception("TODO LuaGC.stepFrame");
    }

    public function isStateClosed():Dynamic {
        throw new haxe.Exception("TODO LuaGC.isStateClosed");
    }

    public function trackRegistryRef():Dynamic {
        throw new haxe.Exception("TODO LuaGC.trackRegistryRef");
    }

    public function releaseRegistryRef():Dynamic {
        throw new haxe.Exception("TODO LuaGC.releaseRegistryRef");
    }

    public function beforeClose():Dynamic {
        throw new haxe.Exception("TODO LuaGC.beforeClose");
    }

    public function trackedRegistryRefCount():Dynamic {
        throw new haxe.Exception("TODO LuaGC.trackedRegistryRefCount");
    }

    public function collect():Dynamic {
        throw new haxe.Exception("TODO LuaGC.collect");
    }

    public function stop():Dynamic {
        throw new haxe.Exception("TODO LuaGC.stop");
    }

    public function restart():Dynamic {
        throw new haxe.Exception("TODO LuaGC.restart");
    }

    public function step():Dynamic {
        throw new haxe.Exception("TODO LuaGC.step");
    }

    public function setPause():Dynamic {
        throw new haxe.Exception("TODO LuaGC.setPause");
    }

    public function setStepMul():Dynamic {
        throw new haxe.Exception("TODO LuaGC.setStepMul");
    }

    public function memoryKB():Dynamic {
        throw new haxe.Exception("TODO LuaGC.memoryKB");
    }

    public function memoryBytes():Dynamic {
        throw new haxe.Exception("TODO LuaGC.memoryBytes");
    }

    public function collectIfAbove():Dynamic {
        throw new haxe.Exception("TODO LuaGC.collectIfAbove");
    }

    public function collectHaxe():Dynamic {
        throw new haxe.Exception("TODO LuaGC.collectHaxe");
    }

    public function haxeMemoryBytes():Dynamic {
        throw new haxe.Exception("TODO LuaGC.haxeMemoryBytes");
    }

    public function boot():Dynamic {
        throw new haxe.Exception("TODO LuaGC.boot");
    }

}
