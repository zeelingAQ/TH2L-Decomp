package crowplexus.iris;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Iris {

    public function __default_error():Dynamic {
        throw new haxe.Exception("TODO crowplexus.iris.Iris.__default_error");
    }
    public function __default_fatal():Dynamic {
        throw new haxe.Exception("TODO crowplexus.iris.Iris.__default_fatal");
    }
    public function __default_logLevel():Dynamic {
        throw new haxe.Exception("TODO crowplexus.iris.Iris.__default_logLevel");
    }
    public function __default_print():Dynamic {
        throw new haxe.Exception("TODO crowplexus.iris.Iris.__default_print");
    }
    public function __default_warn():Dynamic {
        throw new haxe.Exception("TODO crowplexus.iris.Iris.__default_warn");
    }
    public static function addBlocklistImport(name: String): Void {
    		blocklistImports.push(name);
    	}
    public static function addProxyImport(name: String, value: Dynamic): Void {
    		proxyImports.set(name, value);
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO crowplexus.iris.Iris.boot");
    }
    public function call(fun: String, ?args: Array<Dynamic>): IrisCall {
    		if (interp == null) {
    			#if IRIS_DEBUG
    			trace("[Iris:call()]: " + interpErrStr + ", so functions cannot be called.");
    			#end
    			return null;
    		}

    		if (args == null)
    			args = [];

    		// fun-ny
    		var ny: Dynamic = interp.variables.get(fun); // function signature
    		var isFunction: Bool = false;
    		try {
    			isFunction = ny != null && Reflect.isFunction(ny);
    			if (!isFunction)
    				throw 'Tried to call a non-function, for "$fun"';
    			// throw "Variable not found or not callable, for \"" + fun + "\"";

    			final ret = Reflect.callMethod(null, ny, args);
    			return {funName: fun, signature: ny, returnValue: ret};
    		}
    		// @formatter:off
    		#if hscriptPos
    		catch (e:Expr.Error) {
    			Iris.error(Printer.errorToString(e, false), this.interp.posInfos());
    		}
    		#end
    		catch (e:haxe.Exception) {
    			var pos = isFunction ? this.interp.posInfos() : Iris.getDefaultPos(this.name);
    			Iris.error(Std.string(e), pos);
    		}
    		// @formatter:on
    		return null;
    	}
    public function destroy(): Void {
    		if (Iris.instances.exists(this.name))
    			Iris.instances.remove(this.name);
    		interp = null;
    		parser = null;
    	}
    public static function destroyAll(): Void {
    		for (key in Iris.instances.keys()) {
    			var iris = Iris.instances.get(key);
    			if (iris.interp == null)
    				continue;
    			iris.destroy();
    		}

    		Iris.instances.clear();
    		Iris.instances = new StringMap<Iris>();
    	}
    public function execute(): Dynamic {
    		// I'm sorry but if you just decide to destroy the script at will, that's your fault
    		if (interp == null)
    			throw "Attempt to run script failed, script is probably destroyed.";

    		if (expr == null)
    			expr = parse();

    		Iris.instances.set(this.name, this);
    		this.config.packageName = parser.packageName;
    		return interp.execute(expr);
    	}
    public function exists(field: String): Bool {
    		#if IRIS_DEBUG
    		if (interp == null)
    			trace("[Iris:exists()]: " + interpErrStr + ", returning false...");
    		#end
    		return (interp != null) ? interp.variables.exists(field) : false;
    	}
    private static function fixScriptName(toFix: String): String {
    		// makes sure that we never have instances with identical names.
    		var _name = toFix;
    		var copyID: Int = 1;
    		while (Iris.instances.exists(_name)) {
    			_name = toFix + "_" + copyID;
    			copyID += 1;
    		}
    		return _name;
    	}
    public function get(field: String): Dynamic {
    		#if IRIS_DEBUG
    		if (interp == null)
    			Iris.fatal("[Iris:get()]: " + interpErrStr + ", when trying to get variable \"" + field + "\", returning false...");
    		#end
    		return interp != null ? interp.variables.get(field) : false;
    	}
    private static function getDefaultPos(name: String = "Iris"): haxe.PosInfos {
    		return {
    			fileName: name,
    			lineNumber: -1,
    			className: "UnknownClass",
    			methodName: "unknownFunction",
    			customParams: null
    		}
    	}
    public static function getProxiedImport(name: String): Dynamic {
    		return proxyImports.get(name);
    	}
    inline function get_name(): String
    		return config.name;

    	/**
    	 * The code passed in the `new` function for this script.
    	 *
    	 * contains a full haxe script instance
    	**/
    	var scriptCode: String = "";

    	/**
    	 * Current initialized script interpreter.
    	**/
    	var interp: Interp;

    	/**
    	 * Current initialized script parser.
    	**/
    	var parser: Parser;

    	/**
    	 * Current initialized script expression.
    	**/
    	var expr: Expr;

    	/**
    	 * Helper variable for the error string caused by a nulled interpreter.
    	**/
    	final interpErrStr: String = "Careful, the interpreter hasn't been initialized";

    	/**
    	 * Instantiates a new Script with the string value.
    	 *
    	 * ```haxe
    	 * trace("Hello World!");
    	 * ```
    	 *
    	 * will trace "Hello World!" to the standard output.
    	 * @param scriptCode      the script to be parsed, e.g:
    	 */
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
    public function parse(force: Bool = false) {
    		if (force || expr == null) {
    			expr = parser.parseString(scriptCode, this.name);
    		}
    		return expr;
    	}
    public function preset(): Void {
    		set("Std", Std); // TODO: add a proxy for std
    		set("StringTools", StringTools);
    		set("Math", Math);
    		#if hscriptPos
    		// overriding trace for good measure.
    		// if you're a game developer or a fnf modder (hi guys),
    		// you might wanna use Iris.print for your on-screen consoles and such.
    		set("trace", Reflect.makeVarArgs(function(x: Array<Dynamic>) {
    			var pos = this.interp != null ? this.interp.posInfos() : Iris.getDefaultPos(this.name);
    			var v = x.shift();
    			if (x.length > 0)
    				pos.customParams = x;
    			Iris.print(v, pos);
    		}));
    		#end
    	}
    public function set(name: String, value: Dynamic, allowOverride: Bool = true): Void {
    		if (interp == null || interp.variables == null) {
    			#if IRIS_DEBUG
    			Iris.fatal("[Iris:set()]: " + interpErrStr + ", when trying to set variable \"" + name + "\" so variables cannot be set.");
    			#end
    			return;
    		}

    		if (allowOverride || !interp.variables.exists(name))
    			interp.variables.set(name, value);
    	}
}
