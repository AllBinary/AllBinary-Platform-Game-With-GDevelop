// Generated Code Do Not Modify

using System;
using System.Linq;
//using IOException = java.io.IOException;
using java.util;
using JSONArray = org.json.me.JSONArray;
using JSONObject = org.json.me.JSONObject;

namespace org.allbinary.game.canvas;

// Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
public class GDDialogueTree
{
    private static readonly HashMap<string, string> RESOURCES = new HashMap<string, string>();
    private const string HEX = "0123456789abcdef";
    // throws IOException
    public static void register(string name, string[] chunks)
    {
        int count = 0;
        foreach (string chunk_swtLocal0 in chunks) {
            if ((chunk_swtLocal0.Length & 1) != 0) {
                throw new System.IO.IOException("Incomplete dialogue data");
            }
            count += chunk_swtLocal0.Length / 2;
        }
        sbyte[] bytes = new sbyte[count];
        int index = 0;
        foreach (string chunk_swtLocal1 in chunks) {
            for (int i = 0; i < chunk_swtLocal1.Length; i += 2) {
                int high = GDDialogueTree.HEX.indexOf(chunk_swtLocal1[i]);
                int low = GDDialogueTree.HEX.indexOf(chunk_swtLocal1[i + 1]);
                if (high < 0 || low < 0) {
                    throw new System.IO.IOException("Invalid dialogue data");
                }
                bytes[index++] = unchecked(((sbyte) ((high << 4) | low)));
            }
        }
        GDDialogueTree.RESOURCES.put(name, System.Text.Encoding.UTF8.GetString((byte[]) (global::System.Array) bytes));
    }

    private readonly HashMap<string, string> branches = new HashMap<string, string>();
    private readonly HashSet<string> visited = new HashSet<string>();
    private readonly HashMap<string, bool?> flags = new HashMap<string, bool?>();
    private readonly ArrayList<string> lines = new ArrayList<string>();
    private readonly ArrayList<string> choices = new ArrayList<string>();
    private readonly ArrayList<string> destinations = new ArrayList<string>();
    private readonly ArrayList<bool?> enabled = new ArrayList<bool?>();
    private readonly ArrayList<int?> offsets = new ArrayList<int?>();
    private readonly ArrayList<string> directives = new ArrayList<string>();
    private readonly HashMap<string, string> commands = new HashMap<string, string>();
    private int nextDirective = 0;
    private string kind = "";
    private string line = "";
    private string commandField = "";
    private string parameters = "";
    private int cursor = 0;
    private int visible = 0;
    private int selected = 0;
    private long changed = unchecked(((long) (-1)));
    private long called = unchecked(((long) (-1)));
    private long waitUntil = 0L;
    // throws Exception
    public virtual void load(string file)
    {
        if ((file.Length == 0) || file.Contains("..") || file.Contains(":") || file.Contains("/") || file.Contains("\\")) {
            throw new System.IO.IOException("Expected a local dialogue resource");
        }
        if (!GDDialogueTree.RESOURCES.containsKey(file)) {
            throw new System.IO.IOException("Missing dialogue file " + JavaText.of(file));
        }
        this.read(GDDialogueTree.RESOURCES.get(file));
    }

    // throws Exception
    public virtual void read(string data)
    {
        JSONArray tree = new JSONArray(data);
        this.branches.clear();
        this.kind = "";
        for (int i = 0; i < tree.length(); i++) {
            JSONObject node = tree.getJSONObject(i);
            this.branches.put(node.getString("title").trim(), node.getString("body"));
        }
    }

    private bool condition(string text)
    {
        int and = text.indexOf(" and ");
        if (and >= 0) {
            return this.condition(text.Substring(0, (and) - (0))) && this.condition(text.Substring(and + 5));
        }
        int eq = text.indexOf("==");
        string key = ((eq < 0 ? text : text.Substring(0, (eq) - (0)))).replace("$", "").trim();
        bool expected = eq < 0 || string.Equals("true", text.Substring(eq + 2).trim(), StringComparison.OrdinalIgnoreCase);
        return this.flags.getOrDefault(key, false) == expected;
    }

    private bool active()
    {
        return this.enabled.isEmpty() || ((bool) this.enabled.get(this.enabled.size() - 1));
    }

    public virtual void start(string title, long frame)
    {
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
        this.waitUntil = 0L;
        this.line = "";
        this.visible = 0;
        string body = this.branches.get(title);
        for (int at = 0; at < body.Length; ) {
            int end = body.indexOf('\n', at);
            string line = body.Substring(at, ((end < 0 ? body.Length : end)) - (at)).trim();
            if (!(line.Length == 0)) {
                this.lines.add(line);
            }
            at = (end < 0 ? body.Length : end + 1);
        }
        this.next(frame);
    }

    private void command(string token, long frame)
    {
        int space = token.indexOf(' ');
        string name = (space < 0 ? token : token.Substring(0, (space) - (0)));
        string arguments = (space < 0 ? "" : token.Substring(space + 1).trim());
        if ("if".Equals(name)) {
            this.enabled.add(this.active() && this.condition(arguments));
        } else if ("else".Equals(name) && !this.enabled.isEmpty()) {
            bool prior = ((bool) this.enabled.remove(this.enabled.size() - 1));
            this.enabled.add(this.active() && !prior);
        } else if ("endif".Equals(name) && !this.enabled.isEmpty()) {
            this.enabled.remove(this.enabled.size() - 1);
        } else if (this.active()) {
            int separator = arguments.indexOf(" to ");
            if ("set".Equals(name) && separator > 0) {
                this.flags.put(arguments.Substring(0, (separator) - (0)).Replace("$", "").trim(), JavaOps.booleanValueOf(arguments.Substring(separator + 4).trim()));
            } else if ("wait".Equals(name)) {
                this.waitUntil = DateTimeOffset.Now.ToUnixTimeMilliseconds() + JavaOps.parseInt(arguments);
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

    public virtual void next(long frame)
    {
        this.kind = "";
        this.choices.clear();
        this.destinations.clear();
        while (this.cursor < this.lines.size()) {
            string value = this.lines.get(this.cursor++);
            while (value.startsWith("<<") && value.Contains(">>")) {
                int end = value.indexOf(">>");
                this.command(value.Substring(2, (end) - (2)).trim(), frame);
                value = value.Substring(end + 2).trim();
            }
            if (!this.active() || (value.Length == 0)) {
                continue;
            }
            int option = value.indexOf("[[");
            if (option > 0) {
                this.lines.add(this.cursor, value.Substring(option));
                value = value.Substring(0, (option) - (0)).trim();
            }
            if (value.startsWith("[[") && value.Contains("]]")) {
                while (value.startsWith("[[") && value.Contains("]]")) {
                    int close_swtLocal2 = value.indexOf("]]");
                    string item = value.Substring(2, (close_swtLocal2) - (2)).trim();
                    int bar = item.indexOf('|');
                    this.choices.add((bar < 0 ? item : item.Substring(0, (bar) - (0)).trim()));
                    this.destinations.add(item.Substring(bar + 1).trim());
                    value = value.Substring(close_swtLocal2 + 2).trim();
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
            System.Text.StringBuilder content = new System.Text.StringBuilder();
            int start = 0;
            while (start < value.Length) {
                int open = value.indexOf("<<", start);
                int close_swtLocal3 = (open < 0 ? -1 : value.indexOf(">>", open + 2));
                if (close_swtLocal3 < 0) {
                    content.append(value.Substring(start));
                    break;
                }
                content.append(value.Substring(start, (open) - (start)));
                this.offsets.add(content.Length);
                this.directives.add(value.Substring(open + 2, (close_swtLocal3) - (open + 2)).trim());
                start = close_swtLocal3 + 2;
            }
            this.line = content.ToString();
            this.visible = 0;
            return;
        }
    }

    public virtual int optionCount()
    {
        return this.choices.size();
    }

    public virtual string option(int index)
    {
        return (index >= 0 && index < this.choices.size() ? this.choices.get(index) : "");
    }

    public virtual string expression(string function, string argument)
    {
        switch (function) {
            case "LineText":
                return this.line;
            case "ClippedLineText":
                return this.line.Substring(0, (this.visible) - (0));
            case "CommandParameter": {
                if ("-1".Equals(argument)) {
                    return this.commandField;
                }
                string[] parts = this.parameters.split(" ");
                int index = JavaOps.parseInt(argument);
                return (index >= 0 && index < parts.Length ? parts[index] : "");
            }
            case "VerticalOptionsList": {
                System.Text.StringBuilder text = new System.Text.StringBuilder();
                for (int i = 0; i < this.choices.size(); i++) {
                    if (i > 0) {
                        text.Append('\n');
                    }
                    text.append((i == this.selected ? argument : " ")).append(this.choices.get(i));
                }
                return text.ToString();
            }
            default:
                return "";
        }
    }

    private void select(int index, long frame)
    {
        int count = this.choices.size();
        if (count == 0) {
            return;
        }
        int next = JavaOps.rem(((JavaOps.rem(index, count)) + count), count);
        if (this.selected != next) {
            this.selected = next;
            this.changed = frame;
        }
    }

    private void runDirectives(long frame)
    {
        while (this.nextDirective < this.offsets.size() && this.offsets.get(this.nextDirective) <= this.visible) {
            this.command(this.directives.get(this.nextDirective++), frame);
        }
    }

    // throws Exception
    private string saveState()
    {
        JSONObject data = new JSONObject();
        JSONObject variables = new JSONObject();
        JSONObject seen = new JSONObject();
        foreach (string name_swtLocal4 in this.flags.keySet()) {
            variables.put(name_swtLocal4, this.flags.get(name_swtLocal4));
        }
        foreach (string name_swtLocal5 in this.visited) {
            seen.put(name_swtLocal5, true);
        }
        data.put("variables", variables);
        data.put("visited", seen);
        return data.ToString();
    }

    // throws Exception
    private void loadState(string value)
    {
        if ((value.Length == 0)) {
            return;
        }
        JSONObject data = new JSONObject(value);
        JSONObject variables = data.getJSONObject("variables");
        JSONObject seen = data.getJSONObject("visited");
        this.flags.clear();
        this.visited.clear();
        foreach (object key_swtLocal6 in variables.keysAsArray()) {
            this.flags.put(JavaText.toString(key_swtLocal6), JavaOps.booleanValueOf(JavaText.toString(variables.get(JavaText.toString(key_swtLocal6)))));
        }
        foreach (object key_swtLocal7 in seen.keysAsArray()) {
            if (JavaOps.parseBoolean(JavaText.toString(seen.get(JavaText.toString(key_swtLocal7))))) {
                this.visited.add(JavaText.toString(key_swtLocal7));
            }
        }
    }

    // throws Exception
    public virtual bool execute(GDInstruction instruction, string type, long frame)
    {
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
                return !(this.kind.Length == 0);
            case "IsDialogueLineType":
                return this.kind.Equals(instruction.text(instruction.p(0)));
            case "IsCommandCalled": {
                string requested = instruction.text(instruction.p(0));
                if (this.called != frame || !this.commands.containsKey(requested)) {
                    return false;
                }
                this.commandField = requested;
                this.parameters = this.commands.get(requested);
                return true;
            }
            case "GoToNextLine":
                this.next(frame);
                break;
            case "HasClippedTextScrollingCompleted":
                return this.visible >= this.line.Length;
            case "CompleteClippedTextScrolling":
                this.visible = this.line.Length;
                this.runDirectives(frame);
                break;
            case "ScrollClippedText":
                if (this.visible < this.line.Length && DateTimeOffset.Now.ToUnixTimeMilliseconds() >= this.waitUntil) {
                    char first = this.line[this.visible++];
                    if (first >= 0xd800 && first <= 0xdbff && this.visible < this.line.Length) {
                        this.visible++;
                    }
                    this.runDirectives(frame);
                }
                break;
            case "SelectPreviousOption":
                this.select(this.selected - 1, frame);
                break;
            case "SelectNextOption":
                this.select(this.selected + 1, frame);
                break;
            case "SelectOption":
                this.select(((int) instruction.n(0)), frame);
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
                this.flags.put(instruction.text(instruction.p(0)), JavaOps.booleanValueOf(instruction.p(1)));
                break;
            case "CompareDialogueStateBooleanVariable":
                return this.flags.getOrDefault(instruction.text(instruction.p(0)), false) == JavaOps.parseBoolean(instruction.p(1));
            case "SaveState":
                instruction.variables.set(instruction.owner(instruction.p(0)), instruction.p(0), this.saveState());
                break;
            case "LoadState": {
                string path = instruction.p(0);
                object owner = instruction.owner(path);
                if (instruction.variables.has(owner, path)) {
                    this.loadState(JavaText.toString(instruction.variables.get(owner, path)));
                }
                break;
            }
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

