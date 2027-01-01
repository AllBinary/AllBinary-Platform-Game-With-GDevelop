/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import org.json.me.JSONArray;
import org.json.me.JSONObject;

/** Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. */
@groovy.transform.CompileStatic
public final class GDDialogueTree {
    private static final HashMap<String, String> RESOURCES = new HashMap<String, String>();

    private static final String HEX = '0123456789abcdef';

    public static void register(final String name, final String[] chunks) throws IOException {
        int count = 0;
        for (final String chunk : chunks) {
            if ((chunk.length() & 1) != 0) {
                throw new IOException('Incomplete dialogue data');
            }
            count += Math.divideExact(chunk.length(), 2);
        }
        final byte[] bytes = new byte[count];
        int index = 0;
        for (final String chunk : chunks) {
            for (int i = 0; i < chunk.length(); i += 2) {
                final int high = GDDialogueTree.HEX.indexOf(((int) chunk.charAt(i)));
                final int low = GDDialogueTree.HEX.indexOf(((int) chunk.charAt(i + 1)));
                if (high < 0 || low < 0) {
                    throw new IOException('Invalid dialogue data');
                }
                bytes[index++] = ((byte) ((high << 4) | low));
            }
        }
        GDDialogueTree.RESOURCES.put(name, new String(bytes, 'UTF-8'));
    }

    private final HashMap<String, String> branches = new HashMap<String, String>();

    private final HashSet<String> visited = new HashSet<String>();

    private final HashMap<String, Boolean> flags = new HashMap<String, Boolean>();

    private final ArrayList<String> lines = new ArrayList<String>();

    private final ArrayList<String> choices = new ArrayList<String>();

    private final ArrayList<String> destinations = new ArrayList<String>();

    private final ArrayList<Boolean> enabled = new ArrayList<Boolean>();

    private final ArrayList<Integer> offsets = new ArrayList<Integer>();

    private final ArrayList<String> directives = new ArrayList<String>();

    private final HashMap<String, String> commands = new HashMap<String, String>();

    private int nextDirective;

    private String kind = '';

    private String line = '';

    private String command = '';

    private String parameters = '';

    private int cursor;

    private int visible;

    private int selected;

    private long changed = -1;

    private long called = -1;

    private long waitUntil;

    @groovy.transform.PackageScope void load(final String file) throws Exception {
        if (file.isEmpty() || file.contains('..') || file.contains(':') || file.contains('/') || file.contains('\\')) {
            throw new IOException('Expected a local dialogue resource');
        }
        if (!GDDialogueTree.RESOURCES.containsKey(file)) {
            throw new IOException('Missing dialogue file ' + file);
        }
        this.read(GDDialogueTree.RESOURCES.get(file));
    }

    @groovy.transform.PackageScope void read(final String data) throws Exception {
        final JSONArray tree = new JSONArray(data);
        this.branches.clear();
        this.@kind = '';
        for (int i = 0; i < tree.length(); i++) {
            final JSONObject node = tree.getJSONObject(i);
            this.branches.put(node.getString('title').trim(), node.getString('body'));
        }
    }

    private boolean condition(final String text) {
        final int and = text.indexOf(' and ');
        if (and >= 0) {
            return this.condition(text.substring(0, and)) && this.condition(text.substring(and + 5));
        }
        final int eq = text.indexOf('==');
        final String key = (eq < 0 ? text : text.substring(0, eq)).replace('$', '').trim();
        final boolean expected = eq < 0 || 'true'.equalsIgnoreCase(text.substring(eq + 2).trim());
        return this.flags.getOrDefault(key, false) == expected;
    }

    private boolean active() {
        return this.enabled.isEmpty() || this.enabled.get(this.enabled.size() - 1);
    }

    @groovy.transform.PackageScope void start(final String title, final long frame) {
        this.@kind = '';
        if (!this.branches.containsKey(title)) {
            return;
        }
        this.visited.add(title);
        this.lines.clear();
        this.enabled.clear();
        this.choices.clear();
        this.destinations.clear();
        this.@cursor = 0;
        this.@waitUntil = 0;
        this.@line = '';
        this.@visible = 0;
        final String body = this.branches.get(title);
        for (int at = 0; at < body.length(); ) {
            final int end = body.indexOf(((int) ('\n' as char)), at);
            final String line = body.substring(at, end < 0 ? body.length() : end).trim();
            if (!line.isEmpty()) {
                this.lines.add(line);
            }
            at = end < 0 ? body.length() : end + 1;
        }
        this.next(frame);
    }

    private void command(final String token, final long frame) {
        final int space = token.indexOf(((int) (' ' as char)));
        final String name = space < 0 ? token : token.substring(0, space);
        final String arguments = space < 0 ? '' : token.substring(space + 1).trim();
        if ('if'.equals(name)) {
            this.enabled.add(this.active() && this.condition(arguments));
        } else if ('else'.equals(name) && !this.enabled.isEmpty()) {
            final boolean prior = this.enabled.remove(this.enabled.size() - 1);
            this.enabled.add(this.active() && !prior);
        } else if ('endif'.equals(name) && !this.enabled.isEmpty()) {
            this.enabled.remove(this.enabled.size() - 1);
        } else if (this.active()) {
            final int separator = arguments.indexOf(' to ');
            if ('set'.equals(name) && separator > 0) {
                this.flags.put(arguments.substring(0, separator).replace('$', '').trim(), Boolean.valueOf(arguments.substring(separator + 4).trim()));
            } else if ('wait'.equals(name)) {
                this.@waitUntil = System.currentTimeMillis() + Integer.parseInt(arguments);
            } else {
                if (this.called != frame) {
                    this.commands.clear();
                }
                this.commands.put(name, arguments);
                this.@command = name;
                this.@parameters = arguments;
                this.@called = frame;
            }
        }
    }

    @groovy.transform.PackageScope void next(final long frame) {
        this.@kind = '';
        this.choices.clear();
        this.destinations.clear();
        while (this.cursor < this.lines.size()) {
            String value = this.lines.get(this.cursor++);
            while (value.startsWith('<<') && value.contains('>>')) {
                final int end = value.indexOf('>>');
                this.command(value.substring(2, end).trim(), frame);
                value = value.substring(end + 2).trim();
            }
            if (!this.active() || value.isEmpty()) {
                continue;
            }
            final int option = value.indexOf('[[');
            if (option > 0) {
                this.lines.add(this.cursor, value.substring(option));
                value = value.substring(0, option).trim();
            }
            if (value.startsWith('[[') && value.contains(']]')) {
                while (value.startsWith('[[') && value.contains(']]')) {
                    final int close = value.indexOf(']]');
                    final String item = value.substring(2, close).trim();
                    final int bar = item.indexOf(((int) ('|' as char)));
                    this.choices.add(bar < 0 ? item : item.substring(0, bar).trim());
                    this.destinations.add(item.substring(bar + 1).trim());
                    value = value.substring(close + 2).trim();
                }
                if (this.cursor < this.lines.size() && this.lines.get(this.cursor).startsWith('[[')) {
                    continue;
                }
                this.@kind = 'options';
                this.@selected = 0;
                this.@changed = frame;
                return;
            }
            this.@kind = 'text';
            // Inline commands occupy no visible characters. Execute them at their character offset.
            this.offsets.clear();
            this.directives.clear();
            this.@nextDirective = 0;
            final StringBuilder content = new StringBuilder();
            int start = 0;
            while (start < value.length()) {
                final int open = value.indexOf('<<', start);
                final int close = open < 0 ? -1 : value.indexOf('>>', open + 2);
                if (close < 0) {
                    content.append(value.substring(start));
                    break;
                }
                content.append(value.substring(start, open));
                this.offsets.add(content.length());
                this.directives.add(value.substring(open + 2, close).trim());
                start = close + 2;
            }
            this.@line = content.toString();
            this.@visible = 0;
            return;
        }
    }

    @groovy.transform.PackageScope int optionCount() {
        return this.choices.size();
    }

    @groovy.transform.PackageScope String option(final int index) {
        return index >= 0 && index < this.choices.size() ? this.choices.get(index) : '';
    }

    @groovy.transform.PackageScope String expression(final String function, final String argument) {
        switch (function) {
            case 'LineText':
                return this.line;
            case 'ClippedLineText':
                return this.line.substring(0, this.visible);
            case 'CommandParameter':
                if ('-1'.equals(argument)) {
                    return this.command;
                }
                final String[] parts = this.parameters.split(' ');
                final int index = Integer.parseInt(argument);
                return index >= 0 && index < parts.length ? parts[index] : '';
            case 'VerticalOptionsList':
                final StringBuilder text = new StringBuilder();
                for (int i = 0; i < this.choices.size(); i++) {
                    if (i > 0) {
                        text.append(('\n' as char));
                    }
                    text.append(i == this.selected ? argument : ' ').append(this.choices.get(i));
                }
                return text.toString();
            default:
                return '';
        }
    }

    private void select(final int index, final long frame) {
        final int count = this.choices.size();
        if (count == 0) {
            return;
        }
        final int next = ((index % count) + count) % count;
        if (this.selected != next) {
            this.@selected = next;
            this.@changed = frame;
        }
    }

    private void runDirectives(final long frame) {
        while (this.nextDirective < this.offsets.size() && this.offsets.get(this.nextDirective) <= this.visible) {
            this.command(this.directives.get(this.nextDirective++), frame);
        }
    }

    private String saveState() throws Exception {
        final JSONObject data = new JSONObject();
        final JSONObject variables = new JSONObject();
        final JSONObject seen = new JSONObject();
        for (final String name : this.flags.keySet()) {
            variables.put(name, this.flags.get(name));
        }
        for (final String name : this.visited) {
            seen.put(name, true);
        }
        data.put('variables', variables);
        data.put('visited', seen);
        return data.toString();
    }

    private void loadState(final String value) throws Exception {
        if (value.isEmpty()) {
            return;
        }
        final JSONObject data = new JSONObject(value);
        final JSONObject variables = data.getJSONObject('variables');
        final JSONObject seen = data.getJSONObject('visited');
        this.flags.clear();
        this.visited.clear();
        for (final Object key : variables.keysAsArray()) {
            this.flags.put(key.toString(), Boolean.valueOf(variables.get(key.toString()).toString()));
        }
        for (final Object key : seen.keysAsArray()) {
            if (Boolean.parseBoolean(seen.get(key.toString()).toString())) {
                this.visited.add(key.toString());
            }
        }
    }

    @groovy.transform.PackageScope boolean execute(final GDInstruction instruction, final String type, final long frame) throws Exception {
        switch (type) {
            case 'KeyPressed':
                return instruction.@state.held(instruction.p(1));
            case 'KeyReleased':
                return instruction.@state.justReleased(instruction.p(1));
            case 'LoadDialogueFromJsonFile':
                this.load(instruction.p(1));
                break;
            case 'StartDialogueFromBranch':
                this.start(instruction.text(instruction.p(0)), frame);
                break;
            case 'IsDialogueRunning':
                return !this.kind.isEmpty();
            case 'IsDialogueLineType':
                return this.kind.equals(instruction.text(instruction.p(0)));
            case 'IsCommandCalled':
                final String requested = instruction.text(instruction.p(0));
                if (this.called != frame || !this.commands.containsKey(requested)) {
                    return false;
                }
                this.@command = requested;
                this.@parameters = this.commands.get(requested);
                return true;
            case 'GoToNextLine':
                this.next(frame);
                break;
            case 'HasClippedTextScrollingCompleted':
                return this.visible >= this.line.length();
            case 'CompleteClippedTextScrolling':
                this.@visible = this.line.length();
                this.runDirectives(frame);
                break;
            case 'ScrollClippedText':
                if (this.visible < this.line.length() && System.currentTimeMillis() >= this.waitUntil) {
                    final char first = this.line.charAt(this.visible++);
                    if (((int) first) >= 0xd800 && ((int) first) <= 0xdbff && this.visible < this.line.length()) {
                        this.visible++;
                    }
                    this.runDirectives(frame);
                }
                break;
            case 'SelectPreviousOption':
                this.select(this.selected - 1, frame);
                break;
            case 'SelectNextOption':
                this.select(this.selected + 1, frame);
                break;
            case 'SelectOption':
                this.select(((int) instruction.n(0)), frame);
                break;
            case 'ConfirmSelectOption':
                if (!this.destinations.isEmpty()) {
                    this.start(this.destinations.get(this.selected), frame);
                }
                break;
            case 'HasSelectedOptionChanged':
                return frame == this.changed;
            case 'WasBranchVisited':
                return this.visited.contains(instruction.text(instruction.p(0)));
            case 'SetBooleanVariable':
                this.flags.put(instruction.text(instruction.p(0)), Boolean.valueOf(instruction.p(1)));
                break;
            case 'CompareDialogueStateBooleanVariable':
                return this.flags.getOrDefault(instruction.text(instruction.p(0)), false) == Boolean.parseBoolean(instruction.p(1));
            case 'SaveState':
                instruction.@variables.set(instruction.owner(instruction.p(0)), instruction.p(0), this.saveState());
                break;
            case 'LoadState':
                final String path = instruction.p(0);
                final Object owner = instruction.owner(path);
                if (instruction.@variables.has(owner, path)) {
                    this.loadState(instruction.@variables.get(owner, path).toString());
                }
                break;
            case 'ClearState':
                this.flags.clear();
                this.visited.clear();
                break;
            default:
                return false;
        }
        return true;
    }

}


