package sys.io;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Process {

    public function close():Void {
    		var ver = python.lib.Sys.version_info;
    		if (ver[0] > 3 || (ver[0] == 3 && ver[1] >= 3)) // >= 3.3
    			try {
    				p.terminate();
    			} catch (e:python.Exceptions.ProcessLookupError) {
    				// it has already terminated
    			}
    		else
    			try {
    				p.terminate();
    			} catch (e:python.Exceptions.OSError) {
    				// it has already terminated
    			}
    	}
    public function new(cmd:String, ?args:Array<String>, ?detached:Bool):Void {
    		if (detached)
    			throw "Detached process is not supported on this platform";
    		p = Popen.create(args == null ? cmd : [cmd].concat(args), {
    			shell: args == null,
    			stdin: Subprocess.PIPE,
    			stdout: Subprocess.PIPE,
    			stderr: Subprocess.PIPE
    		});
    		this.stdout = IoTools.createFileInputFromText(new TextIOWrapper(new BufferedReader(p.stdout)));
    		this.stderr = IoTools.createFileInputFromText(new TextIOWrapper(new BufferedReader(p.stderr)));
    		this.stdin = IoTools.createFileOutputFromText(new TextIOWrapper(new BufferedWriter(p.stdin)));
    	}
}
