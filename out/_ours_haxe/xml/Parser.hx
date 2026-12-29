package haxe.xml;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Parser {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO haxe.xml.Parser.boot");
    }
    static function doParse(str:NativeString, strict:Bool, p:Int = 0, ?parent:Xml):Int {
    		var xml:Xml = null;
    		var state = S.BEGIN;
    		var next = S.BEGIN;
    		var aname = null;
    		var start = 0;
    		var nsubs = 0;
    		var nbrackets = 0;
    		var c = str.fastCodeAt(p);
    		var buf:NativeString = '';
    		// need extra state because next is in use
    		var escapeNext = S.BEGIN;
    		var attrValQuote = -1;
    		inline function addChild(xml:Xml) {
    			parent.addChild(xml);
    			nsubs++;
    		}
    		while (!StringTools.isEof(c)) {
    			switch (state) {
    				case S.IGNORE_SPACES:
    					switch (c) {
    						case '\n'.code, '\r'.code, '\t'.code, ' '.code:
    						default:
    							state = next;
    							continue;
    					}
    				case S.BEGIN:
    					switch (c) {
    						case '<'.code:
    							state = S.IGNORE_SPACES;
    							next = S.BEGIN_NODE;
    						default:
    							start = p;
    							state = S.PCDATA;
    							continue;
    					}
    				case S.PCDATA:
    					if (c == '<'.code) {
    						buf = buf.addSub(str, start, p - start);
    						var child = Xml.createPCData(buf);
    						buf = '';
    						addChild(child);
    						state = S.IGNORE_SPACES;
    						next = S.BEGIN_NODE;
    					} else if (c == '&'.code) {
    						buf = buf.addSub(str, start, p - start);
    						state = S.ESCAPE;
    						escapeNext = S.PCDATA;
    						start = p + 1;
    					}
    				case S.CDATA:
    					if (c == ']'.code && str.fastCodeAt(p + 1) == ']'.code && str.fastCodeAt(p + 2) == '>'.code) {
    						var child = Xml.createCData(str.substr(start, p - start));
    						addChild(child);
    						p += 2;
    						state = S.BEGIN;
    					}
    				case S.BEGIN_NODE:
    					switch (c) {
    						case '!'.code:
    							if (str.fastCodeAt(p + 1) == '['.code) {
    								p += 2;
    								if (Global.strtoupper(str.substr(p, 6)) != "CDATA[")
    									throw new XmlParserException("Expected <![CDATA[", str, p);
    								p += 5;
    								state = S.CDATA;
    								start = p + 1;
    							} else if (str.fastCodeAt(p + 1) == 'D'.code || str.fastCodeAt(p + 1) == 'd'.code) {
    								if (Global.strtoupper(str.substr(p + 2, 6)) != "OCTYPE")
    									throw new XmlParserException("Expected <!DOCTYPE", str, p);
    								p += 8;
    								state = S.DOCTYPE;
    								start = p + 1;
    							} else if (str.fastCodeAt(p + 1) != '-'.code || str.fastCodeAt(p + 2) != '-'.code) throw new XmlParserException("Expected <!--",
    								str, p); else {
    								p += 2;
    								state = S.COMMENT;
    								start = p + 1;
    							}
    						case '?'.code:
    							state = S.HEADER;
    							start = p;
    						case '/'.code:
    							if (parent == null)
    								throw new XmlParserException("Expected node name", str, p);
    							start = p + 1;
    							state = S.IGNORE_SPACES;
    							next = S.CLOSE;
    						default:
    							state = S.TAG_NAME;
    							start = p;
    							continue;
    					}
    				case S.TAG_NAME:
    					if (!isValidChar(c)) {
    						if (p == start)
    							throw new XmlParserException("Expected node name", str, p);
    						xml = Xml.createElement(str.substr(start, p - start));
    						addChild(xml);
    						state = S.IGNORE_SPACES;
    						next = S.BODY;
    						continue;
    					}
    				case S.BODY:
    					switch (c) {
    						case '/'.code:
    							state = S.WAIT_END;
    						case '>'.code:
    							state = S.CHILDS;
    						default:
    							state = S.ATTRIB_NAME;
    							start = p;
    							continue;
    					}
    				case S.ATTRIB_NAME:
    					if (!isValidChar(c)) {
    						var tmp;
    						if (start == p)
    							throw new XmlParserException("Expected attribute name", str, p);
    						tmp = str.substr(start, p - start);
    						aname = tmp;
    						if (xml.exists(aname))
    							throw new XmlParserException("Duplicate attribute [" + aname + "]", str, p);
    						state = S.IGNORE_SPACES;
    						next = S.EQUALS;
    						continue;
    					}
    				case S.EQUALS:
    					switch (c) {
    						case '='.code:
    							state = S.IGNORE_SPACES;
    							next = S.ATTVAL_BEGIN;
    						default:
    							throw new XmlParserException("Expected =", str, p);
    					}
    				case S.ATTVAL_BEGIN:
    					switch (c) {
    						case '"'.code | '\''.code:
    							buf = '';
    							state = S.ATTRIB_VAL;
    							start = p + 1;
    							attrValQuote = c;
    						default:
    							throw new XmlParserException("Expected \"", str, p);
    					}
    				case S.ATTRIB_VAL:
    					switch (c) {
    						case '&'.code:
    							buf = buf.addSub(str, start, p - start);
    							state = S.ESCAPE;
    							escapeNext = S.ATTRIB_VAL;
    							start = p + 1;
    						case '>'.code | '<'.code if (strict):
    							// HTML allows these in attributes values
    							throw new XmlParserException("Invalid unescaped " + String.fromCharCode(c) + " in attribute value", str, p);
    						case _ if (c == attrValQuote):
    							buf = buf.addSub(str, start, p - start);
    							var val = buf;
    							buf = '';
    							xml.set(aname, val);
    							state = S.IGNORE_SPACES;
    							next = S.BODY;
    					}
    				case S.CHILDS:
    					p = doParse(str, strict, p, xml);
    					start = p;
    					state = S.BEGIN;
    				case S.WAIT_END:
    					switch (c) {
    						case '>'.code:
    							state = S.BEGIN;
    						default:
    							throw new XmlParserException("Expected >", str, p);
    					}
    				case S.WAIT_END_RET:
    					switch (c) {
    						case '>'.code:
    							if (nsubs == 0)
    								parent.addChild(Xml.createPCData(""));
    							return p;
    						default:
    							throw new XmlParserException("Expected >", str, p);
    					}
    				case S.CLOSE:
    					if (!isValidChar(c)) {
    						if (start == p)
    							throw new XmlParserException("Expected node name", str, p);
    static public function parse(str:String, strict = false) {
    		var doc = Xml.createDocument();
    		doParse(str, strict, 0, doc);
    		return doc;
    	}
}
