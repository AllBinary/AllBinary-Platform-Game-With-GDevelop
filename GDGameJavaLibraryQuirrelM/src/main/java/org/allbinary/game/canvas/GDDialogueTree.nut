// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#allow-switch-statement

// Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
::GDDialogueTree <- class(::JObject) {
    static jclassname = "GDDialogueTree";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDDialogueTree"];
    branches = null;
    visited = null;
    flags = null;
    lines = null;
    choices = null;
    destinations = null;
    enabled = null;
    offsets = null;
    directives = null;
    commands = null;
    nextDirective = 0;
    kind = null;
    line = null;
    command = null;
    parameters = null;
    cursor = 0;
    visible = 0;
    selected = 0;
    changed = 0;
    called = 0;
    waitUntil = 0;

    function initFields_GDDialogueTree() {
        this.branches = ::HashMap().jinit_HashMap_0();
        this.visited = ::HashSet().jinit_HashSet_0();
        this.flags = ::HashMap().jinit_HashMap_0();
        this.lines = ::ArrayList().jinit_ArrayList_0();
        this.choices = ::ArrayList().jinit_ArrayList_0();
        this.destinations = ::ArrayList().jinit_ArrayList_0();
        this.enabled = ::ArrayList().jinit_ArrayList_0();
        this.offsets = ::ArrayList().jinit_ArrayList_0();
        this.directives = ::ArrayList().jinit_ArrayList_0();
        this.commands = ::HashMap().jinit_HashMap_0();
        ;
        this.kind = "";
        this.line = "";
        this.command = "";
        this.parameters = "";
        ;
        ;
        ;
        this.changed = ::jint(-1);
        this.called = ::jint(-1);
        ;
    }

    function jinit_GDDialogueTree_0() {
        if (::GDDialogueTree.jclinitstate[0] != 3) ::jclinit(::GDDialogueTree);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDDialogueTree();
        return this;
    }
    function staticGet_RESOURCES() {
        if (::GDDialogueTree.jclinitstate[0] != 3) {
            ::jclinit(::GDDialogueTree);
            if (!("GDDialogueTree.RESOURCES" in ::jstatic)) {
                ::jstatic["GDDialogueTree.RESOURCES"] <- null;
                ::jstatic["GDDialogueTree.RESOURCES"] <- ::HashMap().jinit_HashMap_0();
            }
        }
        return ::jstatic["GDDialogueTree.RESOURCES"];
    }
    function staticSet_RESOURCES(value) {
        if (::GDDialogueTree.jclinitstate[0] != 3) ::jclinit(::GDDialogueTree);
        ::jstatic["GDDialogueTree.RESOURCES"] <- value;
        return value;
    };
    function staticGet_HEX() {
        if (!("GDDialogueTree.HEX" in ::jstatic)) ::jstatic["GDDialogueTree.HEX"] <- "0123456789abcdef";
        return ::jstatic["GDDialogueTree.HEX"];
    }
    function staticSet_HEX(value) {
        if (::GDDialogueTree.jclinitstate[0] != 3) ::jclinit(::GDDialogueTree);
        ::jstatic["GDDialogueTree.HEX"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDDialogueTree, ["RESOURCES", "HEX"]);
    }
    

    function register_2(name, chunks) {
        if (::GDDialogueTree.jclinitstate[0] != 3) ::jclinit(::GDDialogueTree);
        local count = 0;
        foreach (chunk in ::jforeach(chunks)) {
            if ((((::jcall(chunk, "length_0") & 1)) != 0)) {
                throw ::IOException().jinit_IOException_1("Incomplete dialogue data");
            }
            count = ::jint(count + (::jcall(chunk, "length_0") / 2));
        }
        local bytes = ::jnewarray(count, 0);
        local index = 0;
        foreach (chunk in ::jforeach(chunks)) {
            for (local i = 0; (i < ::jcall(chunk, "length_0")); i += (i <= 2147483645 ? 2 : 2 - 4294967296)) {
                local high = ::jcall(::GDDialogueTree.staticGet_HEX(), "indexOf_1", ::jcall(chunk, "charAt_1", i));
                local low = ::jcall(::GDDialogueTree.staticGet_HEX(), "indexOf_1", ::jcall(chunk, "charAt_1", ::jint(i + 1)));
                if (((high < 0) || (low < 0))) {
                    throw ::IOException().jinit_IOException_1("Invalid dialogue data");
                }
                { let jix1 = index++; bytes[jix1] = ::jbyte((((::jint(high << (4 & 31))) | low))) };
            }
        }
        ::GDDialogueTree.staticGet_RESOURCES().put_2(name, ::jnewstring(bytes, "UTF-8"));
    }
    

    function load_1(file) {
        if (((((::jcall(file, "isEmpty_0") || ::jcall(file, "contains_1", "..")) || ::jcall(file, "contains_1", ":")) || ::jcall(file, "contains_1", "/")) || ::jcall(file, "contains_1", "\\"))) {
            throw ::IOException().jinit_IOException_1("Expected a local dialogue resource");
        }
        if (!::GDDialogueTree.staticGet_RESOURCES().containsKey_1(file)) {
            throw ::IOException().jinit_IOException_1(("Missing dialogue file " + file));
        }
        this.read_1(::GDDialogueTree.staticGet_RESOURCES().get_1(file));
    }
    

    function read_1(data) {
        local tree = ::JSONArray().jinit_JSONArray_1(data);
        this.branches.clear_0();
        this.kind = "";
        for (local i = 0; (i < ::jcall(tree, "length_0")); i++) {
            local node = tree.getJSONObject_1(i);
            this.branches.put_2(::jcall(node.getString_1("title"), "trim_0"), node.getString_1("body"));
        }
    }
    

    function condition_1(text) {
        local and = ::jcall(text, "indexOf_1", " and ");
        if ((and >= 0)) {
            return (this.condition_1(::jcall(text, "substring_2", 0, and)) && this.condition_1(::jcall(text, "substring_1", ::jint(and + 5))));
        }
        local eq = ::jcall(text, "indexOf_1", "==");
        local key = ::jcall(::jcall((((eq < 0) ? text : ::jcall(text, "substring_2", 0, eq))), "replace_2", "$", ""), "trim_0");
        local expected = ((eq < 0) || ::jcall("true", "equalsIgnoreCase_1", ::jcall(::jcall(text, "substring_1", ::jint(eq + 2)), "trim_0")));
        return (this.flags.getOrDefault_2(key, false) == expected);
    }
    

    function active_0() {
        return (::jcall(this.enabled, "isEmpty_0") || this.enabled.get_1(::jint(this.enabled.size_0() - 1)));
    }
    

    function start_2(title, frame) {
        this.kind = "";
        if (!this.branches.containsKey_1(title)) {
            return;
        }
        this.visited.add_1(title);
        this.lines.clear_0();
        this.enabled.clear_0();
        this.choices.clear_0();
        this.destinations.clear_0();
        this.cursor = 0;
        this.waitUntil = 0;
        this.line = "";
        this.visible = 0;
        local body = this.branches.get_1(title);
        for (local at = 0; (at < ::jcall(body, "length_0")); ) {
            local end = ::jcall(body, "indexOf_2", '\n', at);
            local line = ::jcall(::jcall(body, "substring_2", at, ((end < 0) ? ::jcall(body, "length_0") : end)), "trim_0");
            if (!::jcall(line, "isEmpty_0")) {
                this.lines.add_1(line);
            }
            at = ((end < 0) ? ::jcall(body, "length_0") : ::jint(end + 1));
        }
        this.next_1(frame);
    }
    

    function command_2(token, frame) {
        local space = ::jcall(token, "indexOf_1", ' ');
        local name = ((space < 0) ? token : ::jcall(token, "substring_2", 0, space));
        local arguments = ((space < 0) ? "" : ::jcall(::jcall(token, "substring_1", ::jint(space + 1)), "trim_0"));
        if (::jcall("if", "equals_1", name)) {
            this.enabled.add_1((this.active_0() && this.condition_1(arguments)));
        } else if ((::jcall("else", "equals_1", name) && !::jcall(this.enabled, "isEmpty_0"))) {
            local prior = this.enabled.remove_1(::jint(this.enabled.size_0() - 1));
            this.enabled.add_1((this.active_0() && !prior));
        } else if ((::jcall("endif", "equals_1", name) && !::jcall(this.enabled, "isEmpty_0"))) {
            this.enabled.remove_1(::jint(this.enabled.size_0() - 1));
        } else if (this.active_0()) {
            local separator = ::jcall(arguments, "indexOf_1", " to ");
            if ((::jcall("set", "equals_1", name) && (separator > 0))) {
                this.flags.put_2(::jcall(::jcall(::jcall(arguments, "substring_2", 0, separator), "replace_2", "$", ""), "trim_0"), ::Boolean.valueOf_1(::jcall(::jcall(arguments, "substring_1", ::jint(separator + 4)), "trim_0")));
            } else if (::jcall("wait", "equals_1", name)) {
                this.waitUntil = (::System.currentTimeMillis_0() + ::Integer.parseInt_1(arguments));
            } else {
                if ((this.called != frame)) {
                    this.commands.clear_0();
                }
                this.commands.put_2(name, arguments);
                this.command = name;
                this.parameters = arguments;
                this.called = frame;
            }
        }
    }
    

    function next_1(frame) {
        this.kind = "";
        this.choices.clear_0();
        this.destinations.clear_0();
        while ((this.cursor < this.lines.size_0())) {
            local value = this.lines.get_1((this.cursor++ == 2147483647 ? (this.cursor -= 4294967296) + 4294967295 : this.cursor - 1));
            while ((::jcall(value, "startsWith_1", "<<") && ::jcall(value, "contains_1", ">>"))) {
                local end = ::jcall(value, "indexOf_1", ">>");
                this.command_2(::jcall(::jcall(value, "substring_2", 2, end), "trim_0"), frame);
                value = ::jcall(::jcall(value, "substring_1", ::jint(end + 2)), "trim_0");
            }
            if ((!this.active_0() || ::jcall(value, "isEmpty_0"))) {
                continue;
            }
            local option = ::jcall(value, "indexOf_1", "[[");
            if ((option > 0)) {
                this.lines.add_2(this.cursor, ::jcall(value, "substring_1", option));
                value = ::jcall(::jcall(value, "substring_2", 0, option), "trim_0");
            }
            if ((::jcall(value, "startsWith_1", "[[") && ::jcall(value, "contains_1", "]]"))) {
                while ((::jcall(value, "startsWith_1", "[[") && ::jcall(value, "contains_1", "]]"))) {
                    local close = ::jcall(value, "indexOf_1", "]]");
                    local item = ::jcall(::jcall(value, "substring_2", 2, close), "trim_0");
                    local bar = ::jcall(item, "indexOf_1", '|');
                    this.choices.add_1(((bar < 0) ? item : ::jcall(::jcall(item, "substring_2", 0, bar), "trim_0")));
                    this.destinations.add_1(::jcall(::jcall(item, "substring_1", ::jint(bar + 1)), "trim_0"));
                    value = ::jcall(::jcall(value, "substring_1", ::jint(close + 2)), "trim_0");
                }
                if (((this.cursor < this.lines.size_0()) && ::jcall(this.lines.get_1(this.cursor), "startsWith_1", "[["))) {
                    continue;
                }
                this.kind = "options";
                this.selected = 0;
                this.changed = frame;
                return;
            }
            this.kind = "text";
            this.offsets.clear_0();
            this.directives.clear_0();
            this.nextDirective = 0;
            local content = ::StringBuilder().jinit_StringBuilder_0();
            local start = 0;
            while ((start < ::jcall(value, "length_0"))) {
                local open = ::jcall(value, "indexOf_2", "<<", start);
                local close = ((open < 0) ? ::jint(-1) : ::jcall(value, "indexOf_2", ">>", ::jint(open + 2)));
                if ((close < 0)) {
                    content.append_1(::jcall(value, "substring_1", start));
                    break;
                }
                content.append_1(::jcall(value, "substring_2", start, open));
                this.offsets.add_1(::jcall(content, "length_0"));
                this.directives.add_1(::jcall(::jcall(value, "substring_2", ::jint(open + 2), close), "trim_0"));
                start = ::jint(close + 2);
            }
            this.line = ::jcall(content, "toString_0");
            this.visible = 0;
            return;
        }
    }
    

    function optionCount_0() {
        return this.choices.size_0();
    }
    

    function option_1(index) {
        return (((index >= 0) && (index < this.choices.size_0())) ? this.choices.get_1(index) : "");
    }
    

    function expression_2(function_, argument) {
        switch (function_) {
        case "LineText":
                return this.line;
        case "ClippedLineText":
                return ::jcall(this.line, "substring_2", 0, this.visible);
        case "CommandParameter":
                if (::jcall("-1", "equals_1", argument)) {
                    return this.command;
                }
                local parts = ::jcall(this.parameters, "split_1", " ");
                local index = ::Integer.parseInt_1(argument);
                return (((index >= 0) && (index < parts.len())) ? parts[index] : "");
        case "VerticalOptionsList":
                local text = ::StringBuilder().jinit_StringBuilder_0();
                for (local i = 0; (i < this.choices.size_0()); i++) {
                    if ((i > 0)) {
                        text.append_1(('\n').tochar());
                    }
                    text.append_1(((i == this.selected) ? argument : " ")).append_1(this.choices.get_1(i));
                }
                return ::jcall(text, "toString_0");
        default:
                return "";
        }
    }
    

    function select_2(index, frame) {
        local count = this.choices.size_0();
        if ((count == 0)) {
            return;
        }
        local next = ((::jint(((index % count)) + count)) % count);
        if ((this.selected != next)) {
            this.selected = next;
            this.changed = frame;
        }
    }
    

    function runDirectives_1(frame) {
        while (((this.nextDirective < this.offsets.size_0()) && (this.offsets.get_1(this.nextDirective) <= this.visible))) {
            this.command_2(this.directives.get_1((this.nextDirective++ == 2147483647 ? (this.nextDirective -= 4294967296) + 4294967295 : this.nextDirective - 1)), frame);
        }
    }
    

    function saveState_0() {
        local data = ::JSONObject().jinit_JSONObject_0();
        local variables = ::JSONObject().jinit_JSONObject_0();
        local seen = ::JSONObject().jinit_JSONObject_0();
        foreach (name in ::jforeach(this.flags.keySet_0())) {
            variables.put_2(name, this.flags.get_1(name));
        }
        foreach (name in ::jforeach(this.visited)) {
            seen.put_2(name, true);
        }
        data.put_2("variables", variables);
        data.put_2("visited", seen);
        return ::jcall(data, "toString_0");
    }
    

    function loadState_1(value) {
        if (::jcall(value, "isEmpty_0")) {
            return;
        }
        local data = ::JSONObject().jinit_JSONObject_1(value);
        local variables = data.getJSONObject_1("variables");
        local seen = data.getJSONObject_1("visited");
        this.flags.clear_0();
        this.visited.clear_0();
        foreach (key in ::jforeach(variables.keysAsArray_0())) {
            this.flags.put_2(::jcall(key, "toString_0"), ::Boolean.valueOf_1(::jcall(variables.get_1(::jcall(key, "toString_0")), "toString_0")));
        }
        foreach (key in ::jforeach(seen.keysAsArray_0())) {
            if (::Boolean.parseBoolean_1(::jcall(seen.get_1(::jcall(key, "toString_0")), "toString_0"))) {
                this.visited.add_1(::jcall(key, "toString_0"));
            }
        }
    }
    

    function execute_3(instruction, type_, frame) {
        switch (type_) {
        case "KeyPressed":
                return instruction.state.held_1(instruction.p_1(1));
        case "KeyReleased":
                return instruction.state.justReleased_1(instruction.p_1(1));
        case "LoadDialogueFromJsonFile":
                this.load_1(instruction.p_1(1));
                break;
        case "StartDialogueFromBranch":
                this.start_2(instruction.text_1(instruction.p_1(0)), frame);
                break;
        case "IsDialogueRunning":
                return !::jcall(this.kind, "isEmpty_0");
        case "IsDialogueLineType":
                return ::jcall(this.kind, "equals_1", instruction.text_1(instruction.p_1(0)));
        case "IsCommandCalled":
                local requested = instruction.text_1(instruction.p_1(0));
                if (((this.called != frame) || !this.commands.containsKey_1(requested))) {
                    return false;
                }
                this.command = requested;
                this.parameters = this.commands.get_1(requested);
                return true;
        case "GoToNextLine":
                this.next_1(frame);
                break;
        case "HasClippedTextScrollingCompleted":
                return (this.visible >= ::jcall(this.line, "length_0"));
        case "CompleteClippedTextScrolling":
                this.visible = ::jcall(this.line, "length_0");
                this.runDirectives_1(frame);
                break;
        case "ScrollClippedText":
                if (((this.visible < ::jcall(this.line, "length_0")) && (::System.currentTimeMillis_0() >= this.waitUntil))) {
                    local first = ::jcall(this.line, "charAt_1", (this.visible++ == 2147483647 ? (this.visible -= 4294967296) + 4294967295 : this.visible - 1));
                    if ((((first >= 0xd800) && (first <= 0xdbff)) && (this.visible < ::jcall(this.line, "length_0")))) {
                        this.visible += (this.visible != 2147483647 ? 1 : -4294967295);
                    }
                    this.runDirectives_1(frame);
                }
                break;
        case "SelectPreviousOption":
                this.select_2(::jint(this.selected - 1), frame);
                break;
        case "SelectNextOption":
                this.select_2(::jint(this.selected + 1), frame);
                break;
        case "SelectOption":
                this.select_2(::jd2i(instruction.n_1(0)), frame);
                break;
        case "ConfirmSelectOption":
                if (!::jcall(this.destinations, "isEmpty_0")) {
                    this.start_2(this.destinations.get_1(this.selected), frame);
                }
                break;
        case "HasSelectedOptionChanged":
                return (frame == this.changed);
        case "WasBranchVisited":
                return ::jcall(this.visited, "contains_1", instruction.text_1(instruction.p_1(0)));
        case "SetBooleanVariable":
                this.flags.put_2(instruction.text_1(instruction.p_1(0)), ::Boolean.valueOf_1(instruction.p_1(1)));
                break;
        case "CompareDialogueStateBooleanVariable":
                return (this.flags.getOrDefault_2(instruction.text_1(instruction.p_1(0)), false) == ::Boolean.parseBoolean_1(instruction.p_1(1)));
        case "SaveState":
                instruction.variables.set_3(instruction.owner_1(instruction.p_1(0)), instruction.p_1(0), this.saveState_0());
                break;
        case "LoadState":
                local path = instruction.p_1(0);
                local owner = instruction.owner_1(path);
                if (instruction.variables.has_2(owner, path)) {
                    this.loadState_1(::jcall(instruction.variables.get_2(owner, path), "toString_0"));
                }
                break;
        case "ClearState":
                this.flags.clear_0();
                this.visited.clear_0();
                break;
        default:
                return false;
        }
        return true;
    }
}


