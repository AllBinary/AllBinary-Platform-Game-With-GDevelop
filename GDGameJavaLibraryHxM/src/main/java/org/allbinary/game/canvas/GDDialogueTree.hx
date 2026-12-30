// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.io.IOException;
import jre.util.ArrayList;
import jre.util.HashMap;
import jre.util.HashSet;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
using StringTools;
using jre.lang.JavaStringMethods;

// Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDDialogueTree {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_RESOURCES = new HashMap<String, String>();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_RESOURCES : HashMap<String, String>;
    private static function get_RESOURCES() : HashMap<String, String> { ensureJavaStaticFields(); return jvalue_RESOURCES; }
    private static var RESOURCES(get, never) : HashMap<String, String>
    #else
    private static final RESOURCES : HashMap<String, String> = new HashMap<String, String>()
    #end
    ;
    private static final HEX : String = "0123456789abcdef";
    // throws IOException
    public static function register(name : String, chunks : haxe.ds.Vector<String>) : Void {
        var count : Int = 0;
        for (jforeachN65878 in jre.lang.JavaIterable.of(chunks)) {
            var chunk : String = jforeachN65878;
            if ((chunk.length & 1) != 0) {
                throw new IOException("Incomplete dialogue data");
            }
            count += Std.int(chunk.length / 2);
        }
        final bytes : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...count) 0]);
        var index : Int = 0;
        for (jforeachN66126 in jre.lang.JavaIterable.of(chunks)) {
            var chunk : String = jforeachN66126;
            {
                var i : Int = 0;
                while (i < chunk.length) {
                final high : Int = GDDialogueTree.HEX.indexOf(String.fromCharCode(chunk.charCodeAt(i)));
                final low : Int = GDDialogueTree.HEX.indexOf(String.fromCharCode(chunk.charCodeAt(i + 1)));
                if (high < 0 || low < 0) {
                    throw new IOException("Invalid dialogue data");
                }
                bytes[index++] = (((((high << 4) | low)) << 24) >> 24);
                    i += 2;
                }
            }
        }
        GDDialogueTree.RESOURCES.put(name, jre.lang.JavaString.fromBytes(bytes, "UTF-8"));
    }

    private final branches : HashMap<String, String> = new HashMap<String, String>();
    private final visited : HashSet<String> = new HashSet<String>();
    private final flags : HashMap<String, Null<Bool>> = new HashMap<String, Null<Bool>>();
    private final lines : ArrayList<String> = new ArrayList<String>();
    private final choices : ArrayList<String> = new ArrayList<String>();
    private final destinations : ArrayList<String> = new ArrayList<String>();
    private final enabled : ArrayList<Null<Bool>> = new ArrayList<Null<Bool>>();
    private final offsets : ArrayList<Null<Int>> = new ArrayList<Null<Int>>();
    private final directives : ArrayList<String> = new ArrayList<String>();
    private final commands : HashMap<String, String> = new HashMap<String, String>();
    private var nextDirective : Int = 0;
    private var kind : String = "";
    private var line : String = "";
    private var commandField : String = "";
    private var parameters : String = "";
    private var cursor : Int = 0;
    private var visible : Int = 0;
    private var selected : Int = 0;
    private var changed : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var called : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var waitUntil : haxe.Int64 = haxe.Int64.ofInt(0);
    // throws Exception
    public function load(file : String) : Void {
        if ((file.length == 0) || StringTools.contains(file, "..") || StringTools.contains(file, ":") || StringTools.contains(file, "/") || StringTools.contains(file, "\\")) {
            throw new IOException("Expected a local dialogue resource");
        }
        if (!GDDialogueTree.RESOURCES.containsKey(file)) {
            throw new IOException("Missing dialogue file " + file);
        }
        this.read(GDDialogueTree.RESOURCES.get(file));
    }

    // throws Exception
    public function read(data : String) : Void {
        final tree : JSONArray = new JSONArray(data);
        this.branches.clear();
        this.kind = "";
        for (i in 0...tree.length()) {
            final node : JSONObject = tree.getJSONObject(i);
            this.branches.put(StringTools.trim(node.getString("title")), node.getString("body"));
        }
    }

    private function condition(text : String) : Bool {
        final and : Int = text.indexOf(" and ");
        if (and >= 0) {
            return this.condition(text.substring(0, and)) && this.condition(text.substring(and + 5));
        }
        final eq : Int = text.indexOf("==");
        final key : String = StringTools.trim(((eq < 0 ? text : text.substring(0, eq))).replace("$", ""));
        final expected : Bool = eq < 0 || ("true".toLowerCase() == StringTools.trim(text.substring(eq + 2)).toLowerCase());
        return this.flags.getOrDefault(key, false) == expected;
    }

    private function active() : Bool {
        return this.enabled.isEmpty() || this.enabled.get(this.enabled.size() - 1);
    }

    public function start(title : String, frame : haxe.Int64) : Void {
        this.kind = "";
        if (!this.branches.containsKey(title)) {
            return;
        }
        this.visited.add(title);
        this.lines.clear();
        this.enabled.clear();
        this.choices.clear();
        this.destinations.clear();
        this.cursor = 0;
        this.waitUntil = 0;
        this.line = "";
        this.visible = 0;
        final body : String = this.branches.get(title);
        {
            var at : Int = 0;
            while (at < body.length) {
            final end : Int = body.indexOf(String.fromCharCode("\n".code), at);
            final line : String = StringTools.trim(body.substring(at, (end < 0 ? body.length : end)));
            if (!(line.length == 0)) {
                this.lines.add(line);
            }
            at = (end < 0 ? body.length : end + 1);
            }
        }
        this.next(frame);
    }

    private function command(token : String, frame : haxe.Int64) : Void {
        final space : Int = token.indexOf(String.fromCharCode(" ".code));
        final name : String = (space < 0 ? token : token.substring(0, space));
        final arguments : String = (space < 0 ? "" : StringTools.trim(token.substring(space + 1)));
        if (("if" == name)) {
            this.enabled.add(this.active() && this.condition(arguments));
        } else if (("else" == name) && !this.enabled.isEmpty()) {
            final prior : Bool = this.enabled.remove(this.enabled.size() - 1);
            this.enabled.add(this.active() && !prior);
        } else if (("endif" == name) && !this.enabled.isEmpty()) {
            this.enabled.remove(this.enabled.size() - 1);
        } else if (this.active()) {
            final separator : Int = arguments.indexOf(" to ");
            if (("set" == name) && separator > 0) {
                this.flags.put(StringTools.trim(StringTools.replace(arguments.substring(0, separator), "$", "")), jre.lang.Boolean.valueOf(StringTools.trim(arguments.substring(separator + 4))));
            } else if (("wait" == name)) {
                this.waitUntil = haxe.Int64.fromFloat(Date.now().getTime()) + jre.lang.Integer.parseInt(arguments);
            } else {
                if (this.called != frame) {
                    this.commands.clear();
                }
                this.commands.put(name, arguments);
                this.commandField = name;
                this.parameters = arguments;
                this.called = frame;
            }
        }
    }

    public function next(frame : haxe.Int64) : Void {
        this.kind = "";
        this.choices.clear();
        this.destinations.clear();
        while (this.cursor < this.lines.size()) {
            var value : String = this.lines.get(this.cursor++);
            while (StringTools.startsWith(value, "<<") && StringTools.contains(value, ">>")) {
                final end : Int = value.indexOf(">>");
                this.command(StringTools.trim(value.substring(2, end)), frame);
                value = StringTools.trim(value.substring(end + 2));
            }
            if (!this.active() || (value.length == 0)) {
                continue;
            }
            final option : Int = value.indexOf("[[");
            if (option > 0) {
                this.lines.add(this.cursor, value.substring(option));
                value = StringTools.trim(value.substring(0, option));
            }
            if (StringTools.startsWith(value, "[[") && StringTools.contains(value, "]]")) {
                while (StringTools.startsWith(value, "[[") && StringTools.contains(value, "]]")) {
                    final close : Int = value.indexOf("]]");
                    final item : String = StringTools.trim(value.substring(2, close));
                    final bar : Int = item.indexOf(String.fromCharCode("|".code));
                    this.choices.add((bar < 0 ? item : StringTools.trim(item.substring(0, bar))));
                    this.destinations.add(StringTools.trim(item.substring(bar + 1)));
                    value = StringTools.trim(value.substring(close + 2));
                }
                if (this.cursor < this.lines.size() && jre.lang.JavaString.startsWith(this.lines.get(this.cursor), "[[")) {
                    continue;
                }
                this.kind = "options";
                this.selected = 0;
                this.changed = frame;
                return;
            }
            this.kind = "text";
            this.offsets.clear();
            this.directives.clear();
            this.nextDirective = 0;
            final content : jre.lang.StringBuilder = new jre.lang.StringBuilder();
            var start : Int = 0;
            while (start < value.length) {
                final open : Int = value.indexOf("<<", start);
                final close : Int = (open < 0 ? -1 : value.indexOf(">>", open + 2));
                if (close < 0) {
                    content.append(value.substring(start));
                    break;
                }
                content.append(value.substring(start, open));
                this.offsets.add(content.length());
                this.directives.add(StringTools.trim(value.substring(open + 2, close)));
                start = close + 2;
            }
            this.line = Std.string(content);
            this.visible = 0;
            return;
        }
    }

    public function optionCount() : Int {
        return this.choices.size();
    }

    public function option(index : Int) : String {
        return (index >= 0 && index < this.choices.size() ? this.choices.get(index) : "");
    }

    public function expression(function_ : String, argument : String) : String {
        switch (function_) {
            case switchValue if (switchValue == "LineText"):
                return this.line;
            case switchValue if (switchValue == "ClippedLineText"):
                return this.line.substring(0, this.visible);
            case switchValue if (switchValue == "CommandParameter"):
                if (("-1" == argument)) {
                    return this.commandField;
                }
                final parts : haxe.ds.Vector<String> = jre.lang.JavaString.split(this.parameters, " ");
                final index : Int = jre.lang.Integer.parseInt(argument);
                return (index >= 0 && index < parts.length ? parts[index] : "");
            case switchValue if (switchValue == "VerticalOptionsList"):
                final text : jre.lang.StringBuilder = new jre.lang.StringBuilder();
                for (i in 0...this.choices.size()) {
                    if (i > 0) {
                        text.appendChar("\n".code);
                    }
                    text.append((i == this.selected ? argument : " ")).append(this.choices.get(i));
                }
                return Std.string(text);
            default:
                return "";
        }
    }

    private function select(index : Int, frame : haxe.Int64) : Void {
        final count : Int = this.choices.size();
        if (count == 0) {
            return;
        }
        final next : Int = jre.lang.JavaMath.irem(((jre.lang.JavaMath.irem(index, count)) + count), count);
        if (this.selected != next) {
            this.selected = next;
            this.changed = frame;
        }
    }

    private function runDirectives(frame : haxe.Int64) : Void {
        while (this.nextDirective < this.offsets.size() && this.offsets.get(this.nextDirective) <= this.visible) {
            this.command(this.directives.get(this.nextDirective++), frame);
        }
    }

    // throws Exception
    private function saveState() : String {
        final data : JSONObject = new JSONObject();
        final variables : JSONObject = new JSONObject();
        final seen : JSONObject = new JSONObject();
        for (jforeachN75174 in jre.lang.JavaIterable.of(this.flags.keySet())) {
            var name : String = jforeachN75174;
            variables.put(name, this.flags.get(name));
        }
        for (jforeachN75295 in jre.lang.JavaIterable.of(this.visited)) {
            var name : String = jforeachN75295;
            seen.put(name, true);
        }
        data.put("variables", variables);
        data.put("visited", seen);
        return Std.string(data);
    }

    // throws Exception
    private function loadState(value : String) : Void {
        if ((value.length == 0)) {
            return;
        }
        final data : JSONObject = new JSONObject(value);
        final variables : JSONObject = data.getJSONObject("variables");
        final seen : JSONObject = data.getJSONObject("visited");
        this.flags.clear();
        this.visited.clear();
        for (jforeachN75760 in jre.lang.JavaIterable.of(variables.keysAsArray())) {
            var key : Any = jforeachN75760;
            this.flags.put(Std.string(key), jre.lang.Boolean.valueOf(Std.string(variables.get(Std.string(key)))));
        }
        for (jforeachN75921 in jre.lang.JavaIterable.of(seen.keysAsArray())) {
            var key : Any = jforeachN75921;
            if ((Std.string(seen.get(Std.string(key))).toLowerCase() == "true")) {
                this.visited.add(Std.string(key));
            }
        }
    }

    // throws Exception
    public function execute(instruction : GDInstruction, type : String, frame : haxe.Int64) : Bool {
        switch (type) {
            case switchValue if (switchValue == "KeyPressed"):
                return instruction.state.held(instruction.p(1));
            case switchValue if (switchValue == "KeyReleased"):
                return instruction.state.justReleased(instruction.p(1));
            case switchValue if (switchValue == "LoadDialogueFromJsonFile"):
                this.load(instruction.p(1));
                
            case switchValue if (switchValue == "StartDialogueFromBranch"):
                this.start(instruction.text(instruction.p(0)), frame);
                
            case switchValue if (switchValue == "IsDialogueRunning"):
                return !(this.kind.length == 0);
            case switchValue if (switchValue == "IsDialogueLineType"):
                return (this.kind == instruction.text(instruction.p(0)));
            case switchValue if (switchValue == "IsCommandCalled"):
                final requested : String = instruction.text(instruction.p(0));
                if (this.called != frame || !this.commands.containsKey(requested)) {
                    return false;
                }
                this.commandField = requested;
                this.parameters = this.commands.get(requested);
                return true;
            case switchValue if (switchValue == "GoToNextLine"):
                this.next(frame);
                
            case switchValue if (switchValue == "HasClippedTextScrollingCompleted"):
                return this.visible >= this.line.length;
            case switchValue if (switchValue == "CompleteClippedTextScrolling"):
                this.visible = this.line.length;
                this.runDirectives(frame);
                
            case switchValue if (switchValue == "ScrollClippedText"):
                if (this.visible < this.line.length && haxe.Int64.fromFloat(Date.now().getTime()) >= this.waitUntil) {
                    final first : Int = this.line.charCodeAt(this.visible++);
                    if (first >= 0xd800 && first <= 0xdbff && this.visible < this.line.length) {
                        this.visible++;
                    }
                    this.runDirectives(frame);
                }
                
            case switchValue if (switchValue == "SelectPreviousOption"):
                this.select(this.selected - 1, frame);
                
            case switchValue if (switchValue == "SelectNextOption"):
                this.select(this.selected + 1, frame);
                
            case switchValue if (switchValue == "SelectOption"):
                this.select(jre.lang.JavaNumber.toInt(instruction.n(0)), frame);
                
            case switchValue if (switchValue == "ConfirmSelectOption"):
                if (!this.destinations.isEmpty()) {
                    this.start(this.destinations.get(this.selected), frame);
                }
                
            case switchValue if (switchValue == "HasSelectedOptionChanged"):
                return frame == this.changed;
            case switchValue if (switchValue == "WasBranchVisited"):
                return this.visited.contains(instruction.text(instruction.p(0)));
            case switchValue if (switchValue == "SetBooleanVariable"):
                this.flags.put(instruction.text(instruction.p(0)), jre.lang.Boolean.valueOf(instruction.p(1)));
                
            case switchValue if (switchValue == "CompareDialogueStateBooleanVariable"):
                return this.flags.getOrDefault(instruction.text(instruction.p(0)), false) == (instruction.p(1).toLowerCase() == "true");
            case switchValue if (switchValue == "SaveState"):
                instruction.variables.set(instruction.owner(instruction.p(0)), instruction.p(0), this.saveState());
                
            case switchValue if (switchValue == "LoadState"):
                final path : String = instruction.p(0);
                final owner : Any = instruction.owner(path);
                if (instruction.variables.has(owner, path)) {
                    this.loadState(Std.string(instruction.variables.get(owner, path)));
                }
                
            case switchValue if (switchValue == "ClearState"):
                this.flags.clear();
                this.visited.clear();
                
            default:
                return false;
        }
        return true;
    }

    public function new() {
    }
}

