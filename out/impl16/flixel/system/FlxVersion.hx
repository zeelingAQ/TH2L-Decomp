package flixel.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxVersion {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.system.FlxVersion.boot");
    }
    inline public function new(major:Int, minor:Int, patch:Int, ?prerelease:String, ?buildMetadata:String, ?sha:String)
    	{
    		this.major = major;
    		this.minor = minor;
    		this.patch = patch;
    		this.prerelease = prerelease;
    		this.buildMetadata = buildMetadata;
    		this.sha = sha;
    	}
    inline public function toString():String
    	{
    		final displaySha = (sha == null ? "" : "@" + sha.substr(0, 7));
            final displayPrerelease = (prerelease == null ? "" : '-$prerelease');
            final displayMeta = (buildMetadata == null ? "" : '+$buildMetadata');
            return 'HaxeFlixel $major.$minor.$patch$displayPrerelease$displayMeta$displaySha';
    	}
}
