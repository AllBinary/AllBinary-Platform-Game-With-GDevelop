// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDDialogueTree;

import jall;
static import java_io_IOException;
static import java_util_ArrayList;
static import java_util_HashMap;
static import java_util_HashSet;
static import org_json_me_JSONArray;
static import org_json_me_JSONObject;
static import org_allbinary_game_canvas_GDInstruction;

//Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only.
final class GDDialogueTree : JObjectBase
{
    alias JIOException = java_io_IOException.JIOException;
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias HashMap = java_util_HashMap.HashMap;
    alias HashSet = java_util_HashSet.HashSet;
    alias JSONArray = org_json_me_JSONArray.JSONArray;
    alias JSONObject = org_json_me_JSONObject.JSONObject;
    alias GDInstruction = org_allbinary_game_canvas_GDInstruction.GDInstruction;
    private HashMap branches; alias branches_jfield = branches;
    private HashSet visited; alias visited_jfield = visited;
    private HashMap flags; alias flags_jfield = flags;
    private ArrayList lines; alias lines_jfield = lines;
    private ArrayList choices; alias choices_jfield = choices;
    private ArrayList destinations; alias destinations_jfield = destinations;
    private ArrayList enabled; alias enabled_jfield = enabled;
    private ArrayList offsets; alias offsets_jfield = offsets;
    private ArrayList directives; alias directives_jfield = directives;
    private HashMap commands; alias commands_jfield = commands;
    private int nextDirective; alias nextDirective_jfield = nextDirective;
    private string kind = ""; alias kind_jfield = kind;
    private string line = ""; alias line_jfield = line;
    private string command_jfield = "";
    private string parameters = ""; alias parameters_jfield = parameters;
    private int cursor; alias cursor_jfield = cursor;
    private int visible; alias visible_jfield = visible;
    private int selected; alias selected_jfield = selected;
    private long changed = cast(long) (-1); alias changed_jfield = changed;
    private long called = cast(long) (-1); alias called_jfield = called;
    private long waitUntil; alias waitUntil_jfield = waitUntil;
    private static __gshared HashMap jcell_RESOURCES;
    private static ref HashMap RESOURCES() { jclinit(); return jcell_RESOURCES; }
    enum string HEX = "0123456789abcdef";
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_RESOURCES = new HashMap();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDDialogueTree()
{
    this.branches = new HashMap();
    this.visited = new HashSet();
    this.flags = new HashMap();
    this.lines = new ArrayList();
    this.choices = new ArrayList();
    this.destinations = new ArrayList();
    this.enabled = new ArrayList();
    this.offsets = new ArrayList();
    this.directives = new ArrayList();
    this.commands = new HashMap();
}

this()
{
    this.jfields_GDDialogueTree();
}
    

    static void register(string name, string[] chunks)
    {
        int count = 0;
        foreach (string chunk; chunks) {
            if ((jlength(chunk) & 1) != 0) {
                throw jthrowable(new JIOException("Incomplete dialogue data"));
            }
            count += jlength(chunk) / 2;
        }
        byte[] bytes = jnewArray!(byte[])(count);
        int index = 0;
        foreach (string chunk; chunks) {
            for (int i = 0; i < jlength(chunk); i += 2) {
                int high = jstring_indexOf(GDDialogueTree.HEX, jstring_charAt(chunk, i));
                int low = jstring_indexOf(GDDialogueTree.HEX, jstring_charAt(chunk, i + 1));
                if (high < 0 || low < 0) {
                    throw jthrowable(new JIOException("Invalid dialogue data"));
                }
                bytes[index++] = cast(byte) (((high << 4) | low));
            }
        }
        GDDialogueTree.RESOURCES.put(jbox(name), jbox(JString.newString(bytes, "UTF-8")));
    }
    

    void load(string file)
    {
        if (jstring_isEmpty(file) || jstring_contains(file, "..") || jstring_contains(file, ":") || jstring_contains(file, "/") || jstring_contains(file, "\\")) {
            throw jthrowable(new JIOException("Expected a local dialogue resource"));
        }
        if (!GDDialogueTree.RESOURCES.containsKey(jbox(file))) {
            throw jthrowable(new JIOException("Missing dialogue file " ~ jstr(file)));
        }
        this.read(jstringOf(GDDialogueTree.RESOURCES.get(jbox(file))));
    }
    

    void read(string data)
    {
        JSONArray tree = new JSONArray(data);
        this.branches.clear();
        this.kind = "";
        for (int i = 0; i < tree.length(); i++) {
            JSONObject node = tree.getJSONObject(i);
            this.branches.put(jbox(jstring_trim(node.getString("title"))), jbox(node.getString("body")));
        }
    }
    

    private bool condition(string text)
    {
        int and = jstring_indexOf(text, " and ");
        if (and >= 0) {
            return this.condition(jstring_substring(text, 0, and)) && this.condition(jstring_substring(text, and + 5));
        }
        int eq = jstring_indexOf(text, "==");
        string key = jstring_trim(jstring_replace(((eq < 0 ? text : jstring_substring(text, 0, eq))), "$", ""));
        bool expected = eq < 0 || jstring_equalsIgnoreCase("true", jstring_trim(jstring_substring(text, eq + 2)));
        return (jcast!(Boolean)(this.flags.getOrDefault(jbox(key), Boolean.valueOf(false)))).booleanValue() == expected;
    }
    

    private bool active()
    {
        return this.enabled.isEmpty() || (jcast!(Boolean)(this.enabled.get(this.enabled.size() - 1))).booleanValue();
    }
    

    void start(string title, long frame)
    {
        this.kind = "";
        if (!this.branches.containsKey(jbox(title))) {
            return;
        }
        this.visited.add(jbox(title));
        this.lines.clear();
        this.enabled.clear();
        this.choices.clear();
        this.destinations.clear();
        this.cursor = 0;
        this.waitUntil = 0L;
        this.line = "";
        this.visible = 0;
        string body_ = jstringOf(this.branches.get(jbox(title)));
        for (int at = 0; at < jlength(body_); ) {
            int end = jstring_indexOf(body_, cast(wchar) '\n', at);
            string line = jstring_trim(jstring_substring(body_, at, (end < 0 ? jlength(body_) : end)));
            if (!jstring_isEmpty(line)) {
                this.lines.add(jbox(line));
            }
            at = (end < 0 ? jlength(body_) : end + 1);
        }
        this.next(frame);
    }
    

    private void command(string token, long frame)
    {
        int space = jstring_indexOf(token, cast(wchar) ' ');
        string name = (space < 0 ? token : jstring_substring(token, 0, space));
        string arguments = (space < 0 ? "" : jstring_trim(jstring_substring(token, space + 1)));
        if (jstring_equals("if", name)) {
            this.enabled.add(jboxAny(Boolean.valueOf(this.active() && this.condition(arguments))));
        } else if (jstring_equals("else", name) && !this.enabled.isEmpty()) {
            bool prior = (jcast!(Boolean)(this.enabled.remove(this.enabled.size() - 1))).booleanValue();
            this.enabled.add(jboxAny(Boolean.valueOf(this.active() && !prior)));
        } else if (jstring_equals("endif", name) && !this.enabled.isEmpty()) {
            this.enabled.remove(this.enabled.size() - 1);
        } else if (this.active()) {
            int separator = jstring_indexOf(arguments, " to ");
            if (jstring_equals("set", name) && separator > 0) {
                this.flags.put(jbox(jstring_trim(jstring_replace(jstring_substring(arguments, 0, separator), "$", ""))), Boolean.valueOf(jstring_trim(jstring_substring(arguments, separator + 4))));
            } else if (jstring_equals("wait", name)) {
                this.waitUntil = System.currentTimeMillis() + Integer.parseInt(arguments);
            } else {
                if (this.called != frame) {
                    this.commands.clear();
                }
                this.commands.put(jbox(name), jbox(arguments));
                this.command_jfield = name;
                this.parameters = arguments;
                this.called = frame;
            }
        }
    }
    

    void next(long frame)
    {
        this.kind = "";
        this.choices.clear();
        this.destinations.clear();
        while (this.cursor < this.lines.size()) {
            string value = jstringOf(this.lines.get(this.cursor++));
            while (jstring_startsWith(value, "<<") && jstring_contains(value, ">>")) {
                int end = jstring_indexOf(value, ">>");
                this.command(jstring_trim(jstring_substring(value, 2, end)), frame);
                value = jstring_trim(jstring_substring(value, end + 2));
            }
            if (!this.active() || jstring_isEmpty(value)) {
                continue;
            }
            int option = jstring_indexOf(value, "[[");
            if (option > 0) {
                this.lines.add(this.cursor, jbox(jstring_substring(value, option)));
                value = jstring_trim(jstring_substring(value, 0, option));
            }
            if (jstring_startsWith(value, "[[") && jstring_contains(value, "]]")) {
                while (jstring_startsWith(value, "[[") && jstring_contains(value, "]]")) {
                    int close = jstring_indexOf(value, "]]");
                    string item = jstring_trim(jstring_substring(value, 2, close));
                    int bar = jstring_indexOf(item, cast(wchar) '|');
                    this.choices.add(jbox((bar < 0 ? item : jstring_trim(jstring_substring(item, 0, bar)))));
                    this.destinations.add(jbox(jstring_trim(jstring_substring(item, bar + 1))));
                    value = jstring_trim(jstring_substring(value, close + 2));
                }
                if (this.cursor < this.lines.size() && jstring_startsWith((jstringOf(this.lines.get(this.cursor))), "[[")) {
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
            StringBuilder content = new StringBuilder();
            int start = 0;
            while (start < jlength(value)) {
                int open = jstring_indexOf(value, "<<", start);
                int close = (open < 0 ? -1 : jstring_indexOf(value, ">>", open + 2));
                if (close < 0) {
                    content.append(jstring_substring(value, start));
                    break;
                }
                content.append(jstring_substring(value, start, open));
                this.offsets.add(jboxAny(Integer.valueOf(content.length())));
                this.directives.add(jbox(jstring_trim(jstring_substring(value, open + 2, close))));
                start = close + 2;
            }
            this.line = jstr(content);
            this.visible = 0;
            return;
        }
    }
    

    int optionCount()
    {
        return this.choices.size();
    }
    

    string option(int index)
    {
        return (index >= 0 && index < this.choices.size() ? (jstringOf(this.choices.get(index))) : "");
    }
    

    string expression(string function_, string argument)
    {
        switch (function_) {
        case "LineText": {
                return this.line;
        }
        case "ClippedLineText": {
                return jstring_substring(this.line, 0, this.visible);
        }
        case "CommandParameter": {
                if (jstring_equals("-1", argument)) {
                    return this.command_jfield;
                }
                string[] parts = jstring_split(this.parameters, " ");
                int index = Integer.parseInt(argument);
                return (index >= 0 && index < cast(int) parts.length ? parts[index] : "");
        }
        case "VerticalOptionsList": {
                StringBuilder text = new StringBuilder();
                for (int i = 0; i < this.choices.size(); i++) {
                    if (i > 0) {
                        text.append(cast(wchar) '\n');
                    }
                    text.append((i == this.selected ? argument : " ")).append(jstringOf(this.choices.get(i)));
                }
                return jstr(text);
        }
        default: {
                return "";
        }
        }
        return null;
    }
    

    private void select(int index, long frame)
    {
        int count = this.choices.size();
        if (count == 0) {
            return;
        }
        int next = jrem(((jrem(index, count)) + count), count);
        if (this.selected != next) {
            this.selected = next;
            this.changed = frame;
        }
    }
    

    private void runDirectives(long frame)
    {
        while (this.nextDirective < this.offsets.size() && (jcast!(Integer)(this.offsets.get(this.nextDirective))).intValue() <= this.visible) {
            this.command(jstringOf(this.directives.get(this.nextDirective++)), frame);
        }
    }
    

    private string saveState()
    {
        JSONObject data = new JSONObject();
        JSONObject variables = new JSONObject();
        JSONObject seen = new JSONObject();
        foreach (string name; jiterableOf!(string)(this.flags.keySet())) {
            variables.put(name, jcast!(Boolean)(this.flags.get(jbox(name))));
        }
        foreach (string name; jiterableOf!(string)(this.visited)) {
            seen.put(name, true);
        }
        data.put("variables", variables);
        data.put("visited", seen);
        return jstr(data);
    }
    

    private void loadState(string value)
    {
        if (jstring_isEmpty(value)) {
            return;
        }
        JSONObject data = new JSONObject(value);
        JSONObject variables = data.getJSONObject("variables");
        JSONObject seen = data.getJSONObject("visited");
        this.flags.clear();
        this.visited.clear();
        foreach (JObject key; jiterableOf!(JObject)(variables.keysAsArray())) {
            this.flags.put(jbox(jstr(key)), Boolean.valueOf(jstr(variables.get(jstr(key)))));
        }
        foreach (JObject key; jiterableOf!(JObject)(seen.keysAsArray())) {
            if (Boolean.parseBoolean(jstr(seen.get(jstr(key))))) {
                this.visited.add(jbox(jstr(key)));
            }
        }
    }
    

    bool execute(GDInstruction instruction, string type, long frame)
    {
        switch (type) {
        case "KeyPressed": {
                return instruction.state.held(instruction.p(1));
        }
        case "KeyReleased": {
                return instruction.state.justReleased(instruction.p(1));
        }
        case "LoadDialogueFromJsonFile": {
                this.load(instruction.p(1));
                break;
        }
        case "StartDialogueFromBranch": {
                this.start(instruction.text(instruction.p(0)), frame);
                break;
        }
        case "IsDialogueRunning": {
                return !jstring_isEmpty(this.kind);
        }
        case "IsDialogueLineType": {
                return jstring_equals(this.kind, instruction.text(instruction.p(0)));
        }
        case "IsCommandCalled": {
                string requested = instruction.text(instruction.p(0));
                if (this.called != frame || !this.commands.containsKey(jbox(requested))) {
                    return false;
                }
                this.command_jfield = requested;
                this.parameters = jstringOf(this.commands.get(jbox(requested)));
                return true;
        }
        case "GoToNextLine": {
                this.next(frame);
                break;
        }
        case "HasClippedTextScrollingCompleted": {
                return this.visible >= jlength(this.line);
        }
        case "CompleteClippedTextScrolling": {
                this.visible = jlength(this.line);
                this.runDirectives(frame);
                break;
        }
        case "ScrollClippedText": {
                if (this.visible < jlength(this.line) && System.currentTimeMillis() >= this.waitUntil) {
                    wchar first = jstring_charAt(this.line, this.visible++);
                    if (first >= 0xd800 && first <= 0xdbff && this.visible < jlength(this.line)) {
                        this.visible++;
                    }
                    this.runDirectives(frame);
                }
                break;
        }
        case "SelectPreviousOption": {
                this.select(this.selected - 1, frame);
                break;
        }
        case "SelectNextOption": {
                this.select(this.selected + 1, frame);
                break;
        }
        case "SelectOption": {
                this.select(jdoubleToInt(instruction.n(0)), frame);
                break;
        }
        case "ConfirmSelectOption": {
                if (!this.destinations.isEmpty()) {
                    this.start(jstringOf(this.destinations.get(this.selected)), frame);
                }
                break;
        }
        case "HasSelectedOptionChanged": {
                return frame == this.changed;
        }
        case "WasBranchVisited": {
                return this.visited.contains(jbox(instruction.text(instruction.p(0))));
        }
        case "SetBooleanVariable": {
                this.flags.put(jbox(instruction.text(instruction.p(0))), Boolean.valueOf(instruction.p(1)));
                break;
        }
        case "CompareDialogueStateBooleanVariable": {
                return (jcast!(Boolean)(this.flags.getOrDefault(jbox(instruction.text(instruction.p(0))), Boolean.valueOf(false)))).booleanValue() == Boolean.parseBoolean(instruction.p(1));
        }
        case "SaveState": {
                instruction.variables.set(instruction.owner(instruction.p(0)), instruction.p(0), jbox(this.saveState()));
                break;
        }
        case "LoadState": {
                string path = instruction.p(0);
                JObject owner = jboxAny(instruction.owner(path));
                if (instruction.variables.has(owner, path)) {
                    this.loadState(jstr(instruction.variables.get(owner, path)));
                }
                break;
        }
        case "ClearState": {
                this.flags.clear();
                this.visited.clear();
                break;
        }
        default: {
                return false;
        }
        }
        return true;
    }
}

