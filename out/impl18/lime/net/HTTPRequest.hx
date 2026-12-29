package lime.net;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class HTTPRequest {

    public function new(uri:String = null)
    {
    	this.uri = uri;

    	contentType = "application/x-www-form-urlencoded";
    	followRedirects = true;
    	enableResponseHeaders = false;
    	formData = new Map();
    	headers = [];
    	method = GET;
    	timeout = #if lime_default_timeout Std.parseInt(Compiler.getDefine("lime-default-timeout")) #else 30000 #end;
    	withCredentials = false;
    	manageCookies = true;

    	#if !doc_gen
    	__backend = new HTTPRequestBackend();
    	__backend.init(this);
    	#end
    }
}
