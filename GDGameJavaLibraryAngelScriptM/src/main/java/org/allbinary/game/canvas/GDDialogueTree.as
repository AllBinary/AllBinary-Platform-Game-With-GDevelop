// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
class GDDialogueTree : JObjectBase
{
    HashMap@ branches_GDDialogueTree;
    HashSet@ visited_GDDialogueTree;
    HashMap@ flags_GDDialogueTree;
    ArrayList@ lines_GDDialogueTree;
    ArrayList@ choices_GDDialogueTree;
    ArrayList@ destinations_GDDialogueTree;
    ArrayList@ enabled_GDDialogueTree;
    ArrayList@ offsets_GDDialogueTree;
    ArrayList@ directives_GDDialogueTree;
    HashMap@ commands_GDDialogueTree;
    int nextDirective_GDDialogueTree;
    string kind_GDDialogueTree;
    string line_GDDialogueTree;
    string command_GDDialogueTree;
    string parameters_GDDialogueTree;
    int cursor_GDDialogueTree;
    int visible_GDDialogueTree;
    int selected_GDDialogueTree;
    int64 changed_GDDialogueTree;
    int64 called_GDDialogueTree;
    int64 waitUntil_GDDialogueTree;

    // Java field initializers run after the super constructor
    void jfields_GDDialogueTree()
    {
    @this.branches_GDDialogueTree = HashMap().jinit_HashMap();
    @this.visited_GDDialogueTree = HashSet().jinit_HashSet();
    @this.flags_GDDialogueTree = HashMap().jinit_HashMap();
    @this.lines_GDDialogueTree = ArrayList().jinit_ArrayList();
    @this.choices_GDDialogueTree = ArrayList().jinit_ArrayList();
    @this.destinations_GDDialogueTree = ArrayList().jinit_ArrayList();
    @this.enabled_GDDialogueTree = ArrayList().jinit_ArrayList();
    @this.offsets_GDDialogueTree = ArrayList().jinit_ArrayList();
    @this.directives_GDDialogueTree = ArrayList().jinit_ArrayList();
    @this.commands_GDDialogueTree = HashMap().jinit_HashMap();
    
    this.kind_GDDialogueTree = "";
    this.line_GDDialogueTree = "";
    this.command_GDDialogueTree = "";
    this.parameters_GDDialogueTree = "";
    
    
    
    this.changed_GDDialogueTree = int64(-1);
    this.called_GDDialogueTree = int64(-1);
    
    }

    GDDialogueTree@ jinit_GDDialogueTree()
    {
        this.jfields_GDDialogueTree();
        return this;
    }
    

    void load(string file)
    {
        if (file.isEmpty() || String::contains(file, "..") || String::contains(file, ":") || String::contains(file, "/") || String::contains(file, "\\")) {
            jthrow(IOException().jinit_IOException("Expected a local dialogue resource"));
        }
        if (!GDDialogueTree::RESOURCES.containsKey(jbox(file))) {
            jthrow(IOException().jinit_IOException("Missing dialogue file " + file));
        }
        this.read(jstringOf(GDDialogueTree::RESOURCES.get(jbox(file))));
    }
    

    void read(string data)
    {
        JSONArray@ tree = JSONArray().jinit_JSONArray(data);
        this.branches_GDDialogueTree.clear();
        this.kind_GDDialogueTree = "";
        for (int i = 0; i < tree.length(); i++) {
            JSONObject@ node = tree.getJSONObject(i);
            auto jo1 = this.branches_GDDialogueTree; auto jo2 = jbox(String::trim(node.getString("title"))); jo1.put(jo2, jbox(node.getString("body")));
        }
    }
    

    bool condition(string text)
    {
        int and_ = String::indexOf(text, " and ");
        if (and_ >= 0) {
            return this.condition(String::substring(text, 0, and_)) && this.condition(String::substring(text, and_ + 5));
        }
        int eq = String::indexOf(text, "==");
        string key = String::trim(String::replace(((eq < 0 ? text : String::substring(text, 0, eq))), "$", ""));
        bool expected = eq < 0 || String::equalsIgnoreCase("true", String::trim(String::substring(text, eq + 2)));
        auto jo3 = this.flags_GDDialogueTree; return (cast<JBoolean>(jo3.getOrDefault(jbox(key), Boolean::valueOf(false)))).booleanValue() == expected;
    }
    

    bool active()
    {
        return this.enabled_GDDialogueTree.isEmpty() || (cast<JBoolean>(this.enabled_GDDialogueTree.get(this.enabled_GDDialogueTree.size() - 1))).booleanValue();
    }
    

    void start(string title, int64 frame)
    {
        this.kind_GDDialogueTree = "";
        if (!this.branches_GDDialogueTree.containsKey(jbox(title))) {
            return;
        }
        this.visited_GDDialogueTree.add(jbox(title));
        this.lines_GDDialogueTree.clear();
        this.enabled_GDDialogueTree.clear();
        this.choices_GDDialogueTree.clear();
        this.destinations_GDDialogueTree.clear();
        this.cursor_GDDialogueTree = 0;
        this.waitUntil_GDDialogueTree = 0;
        this.line_GDDialogueTree = "";
        this.visible_GDDialogueTree = 0;
        string body = jstringOf(this.branches_GDDialogueTree.get(jbox(title)));
        for (int at = 0; at < int(body.length()); ) {
            int end = String::indexOf(body, uint16('\n'), at);
            string line = String::trim(String::substring(body, at, (end < 0 ? int(body.length()) : end)));
            if (!line.isEmpty()) {
                this.lines_GDDialogueTree.add(jbox(line));
            }
            at = (end < 0 ? int(body.length()) : end + 1);
        }
        this.next(frame);
    }
    

    void command(string token, int64 frame)
    {
        int space = String::indexOf(token, uint16(' '));
        string name = (space < 0 ? token : String::substring(token, 0, space));
        string arguments = (space < 0 ? "" : String::trim(String::substring(token, space + 1)));
        if (("if" == name)) {
            auto jo4 = this.enabled_GDDialogueTree; jo4.add(Boolean::valueOf(this.active() && this.condition(arguments)));
        } else if (("else" == name) && !this.enabled_GDDialogueTree.isEmpty()) {
            bool prior = (cast<JBoolean>(this.enabled_GDDialogueTree.remove(this.enabled_GDDialogueTree.size() - 1))).booleanValue();
            auto jo5 = this.enabled_GDDialogueTree; jo5.add(Boolean::valueOf(this.active() && !prior));
        } else if (("endif" == name) && !this.enabled_GDDialogueTree.isEmpty()) {
            this.enabled_GDDialogueTree.remove(this.enabled_GDDialogueTree.size() - 1);
        } else if (this.active()) {
            int separator = String::indexOf(arguments, " to ");
            if (("set" == name) && separator > 0) {
                auto jo6 = this.flags_GDDialogueTree; auto jo7 = jbox(String::trim(String::replace(String::substring(arguments, 0, separator), "$", ""))); jo6.put(jo7, Boolean::valueOf(String::trim(String::substring(arguments, separator + 4))));
            } else if (("wait" == name)) {
                this.waitUntil_GDDialogueTree = System::currentTimeMillis() + int64(Integer::parseInt(arguments));
            } else {
                if (this.called_GDDialogueTree != frame) {
                    this.commands_GDDialogueTree.clear();
                }
                this.commands_GDDialogueTree.put(jbox(name), jbox(arguments));
                this.command_GDDialogueTree = name;
                this.parameters_GDDialogueTree = arguments;
                this.called_GDDialogueTree = frame;
            }
        }
    }
    

    void next(int64 frame)
    {
        this.kind_GDDialogueTree = "";
        this.choices_GDDialogueTree.clear();
        this.destinations_GDDialogueTree.clear();
        while (this.cursor_GDDialogueTree < this.lines_GDDialogueTree.size()) {
            string value = jstringOf(this.lines_GDDialogueTree.get(this.cursor_GDDialogueTree++));
            while (String::startsWith(value, "<<") && String::contains(value, ">>")) {
                int end = String::indexOf(value, ">>");
                this.command(String::trim(String::substring(value, 2, end)), frame);
                value = String::trim(String::substring(value, end + 2));
            }
            if (!this.active() || value.isEmpty()) {
                continue;
            }
            int option = String::indexOf(value, "[[");
            if (option > 0) {
                this.lines_GDDialogueTree.add(this.cursor_GDDialogueTree, jbox(String::substring(value, option)));
                value = String::trim(String::substring(value, 0, option));
            }
            if (String::startsWith(value, "[[") && String::contains(value, "]]")) {
                while (String::startsWith(value, "[[") && String::contains(value, "]]")) {
                    int close = String::indexOf(value, "]]");
                    string item = String::trim(String::substring(value, 2, close));
                    int bar = String::indexOf(item, uint16('|'));
                    this.choices_GDDialogueTree.add(jbox((bar < 0 ? item : String::trim(String::substring(item, 0, bar)))));
                    this.destinations_GDDialogueTree.add(jbox(String::trim(String::substring(item, bar + 1))));
                    value = String::trim(String::substring(value, close + 2));
                }
                if (this.cursor_GDDialogueTree < this.lines_GDDialogueTree.size() && String::startsWith((jstringOf(this.lines_GDDialogueTree.get(this.cursor_GDDialogueTree))), "[[")) {
                    continue;
                }
                this.kind_GDDialogueTree = "options";
                this.selected_GDDialogueTree = 0;
                this.changed_GDDialogueTree = frame;
                return;
            }
            this.kind_GDDialogueTree = "text";
            this.offsets_GDDialogueTree.clear();
            this.directives_GDDialogueTree.clear();
            this.nextDirective_GDDialogueTree = 0;
            StringBuilder@ content = StringBuilder().jinit_StringBuilder();
            int start = 0;
            while (start < int(value.length())) {
                int open = String::indexOf(value, "<<", start);
                int close = (open < 0 ? -1 : String::indexOf(value, ">>", open + 2));
                if (close < 0) {
                    content.append(String::substring(value, start));
                    break;
                }
                content.append(String::substring(value, start, open));
                this.offsets_GDDialogueTree.add(Integer::valueOf(content.length()));
                this.directives_GDDialogueTree.add(jbox(String::trim(String::substring(value, open + 2, close))));
                start = close + 2;
            }
            this.line_GDDialogueTree = content.toString();
            this.visible_GDDialogueTree = 0;
            return;
        }
    }
    

    int optionCount()
    {
        return this.choices_GDDialogueTree.size();
    }
    

    string option(int index)
    {
        return (index >= 0 && index < this.choices_GDDialogueTree.size() ? (jstringOf(this.choices_GDDialogueTree.get(index))) : "");
    }
    

    string expression(string function, string argument)
    {
        { string jswitch0 = function; int jcase0 = -1;
        if (jswitch0 == "LineText") { jcase0 = 0; } else if (jswitch0 == "ClippedLineText") { jcase0 = 1; } else if (jswitch0 == "CommandParameter") { jcase0 = 2; } else if (jswitch0 == "VerticalOptionsList") { jcase0 = 3; }
        switch (jcase0) {
        case 0:
                return this.line_GDDialogueTree;
        case 1:
                return String::substring(this.line_GDDialogueTree, 0, this.visible_GDDialogueTree);
        case 2: {
                if (("-1" == argument)) {
                    return this.command_GDDialogueTree;
                }
                string[]@ parts = String::split(this.parameters_GDDialogueTree, " ");
                int index = Integer::parseInt(argument);
                return (index >= 0 && index < int(parts.length()) ? parts[index] : "");
            }
        case 3: {
                StringBuilder@ text = StringBuilder().jinit_StringBuilder();
                for (int i = 0; i < this.choices_GDDialogueTree.size(); i++) {
                    if (i > 0) {
                        text.append(uint16('\n'));
                    }
                    auto jo8 = text.append((i == this.selected_GDDialogueTree ? argument : " ")); jo8.append(jstringOf(this.choices_GDDialogueTree.get(i)));
                }
                return text.toString();
            }
        default:
                return "";
        } }
        return "";
    }
    

    void select(int index, int64 frame)
    {
        int count = this.choices_GDDialogueTree.size();
        if (count == 0) {
            return;
        }
        int next = (count == -1 ? jrem(count, (((count == -1 ? jrem(count, index) : index % count)) + count)) : (((count == -1 ? jrem(count, index) : index % count)) + count) % count);
        if (this.selected_GDDialogueTree != next) {
            this.selected_GDDialogueTree = next;
            this.changed_GDDialogueTree = frame;
        }
    }
    

    void runDirectives(int64 frame)
    {
        while (this.nextDirective_GDDialogueTree < this.offsets_GDDialogueTree.size() && (cast<JInteger>(this.offsets_GDDialogueTree.get(this.nextDirective_GDDialogueTree))).intValue() <= this.visible_GDDialogueTree) {
            this.command(jstringOf(this.directives_GDDialogueTree.get(this.nextDirective_GDDialogueTree++)), frame);
        }
    }
    

    string saveState()
    {
        JSONObject@ data = JSONObject().jinit_JSONObject();
        JSONObject@ variables = JSONObject().jinit_JSONObject();
        JSONObject@ seen = JSONObject().jinit_JSONObject();
        { Iterator@ jeach2 = this.flags_GDDialogueTree.keySet().iterator(); while (jeach2.hasNext()) {
            string name = jstringOf(jeach2.next());
            variables.put(name, cast<JBoolean>(this.flags_GDDialogueTree.get(jbox(name))));
        } }
        { Iterator@ jeach3 = this.visited_GDDialogueTree.iterator(); while (jeach3.hasNext()) {
            string name = jstringOf(jeach3.next());
            seen.put(name, true);
        } }
        data.put("variables", variables);
        data.put("visited", seen);
        return data.toString();
    }
    

    void loadState(string value)
    {
        if (value.isEmpty()) {
            return;
        }
        JSONObject@ data = JSONObject().jinit_JSONObject(value);
        JSONObject@ variables = data.getJSONObject("variables");
        JSONObject@ seen = data.getJSONObject("visited");
        this.flags_GDDialogueTree.clear();
        this.visited_GDDialogueTree.clear();
        { auto@ jeach4 = variables.keysAsArray(); for (uint jindex4 = 0; jindex4 < jeach4.length(); jindex4++) {
            JObject@ key = jeach4[jindex4];
            auto jo9 = this.flags_GDDialogueTree; auto jo10 = jbox(key.toString()); jo9.put(jo10, Boolean::valueOf(variables.get(key.toString()).toString()));
        } }
        { auto@ jeach5 = seen.keysAsArray(); for (uint jindex5 = 0; jindex5 < jeach5.length(); jindex5++) {
            JObject@ key = jeach5[jindex5];
            if (Boolean::parseBoolean(seen.get(key.toString()).toString())) {
                this.visited_GDDialogueTree.add(jbox(key.toString()));
            }
        } }
    }
    

    bool execute(GDInstruction@ instruction, string type, int64 frame)
    {
        { string jswitch1 = type; int jcase1 = -1;
        switch (int(jswitch1.length())) {
        case 10: if (jswitch1 == "KeyPressed") { jcase1 = 0; } else if (jswitch1 == "ClearState") { jcase1 = 21; } break;
        case 11: if (jswitch1 == "KeyReleased") { jcase1 = 1; } break;
        case 24: if (jswitch1 == "LoadDialogueFromJsonFile") { jcase1 = 2; } else if (jswitch1 == "HasSelectedOptionChanged") { jcase1 = 15; } break;
        case 23: if (jswitch1 == "StartDialogueFromBranch") { jcase1 = 3; } break;
        case 17: if (jswitch1 == "IsDialogueRunning") { jcase1 = 4; } else if (jswitch1 == "ScrollClippedText") { jcase1 = 10; } break;
        case 18: if (jswitch1 == "IsDialogueLineType") { jcase1 = 5; } else if (jswitch1 == "SetBooleanVariable") { jcase1 = 17; } break;
        case 15: if (jswitch1 == "IsCommandCalled") { jcase1 = 6; } break;
        case 12: if (jswitch1 == "GoToNextLine") { jcase1 = 7; } else if (jswitch1 == "SelectOption") { jcase1 = 13; } break;
        case 32: if (jswitch1 == "HasClippedTextScrollingCompleted") { jcase1 = 8; } break;
        case 28: if (jswitch1 == "CompleteClippedTextScrolling") { jcase1 = 9; } break;
        case 20: if (jswitch1 == "SelectPreviousOption") { jcase1 = 11; } break;
        case 16: if (jswitch1 == "SelectNextOption") { jcase1 = 12; } else if (jswitch1 == "WasBranchVisited") { jcase1 = 16; } break;
        case 19: if (jswitch1 == "ConfirmSelectOption") { jcase1 = 14; } break;
        case 35: if (jswitch1 == "CompareDialogueStateBooleanVariable") { jcase1 = 18; } break;
        case 9: if (jswitch1 == "SaveState") { jcase1 = 19; } else if (jswitch1 == "LoadState") { jcase1 = 20; } break; }
        switch (jcase1) {
        case 0: {
                auto jo11 = instruction.state; return jo11.held(instruction.p(1));
            }
        case 1: {
                auto jo12 = instruction.state; return jo12.justReleased(instruction.p(1));
            }
        case 2:
                this.load(instruction.p(1));
                break;
        case 3:
                this.start(instruction.text(instruction.p(0)), frame);
                break;
        case 4:
                return !this.kind_GDDialogueTree.isEmpty();
        case 5: {
                auto jo13 = this.kind_GDDialogueTree; return (jo13 == instruction.text(instruction.p(0)));
            }
        case 6: {
                string requested = instruction.text(instruction.p(0));
                if (this.called_GDDialogueTree != frame || !this.commands_GDDialogueTree.containsKey(jbox(requested))) {
                    return false;
                }
                this.command_GDDialogueTree = requested;
                this.parameters_GDDialogueTree = jstringOf(this.commands_GDDialogueTree.get(jbox(requested)));
                return true;
            }
        case 7:
                this.next(frame);
                break;
        case 8:
                return this.visible_GDDialogueTree >= int(this.line_GDDialogueTree.length());
        case 9:
                this.visible_GDDialogueTree = int(this.line_GDDialogueTree.length());
                this.runDirectives(frame);
                break;
        case 10: {
                if (this.visible_GDDialogueTree < int(this.line_GDDialogueTree.length()) && System::currentTimeMillis() >= this.waitUntil_GDDialogueTree) {
                    uint16 first = String::charAt(this.line_GDDialogueTree, this.visible_GDDialogueTree++);
                    if (first >= int(0xd800) && first <= int(0xdbff) && this.visible_GDDialogueTree < int(this.line_GDDialogueTree.length())) {
                        this.visible_GDDialogueTree++;
                    }
                    this.runDirectives(frame);
                }
                break;
            }
        case 11:
                this.select(this.selected_GDDialogueTree - 1, frame);
                break;
        case 12:
                this.select(this.selected_GDDialogueTree + 1, frame);
                break;
        case 13:
                this.select(int(jdoubleToInt(instruction.n(0))), frame);
                break;
        case 14:
                if (!this.destinations_GDDialogueTree.isEmpty()) {
                    this.start(jstringOf(this.destinations_GDDialogueTree.get(this.selected_GDDialogueTree)), frame);
                }
                break;
        case 15:
                return frame == this.changed_GDDialogueTree;
        case 16:
                return this.visited_GDDialogueTree.contains(jbox(instruction.text(instruction.p(0))));
        case 17: {
                auto jo14 = this.flags_GDDialogueTree; auto jo15 = jbox(instruction.text(instruction.p(0))); jo14.put(jo15, Boolean::valueOf(instruction.p(1)));
                break;
            }
        case 18: {
                auto jo16 = this.flags_GDDialogueTree; auto jo17 = jbox(instruction.text(instruction.p(0))); return (cast<JBoolean>(jo16.getOrDefault(jo17, Boolean::valueOf(false)))).booleanValue() == Boolean::parseBoolean(instruction.p(1));
            }
        case 19: {
                auto jo18 = instruction.owner(instruction.p(0)); auto jo19 = instruction.p(0); instruction.variables.set(jo18, jo19, jbox(this.saveState()));
                break;
            }
        case 20: {
                string path = instruction.p(0);
                JObject@ owner = instruction.owner(path);
                if (instruction.variables.has(owner, path)) {
                    this.loadState(instruction.variables.get(owner, path).toString());
                }
                break;
            }
        case 21:
                this.flags_GDDialogueTree.clear();
                this.visited_GDDialogueTree.clear();
                break;
        default:
                return false;
        } }
        return true;
    }
}

namespace GDDialogueTree
{
    const string HEX = "0123456789abcdef";

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_RESOURCES = HashMap().jinit_HashMap();
        
    }

    HashMap@ jcell_RESOURCES;
    HashMap@ get_RESOURCES() property { jclinit(); return jcell_RESOURCES; }
    void set_RESOURCES(HashMap@ value) property { jclinit(); @jcell_RESOURCES = value; }
    

    void register(string name, string[]@ chunks)
    {
        int count = 0;
        { auto@ jeach0 = chunks; for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
            string chunk = jeach0[jindex0];
            if ((int(chunk.length()) & 1) != 0) {
                jthrow(IOException().jinit_IOException("Incomplete dialogue data"));
            }
            count += int(chunk.length()) / 2;
        } }
        int8[]@ bytes = array<int8>(count);
        int index = 0;
        { auto@ jeach1 = chunks; for (uint jindex1 = 0; jindex1 < jeach1.length(); jindex1++) {
            string chunk = jeach1[jindex1];
            for (int i = 0; i < int(chunk.length()); i += 2) {
                int high = String::indexOf(GDDialogueTree::HEX, String::charAt(chunk, i));
                int low = String::indexOf(GDDialogueTree::HEX, String::charAt(chunk, i + 1));
                if (high < 0 || low < 0) {
                    jthrow(IOException().jinit_IOException("Invalid dialogue data"));
                }
                bytes[index++] = int8(((high << 4) | low));
            }
        } }
        GDDialogueTree::RESOURCES.put(jbox(name), jbox(String::newString(bytes, "UTF-8")));
    }
}

