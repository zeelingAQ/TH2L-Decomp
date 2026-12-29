package crowplexus.iris;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class IrisCall {

    public function new(scriptCode: String, ?config: AutoIrisConfig): Void {
    		if (config == null)
    			config = new IrisConfig("Iris", true, true, []);
    		this.scriptCode = scriptCode;
    		this.config = IrisConfig.from(config);
    		this.config.name = fixScriptName(this.name);

    		parser = new Parser();
    		interp = new Interp();
    		interp.showPosOnLog = false;

    		parser.allowTypes = true;
    		parser.allowMetadata = true;
    		parser.allowJSON = true;

    		// set variables to the interpreter.
    		if (this.config.autoPreset)
    			preset();
    		// run the script.
    		if (this.config.autoRun)
    			execute();
    	}
}
