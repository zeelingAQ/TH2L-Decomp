package crowplexus.iris.utils;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Ansi {

    inline public static function attr(str: String, attr: AnsiTextAttribute): String
    		return ESC + (attr) + "m" + str;

    	/**
    	 * set the text background color
    	 *
    	 * <pre><code>
    	 * >>> Ansi.bg(RED) == "\x1B[41m"
    	 * </code></pre>
    	 */
    	inline public static function bg(str: String, color: AnsiColor): String
    		return ESC + "4" + color + "m" + str;

    	/**
    	 * Clears the screen and moves the cursor to the home position
    	 */
    	inline public static function clearScreen(): String
    		return ESC + "2Jm";

    	/**
    	 * Clear all characters from current position to the end of the line including the character at the current position
    	 */
    	inline public static function clearLine(): String
    		return ESC + "Km";

    	/**
    	 * set the text foreground color
    	 *
    	 * <pre><code>
    	 * >>> Ansi.fg(RED) == "\x1B[31m"
    	 * </code></pre>
    	 */
    	inline public static function fg(str: String, color: AnsiColor): String
    		return ESC + "38;5;" + color + "m" + str;

    	private static var colorSupported: Null<Bool> = null;

    	public static function stripColor(output: String): String {
    		#if sys
    		if (colorSupported == null) {
    			var term = Sys.getEnv("TERM");

    			if (term == "dumb") {
    				colorSupported = false;
    			} else {
    				if (colorSupported != true && term != null) {
    					colorSupported = ~/(?i)-256(color)?$/.match(term)
    						|| ~/(?i)^screen|^xterm|^vt100|^vt220|^rxvt|color|ansi|cygwin|linux/.match(term);
    				}

    				if (colorSupported != true) {
    					colorSupported = Sys.getEnv("TERM_PROGRAM") == "iTerm.app"
    						|| Sys.getEnv("TERM_PROGRAM") == "Apple_Terminal"
    						|| Sys.getEnv("COLORTERM") != null
    						|| Sys.getEnv("ANSICON") != null
    						|| Sys.getEnv("ConEmuANSI") != null
    						|| Sys.getEnv("WT_SESSION") != null;
    				}
    			}
    		}

    		if (colorSupported) {
    			return output;
    		}
    		#end
    		return ~/\x1b\[[^m]*m/g.replace(output, "");
    	}
    inline public static function bg(str: String, color: AnsiColor): String
    		return ESC + "4" + color + "m" + str;

    	/**
    	 * Clears the screen and moves the cursor to the home position
    	 */
    	inline public static function clearScreen(): String
    		return ESC + "2Jm";

    	/**
    	 * Clear all characters from current position to the end of the line including the character at the current position
    	 */
    	inline public static function clearLine(): String
    		return ESC + "Km";

    	/**
    	 * set the text foreground color
    	 *
    	 * <pre><code>
    	 * >>> Ansi.fg(RED) == "\x1B[31m"
    	 * </code></pre>
    	 */
    	inline public static function fg(str: String, color: AnsiColor): String
    		return ESC + "38;5;" + color + "m" + str;

    	private static var colorSupported: Null<Bool> = null;

    	public static function stripColor(output: String): String {
    		#if sys
    		if (colorSupported == null) {
    			var term = Sys.getEnv("TERM");

    			if (term == "dumb") {
    				colorSupported = false;
    			} else {
    				if (colorSupported != true && term != null) {
    					colorSupported = ~/(?i)-256(color)?$/.match(term)
    						|| ~/(?i)^screen|^xterm|^vt100|^vt220|^rxvt|color|ansi|cygwin|linux/.match(term);
    				}

    				if (colorSupported != true) {
    					colorSupported = Sys.getEnv("TERM_PROGRAM") == "iTerm.app"
    						|| Sys.getEnv("TERM_PROGRAM") == "Apple_Terminal"
    						|| Sys.getEnv("COLORTERM") != null
    						|| Sys.getEnv("ANSICON") != null
    						|| Sys.getEnv("ConEmuANSI") != null
    						|| Sys.getEnv("WT_SESSION") != null;
    				}
    			}
    		}

    		if (colorSupported) {
    			return output;
    		}
    		#end
    		return ~/\x1b\[[^m]*m/g.replace(output, "");
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO crowplexus.iris.utils.Ansi.boot");
    }
    inline public static function clearLine(): String
    		return ESC + "Km";

    	/**
    	 * set the text foreground color
    	 *
    	 * <pre><code>
    	 * >>> Ansi.fg(RED) == "\x1B[31m"
    	 * </code></pre>
    	 */
    	inline public static function fg(str: String, color: AnsiColor): String
    		return ESC + "38;5;" + color + "m" + str;

    	private static var colorSupported: Null<Bool> = null;

    	public static function stripColor(output: String): String {
    		#if sys
    		if (colorSupported == null) {
    			var term = Sys.getEnv("TERM");

    			if (term == "dumb") {
    				colorSupported = false;
    			} else {
    				if (colorSupported != true && term != null) {
    					colorSupported = ~/(?i)-256(color)?$/.match(term)
    						|| ~/(?i)^screen|^xterm|^vt100|^vt220|^rxvt|color|ansi|cygwin|linux/.match(term);
    				}

    				if (colorSupported != true) {
    					colorSupported = Sys.getEnv("TERM_PROGRAM") == "iTerm.app"
    						|| Sys.getEnv("TERM_PROGRAM") == "Apple_Terminal"
    						|| Sys.getEnv("COLORTERM") != null
    						|| Sys.getEnv("ANSICON") != null
    						|| Sys.getEnv("ConEmuANSI") != null
    						|| Sys.getEnv("WT_SESSION") != null;
    				}
    			}
    		}

    		if (colorSupported) {
    			return output;
    		}
    		#end
    		return ~/\x1b\[[^m]*m/g.replace(output, "");
    	}
    inline public static function clearScreen(): String
    		return ESC + "2Jm";

    	/**
    	 * Clear all characters from current position to the end of the line including the character at the current position
    	 */
    	inline public static function clearLine(): String
    		return ESC + "Km";

    	/**
    	 * set the text foreground color
    	 *
    	 * <pre><code>
    	 * >>> Ansi.fg(RED) == "\x1B[31m"
    	 * </code></pre>
    	 */
    	inline public static function fg(str: String, color: AnsiColor): String
    		return ESC + "38;5;" + color + "m" + str;

    	private static var colorSupported: Null<Bool> = null;

    	public static function stripColor(output: String): String {
    		#if sys
    		if (colorSupported == null) {
    			var term = Sys.getEnv("TERM");

    			if (term == "dumb") {
    				colorSupported = false;
    			} else {
    				if (colorSupported != true && term != null) {
    					colorSupported = ~/(?i)-256(color)?$/.match(term)
    						|| ~/(?i)^screen|^xterm|^vt100|^vt220|^rxvt|color|ansi|cygwin|linux/.match(term);
    				}

    				if (colorSupported != true) {
    					colorSupported = Sys.getEnv("TERM_PROGRAM") == "iTerm.app"
    						|| Sys.getEnv("TERM_PROGRAM") == "Apple_Terminal"
    						|| Sys.getEnv("COLORTERM") != null
    						|| Sys.getEnv("ANSICON") != null
    						|| Sys.getEnv("ConEmuANSI") != null
    						|| Sys.getEnv("WT_SESSION") != null;
    				}
    			}
    		}

    		if (colorSupported) {
    			return output;
    		}
    		#end
    		return ~/\x1b\[[^m]*m/g.replace(output, "");
    	}
    inline public static function fg(str: String, color: AnsiColor): String
    		return ESC + "38;5;" + color + "m" + str;

    	private static var colorSupported: Null<Bool> = null;

    	public static function stripColor(output: String): String {
    		#if sys
    		if (colorSupported == null) {
    			var term = Sys.getEnv("TERM");

    			if (term == "dumb") {
    				colorSupported = false;
    			} else {
    				if (colorSupported != true && term != null) {
    					colorSupported = ~/(?i)-256(color)?$/.match(term)
    						|| ~/(?i)^screen|^xterm|^vt100|^vt220|^rxvt|color|ansi|cygwin|linux/.match(term);
    				}

    				if (colorSupported != true) {
    					colorSupported = Sys.getEnv("TERM_PROGRAM") == "iTerm.app"
    						|| Sys.getEnv("TERM_PROGRAM") == "Apple_Terminal"
    						|| Sys.getEnv("COLORTERM") != null
    						|| Sys.getEnv("ANSICON") != null
    						|| Sys.getEnv("ConEmuANSI") != null
    						|| Sys.getEnv("WT_SESSION") != null;
    				}
    			}
    		}

    		if (colorSupported) {
    			return output;
    		}
    		#end
    		return ~/\x1b\[[^m]*m/g.replace(output, "");
    	}
    inline public static function reset(str: String): String
    		return str + ESC + "0m";

    	/**
    	 * sets the given text attribute
    	 */
    	inline public static function attr(str: String, attr: AnsiTextAttribute): String
    		return ESC + (attr) + "m" + str;

    	/**
    	 * set the text background color
    	 *
    	 * <pre><code>
    	 * >>> Ansi.bg(RED) == "\x1B[41m"
    	 * </code></pre>
    	 */
    	inline public static function bg(str: String, color: AnsiColor): String
    		return ESC + "4" + color + "m" + str;

    	/**
    	 * Clears the screen and moves the cursor to the home position
    	 */
    	inline public static function clearScreen(): String
    		return ESC + "2Jm";

    	/**
    	 * Clear all characters from current position to the end of the line including the character at the current position
    	 */
    	inline public static function clearLine(): String
    		return ESC + "Km";

    	/**
    	 * set the text foreground color
    	 *
    	 * <pre><code>
    	 * >>> Ansi.fg(RED) == "\x1B[31m"
    	 * </code></pre>
    	 */
    	inline public static function fg(str: String, color: AnsiColor): String
    		return ESC + "38;5;" + color + "m" + str;

    	private static var colorSupported: Null<Bool> = null;

    	public static function stripColor(output: String): String {
    		#if sys
    		if (colorSupported == null) {
    			var term = Sys.getEnv("TERM");

    			if (term == "dumb") {
    				colorSupported = false;
    			} else {
    				if (colorSupported != true && term != null) {
    					colorSupported = ~/(?i)-256(color)?$/.match(term)
    						|| ~/(?i)^screen|^xterm|^vt100|^vt220|^rxvt|color|ansi|cygwin|linux/.match(term);
    				}

    				if (colorSupported != true) {
    					colorSupported = Sys.getEnv("TERM_PROGRAM") == "iTerm.app"
    						|| Sys.getEnv("TERM_PROGRAM") == "Apple_Terminal"
    						|| Sys.getEnv("COLORTERM") != null
    						|| Sys.getEnv("ANSICON") != null
    						|| Sys.getEnv("ConEmuANSI") != null
    						|| Sys.getEnv("WT_SESSION") != null;
    				}
    			}
    		}

    		if (colorSupported) {
    			return output;
    		}
    		#end
    		return ~/\x1b\[[^m]*m/g.replace(output, "");
    	}
    public static function stripColor(output: String): String {
    		#if sys
    		if (colorSupported == null) {
    			var term = Sys.getEnv("TERM");

    			if (term == "dumb") {
    				colorSupported = false;
    			} else {
    				if (colorSupported != true && term != null) {
    					colorSupported = ~/(?i)-256(color)?$/.match(term)
    						|| ~/(?i)^screen|^xterm|^vt100|^vt220|^rxvt|color|ansi|cygwin|linux/.match(term);
    				}

    				if (colorSupported != true) {
    					colorSupported = Sys.getEnv("TERM_PROGRAM") == "iTerm.app"
    						|| Sys.getEnv("TERM_PROGRAM") == "Apple_Terminal"
    						|| Sys.getEnv("COLORTERM") != null
    						|| Sys.getEnv("ANSICON") != null
    						|| Sys.getEnv("ConEmuANSI") != null
    						|| Sys.getEnv("WT_SESSION") != null;
    				}
    			}
    		}

    		if (colorSupported) {
    			return output;
    		}
    		#end
    		return ~/\x1b\[[^m]*m/g.replace(output, "");
    	}
}
