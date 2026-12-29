package openfl.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class LoaderContext {

    public function new(checkPolicyFile:Bool = false, applicationDomain:ApplicationDomain = null, securityDomain:SecurityDomain = null):Void
    	{
    		this.checkPolicyFile = checkPolicyFile;
    		this.securityDomain = securityDomain;
    		this.applicationDomain = applicationDomain;

    		allowCodeImport = true;
    		allowLoadBytesCodeExecution = true;
    		#if (sys && (!flash_doc_gen || air_doc_gen))
    		imageDecodingPolicy = ON_DEMAND;
    		#end
    	}
}
