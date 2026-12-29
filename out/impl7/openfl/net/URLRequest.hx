package openfl.net;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class URLRequest {

    public function new(url:String = null)
    	{
    		if (url != null)
    		{
    			this.url = url;
    		}

    		cacheResponse = URLRequestDefaults.cacheResponse;
    		contentType = null; // "application/x-www-form-urlencoded";
    		followRedirects = URLRequestDefaults.followRedirects;

    		if (URLRequestDefaults.idleTimeout > 0)
    		{
    			idleTimeout = URLRequestDefaults.idleTimeout;
    		}
    		else
    		{
    			#if lime_default_timeout
    			idleTimeout = Std.parseInt(Compiler.getDefine("lime-default-timeout"));
    			#else
    			idleTimeout = 30000;
    			#end
    		}

    		manageCookies = URLRequestDefaults.manageCookies;
    		method = URLRequestMethod.GET;
    		requestHeaders = [];
    		useCache = URLRequestDefaults.useCache;
    		userAgent = URLRequestDefaults.userAgent;
    	}
}
