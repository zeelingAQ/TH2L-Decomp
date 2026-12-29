package crowplexus.iris;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ErrorSeverityTools {

    public static function getColor(severity: ErrorSeverity): AnsiColor {
    		return switch (severity) {
    			case NONE: AnsiColor.DEFAULT;
    			case WARN: AnsiColor.YELLOW;
    			case ERROR: AnsiColor.RED;
    			case FATAL: AnsiColor.RED;
    			case _: AnsiColor.DEFAULT;
    		}
    	}
    public static function getPrefix(severity: ErrorSeverity): String {
    		return switch (severity) {
    			case NONE: "";
    			// case WARN: "WARN ";
    			// case ERROR: "ERROR";
    			// case FATAL: "FATAL";
    			case null: "UNKNOWN";
    			case _: Type.enumConstructor(severity);
    		}
    	}
}
