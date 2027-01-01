// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/java/util/HashSet.dart';
import 'package:allbinary/org/json/me/JSONArray.dart';
import 'package:allbinary/org/json/me/JSONObject.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstruction.dart';

// Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
class GDDialogueTree {
    static final HashMap RESOURCES = HashMap();
    static const String HEX = "0123456789abcdef";
    late HashMap branches;
    late HashSet visited;
    late HashMap flags;
    dynamic lines;
    late ArrayList choices;
    late ArrayList destinations;
    late ArrayList enabled;
    dynamic offsets;
    late ArrayList directives;
    late HashMap commands;
    int nextDirective = 0;
    late String kind;
    late String line;
    late String command_jfield;
    late String parameters;
    int cursor = 0;
    int visible = 0;
    int selected = 0;
    int changed = 0;
    int called = 0;
    int waitUntil = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDDialogueTree() {
    this.branches = HashMap();
    this.visited = HashSet();
    this.flags = HashMap();
    this.lines = ArrayList();
    this.choices = ArrayList();
    this.destinations = ArrayList();
    this.enabled = ArrayList();
    this.offsets = ArrayList();
    this.directives = ArrayList();
    this.commands = HashMap();
    this.nextDirective = 0;
    this.kind = "";
    this.line = "";
    this.command_jfield = "";
    this.parameters = "";
    this.cursor = 0;
    this.visible = 0;
    this.selected = 0;
    this.changed = -1;
    this.called = -1;
    this.waitUntil = 0;
    }

    GDDialogueTree() {
        this.initFieldsGDDialogueTree();
    }
    

    static void register(String name, List<String?> chunks) {
        int count = 0;
        for (String chunk in jiterate<String>(chunks)) {
            if ((chunk.length & 1) != 0) {
                throw JException('IOException', "Incomplete dialogue data");
            }
            count = jint(count + (chunk.length ~/ 2 as int));
        }
        final List<int> bytes = jTagJavaArray('BYTE', List<int>.filled(count, 0));
        int index = 0;
        for (String chunk in jiterate<String>(chunks)) {
            for (int i = 0; i < chunk.length; i = jint(i + 2)) {
                final int high = JString.indexOf(GDDialogueTree.HEX, chunk.codeUnitAt(i));
                final int low = JString.indexOf(GDDialogueTree.HEX, chunk.codeUnitAt(i + 1));
                if (high < 0 || low < 0) {
                    throw JException('IOException', "Invalid dialogue data");
                }
                bytes[index++] = jbyte(((high << 4) | low));
            }
        }
        GDDialogueTree.RESOURCES.put(name, JString.fromChars(bytes, "UTF-8"));
    }
    

    void load(dynamic file) {
        if (file.isEmpty || file.contains("..") || file.contains(":") || file.contains("/") || file.contains("\\")) {
            throw JException('IOException', "Expected a local dialogue resource");
        }
        if (!GDDialogueTree.RESOURCES.containsKey(file)) {
            throw JException('IOException', "Missing dialogue file " + jstr(file));
        }
        this.read(GDDialogueTree.RESOURCES.get(file));
    }
    

    void read(dynamic data) {
        final JSONArray tree = JSONArray.with1_2(data);
        this.branches.clear();
        this.kind = "";
        for (int i = 0; i < tree.length(); i++) {
            final JSONObject node = tree.getJSONObject(i);
            this.branches.put(node.getString("title").trim(), node.getString("body"));
        }
    }
    

    bool condition(String text) {
        final int and = JString.indexOf(text, " and ");
        if (and >= 0) {
            return this.condition(text.substring(0, and)) && this.condition(text.substring(jint(and + 5)));
        }
        final int eq = JString.indexOf(text, "==");
        final String key = JString.replace(((eq < 0 ? text : text.substring(0, eq))), "\$", "").trim();
        final bool expected = eq < 0 || ("true".toLowerCase() == text.substring(jint(eq + 2)).trim().toLowerCase());
        return this.flags.getOrDefault(key, false) == expected;
    }
    

    bool active() {
        return this.enabled.isEmpty() || this.enabled.get(this.enabled.size() - 1);
    }
    

    void start(dynamic title, int frame) {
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
        final String body = this.branches.get(title);
        for (int at = 0; at < body.length; ) {
            final int end = JString.indexOf(body, 10, at);
            final String line = body.substring(at, (end < 0 ? body.length : end)).trim();
            if (!line.isEmpty) {
                this.lines.add(line);
            }
            at = (end < 0 ? body.length : jint(end + 1));
        }
        this.next(frame);
    }
    

    void command(dynamic token, int frame) {
        final int space = JString.indexOf(token, 32);
        final String name = (space < 0 ? token : token.substring(0, space));
        final String arguments = (space < 0 ? "" : token.substring(jint(space + 1)).trim());
        if (("if" == name)) {
            this.enabled.add(this.active() && this.condition(arguments));
        } else if (("else" == name) && !this.enabled.isEmpty()) {
            final bool prior = this.enabled.removeIndex(this.enabled.size() - 1);
            this.enabled.add(this.active() && !prior);
        } else if (("endif" == name) && !this.enabled.isEmpty()) {
            this.enabled.removeIndex(this.enabled.size() - 1);
        } else if (this.active()) {
            final int separator = JString.indexOf(arguments, " to ");
            if (("set" == name) && separator > 0) {
                this.flags.put(JString.replace(arguments.substring(0, separator), "\$", "").trim(), Boolean.parseBoolean(arguments.substring(jint(separator + 4)).trim()));
            } else if (("wait" == name)) {
                this.waitUntil = JSystem.currentTimeMillis() + (Integer.parseInt(arguments) as int);
            } else {
                if (this.called != frame) {
                    this.commands.clear();
                }
                this.commands.put(name, arguments);
                this.command_jfield = name;
                this.parameters = arguments;
                this.called = frame;
            }
        }
    }
    

    void next(int frame) {
        this.kind = "";
        this.choices.clear();
        this.destinations.clear();
        while (this.cursor < this.lines.size()) {
            String value = this.lines.get(jold(this.cursor, this.cursor = jint(this.cursor + 1)));
            while (value.startsWith("<<") && value.contains(">>")) {
                final int end = JString.indexOf(value, ">>");
                this.command(value.substring(2, end).trim(), frame);
                value = value.substring(jint(end + 2)).trim();
            }
            if (!this.active() || value.isEmpty) {
                continue;
            }
            final int option = JString.indexOf(value, "[[");
            if (option > 0) {
                this.lines.add(this.cursor, value.substring(option));
                value = value.substring(0, option).trim();
            }
            if (value.startsWith("[[") && value.contains("]]")) {
                while (value.startsWith("[[") && value.contains("]]")) {
                    final int close = JString.indexOf(value, "]]");
                    final String item = value.substring(2, close).trim();
                    final int bar = JString.indexOf(item, 124);
                    this.choices.add((bar < 0 ? item : item.substring(0, bar).trim()));
                    this.destinations.add(item.substring(jint(bar + 1)).trim());
                    value = value.substring(jint(close + 2)).trim();
                }
                if (this.cursor < this.lines.size() && this.lines.get(this.cursor).startsWith("[[")) {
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
            final StringBuilder content = StringBuilder();
            int start = 0;
            while (start < value.length) {
                final int open = JString.indexOf(value, "<<", start);
                final int close = (open < 0 ? -1 : JString.indexOf(value, ">>", jint(open + 2)));
                if (close < 0) {
                    content.append(value.substring(start));
                    break;
                }
                content.append(value.substring(start, open));
                this.offsets.add(content.length());
                this.directives.add(value.substring(jint(open + 2), close).trim());
                start = jint(close + 2);
            }
            this.line = content.toString();
            this.visible = 0;
            return;
        }
    }
    

    int optionCount() {
        return this.choices.size();
    }
    

    String option(int index) {
        return (index >= 0 && index < this.choices.size() ? this.choices.get(index) : "");
    }
    

    String expression(String function, dynamic argument) {
        switch (function) {
            case "LineText":
                return this.line;
            case "ClippedLineText":
                return this.line.substring(0, this.visible);
            case "CommandParameter":
                if (("-1" == argument)) {
                    return this.command_jfield;
                }
                final List<String?> parts = JString.split(this.parameters, " ");
                final int index = Integer.parseInt(argument);
                return (index >= 0 && index < parts.length ? (parts[index] as dynamic) : "");
            case "VerticalOptionsList":
                final StringBuilder text = StringBuilder();
                for (int i = 0; i < this.choices.size(); i++) {
                    if (i > 0) {
                        text.appendChar(10);
                    }
                    text.append((i == this.selected ? argument : " ")).append(this.choices.get(i));
                }
                return text.toString();
            default:
                return "";
        }
    }
    

    void select(int index, int frame) {
        final int count = this.choices.size();
        if (count == 0) {
            return;
        }
        final int next = (jint((((index).remainder(count)) + count))).remainder(count);
        if (this.selected != next) {
            this.selected = next;
            this.changed = frame;
        }
    }
    

    void runDirectives(int frame) {
        while (this.nextDirective < this.offsets.size() && this.offsets.get(this.nextDirective) <= this.visible) {
            this.command(this.directives.get(jold(this.nextDirective, this.nextDirective = jint(this.nextDirective + 1))), frame);
        }
    }
    

    String saveState() {
        final JSONObject data = JSONObject();
        final JSONObject variables = JSONObject();
        final JSONObject seen = JSONObject();
        for (String name in jiterate<String>(this.flags.keySet())) {
            variables.put(name, this.flags.get(name));
        }
        for (String name in jiterate<String>(this.visited)) {
            seen.put(name, true);
        }
        data.put("variables", variables);
        data.put("visited", seen);
        return jToString(data);
    }
    

    void loadState(dynamic value) {
        if (value.isEmpty) {
            return;
        }
        final JSONObject data = JSONObject.with1_3(value);
        final JSONObject variables = data.getJSONObject("variables");
        final JSONObject seen = data.getJSONObject("visited");
        this.flags.clear();
        this.visited.clear();
        for (Object key in jiterate<Object>(variables.keysAsArray())) {
            this.flags.put(jToString(key), Boolean.parseBoolean(jToString(variables.get(jToString(key)))));
        }
        for (Object key in jiterate<Object>(seen.keysAsArray())) {
            if (Boolean.parseBoolean(jToString(seen.get(jToString(key))))) {
                this.visited.add(jToString(key));
            }
        }
    }
    

    bool execute(GDInstruction instruction, String type, int frame) {
        switch (type) {
            case "KeyPressed":
                return instruction.state.held(instruction.p(1));
            case "KeyReleased":
                return instruction.state.justReleased(instruction.p(1));
            case "LoadDialogueFromJsonFile":
                this.load(instruction.p(1));
                break;
            case "StartDialogueFromBranch":
                this.start(instruction.text(instruction.p(0)), frame);
                break;
            case "IsDialogueRunning":
                return !this.kind.isEmpty;
            case "IsDialogueLineType":
                return (this.kind == instruction.text(instruction.p(0)));
            case "IsCommandCalled":
                final String requested = instruction.text(instruction.p(0));
                if (this.called != frame || !this.commands.containsKey(requested)) {
                    return false;
                }
                this.command_jfield = requested;
                this.parameters = this.commands.get(requested);
                return true;
            case "GoToNextLine":
                this.next(frame);
                break;
            case "HasClippedTextScrollingCompleted":
                return this.visible >= this.line.length;
            case "CompleteClippedTextScrolling":
                this.visible = this.line.length;
                this.runDirectives(frame);
                break;
            case "ScrollClippedText":
                if (this.visible < this.line.length && JSystem.currentTimeMillis() >= this.waitUntil) {
                    final int first = this.line.codeUnitAt(jold(this.visible, this.visible = jint(this.visible + 1)));
                    if (first >= 0xd800 && first <= 0xdbff && this.visible < this.line.length) {
                        this.visible = jint(this.visible + 1);
                    }
                    this.runDirectives(frame);
                }
                break;
            case "SelectPreviousOption":
                this.select(jint(this.selected - 1), frame);
                break;
            case "SelectNextOption":
                this.select(jint(this.selected + 1), frame);
                break;
            case "SelectOption":
                this.select(JMath.toInt32(instruction.n(0)), frame);
                break;
            case "ConfirmSelectOption":
                if (!this.destinations.isEmpty()) {
                    this.start(this.destinations.get(this.selected), frame);
                }
                break;
            case "HasSelectedOptionChanged":
                return frame == this.changed;
            case "WasBranchVisited":
                return this.visited.contains(instruction.text(instruction.p(0)));
            case "SetBooleanVariable":
                this.flags.put(instruction.text(instruction.p(0)), Boolean.parseBoolean(instruction.p(1)));
                break;
            case "CompareDialogueStateBooleanVariable":
                return this.flags.getOrDefault(instruction.text(instruction.p(0)), false) == Boolean.parseBoolean(instruction.p(1));
            case "SaveState":
                instruction.variables.set(instruction.owner(instruction.p(0)), instruction.p(0), this.saveState());
                break;
            case "LoadState":
                final String path = instruction.p(0);
                final dynamic owner = instruction.owner(path);
                if (instruction.variables.has(owner, path)) {
                    this.loadState(jToString(instruction.variables.get(owner, path)));
                }
                break;
            case "ClearState":
                this.flags.clear();
                this.visited.clear();
                break;
            default:
                return false;
        }
        return true;
    }
}

