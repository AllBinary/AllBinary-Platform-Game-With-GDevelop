// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.io.IOException
// import java.util.ArrayList
// import java.util.HashMap
// import java.util.HashSet
// import org.json.me.JSONArray
// import org.json.me.JSONObject

// Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
@global export class GDDialogueTree extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDDialogueTree";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDDialogueTree.jclinitDone) return;
        const jsaved = JThrowable.take(); GDDialogueTree.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDDialogueTree.jclinitDone = true;
        GDDialogueTree.jclinit_RESOURCES(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_RESOURCES: JHashMap | null = null;
    static get RESOURCES(): JHashMap | null {
        GDDialogueTree.jclinit();
        return GDDialogueTree.jv_RESOURCES;
    }
    static set RESOURCES(value: JHashMap | null) {
        GDDialogueTree.jclinit();
        GDDialogueTree.jv_RESOURCES = value;
    }
    static jclinit_RESOURCES(): void {
        GDDialogueTree.jv_RESOURCES = new JHashMap().jinit_JHashMap_0();
    }
    @lazy static readonly HEX: string | null = "0123456789abcdef";
    branches: JHashMap | null = null;
    visited: JHashSet | null = null;
    flags: JHashMap | null = null;
    lines: JArrayList | null = null;
    choices: JArrayList | null = null;
    destinations: JArrayList | null = null;
    enabled: JArrayList | null = null;
    offsets: JArrayList | null = null;
    directives: JArrayList | null = null;
    commands: JHashMap | null = null;
    nextDirective: i32 = 0;
    kind: string | null = null;
    line: string | null = null;
    command_f: string | null = null;
    parameters: string | null = null;
    cursor: i32 = 0;
    visible: i32 = 0;
    selected: i32 = 0;
    changed: i64 = 0;
    called: i64 = 0;
    waitUntil: i64 = 0;

    jfields_GDDialogueTree(): void {
    this.branches = new JHashMap().jinit_JHashMap_0();
    this.visited = new JHashSet().jinit_JHashSet_0();
    this.flags = new JHashMap().jinit_JHashMap_0();
    this.lines = new JArrayList().jinit_JArrayList_0();
    this.choices = new JArrayList().jinit_JArrayList_0();
    this.destinations = new JArrayList().jinit_JArrayList_0();
    this.enabled = new JArrayList().jinit_JArrayList_0();
    this.offsets = new JArrayList().jinit_JArrayList_0();
    this.directives = new JArrayList().jinit_JArrayList_0();
    this.commands = new JHashMap().jinit_JHashMap_0();
    this.nextDirective = 0;
    this.kind = "";
    this.line = "";
    this.command_f = "";
    this.parameters = "";
    this.cursor = 0;
    this.visible = 0;
    this.selected = 0;
    this.changed = (<i64>(-1));
    this.called = (<i64>(-1));
    this.waitUntil = 0;
    }

    jinit_GDDialogueTree_0(): GDDialogueTree {
        super.jinit_JObject_0();
        this.jfields_GDDialogueTree();
        return this;
    }
    

    static register(name: string | null, chunks: StaticArray<string | null> | null): void {
        if (JThrowable.pending !== null) return;
        let count: i32 = 0;
        const jiterable_1 = chunks;
        for (let jindex_1: i32 = 0; jindex_1 < jiterable_1!.length; jindex_1++) {
            let chunk: string | null = jiterable_1![jindex_1];
            if ((JString.length0(chunk) & 1) != 0) { if (JThrowable.pending !== null) return;
                { JThrowable.raise(new JIOException().jinit_JIOException_1("Incomplete dialogue data")); return; }
            } if (JThrowable.pending !== null) return;
            { const jt = JString.length0(chunk) / 2; if (JThrowable.pending !== null) return; count += jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let bytes: StaticArray<i8> | null = new StaticArray<i8>(count);
        let index: i32 = 0;
        const jiterable_2 = chunks;
        for (let jindex_2: i32 = 0; jindex_2 < jiterable_2!.length; jindex_2++) {
            let chunk: string | null = jiterable_2![jindex_2];
            for (let i: i32 = 0; (i < JString.length0(chunk)) && JThrowable.pending === null; i += 2) {
                let high: i32 = JString.indexOf1(GDDialogueTree.HEX, JString.charAt1(chunk, i)); if (JThrowable.pending !== null) return;
                let low: i32 = JString.indexOf1(GDDialogueTree.HEX, JString.charAt1(chunk, i + 1)); if (JThrowable.pending !== null) return;
                if (high < 0 || low < 0) {
                    { JThrowable.raise(new JIOException().jinit_JIOException_1("Invalid dialogue data")); return; }
                } if (JThrowable.pending !== null) return;
                JArrays.put(bytes, index++, (<i8>(((high << 4) | low)))); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        GDDialogueTree.RESOURCES!.put(name, JString.new2(bytes, "UTF-8")); if (JThrowable.pending !== null) return;
    }
    

    load(file: string | null): void {
        if (JThrowable.pending !== null) return;
        if (JString.isEmpty0(file) || JString.contains1(file, "..") || JString.contains1(file, ":") || JString.contains1(file, "/") || JString.contains1(file, "\\")) { if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JIOException().jinit_JIOException_1("Expected a local dialogue resource")); return; }
        } if (JThrowable.pending !== null) return;
        if (!GDDialogueTree.RESOURCES!.containsKey(file)) { if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JIOException().jinit_JIOException_1(jstr("Missing dialogue file ") + jstr(file))); return; }
        } if (JThrowable.pending !== null) return;
        this.read(GDDialogueTree.RESOURCES!.get(file)); if (JThrowable.pending !== null) return;
    }
    

    read(data: string | null): void {
        if (JThrowable.pending !== null) return;
        let tree: JSONArray | null = new JSONArray().jinit_JSONArray_1(data); if (JThrowable.pending !== null) return;
        this.branches!.clear(); if (JThrowable.pending !== null) return;
        this.kind = "";
        for (let i: i32 = 0; (i < tree!.length()) && JThrowable.pending === null; i++) {
            let node: JSONObject | null = tree!.getJSONObject(i); if (JThrowable.pending !== null) return;
            this.branches!.put(jnp(node!.getString("title")).trim(), node!.getString("body")); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    condition(text: string | null): bool {
        if (JThrowable.pending !== null) return false;
        let and: i32 = JString.indexOf1(text, " and "); if (JThrowable.pending !== null) return false;
        if (and >= 0) {
            return this.condition(JString.substring2(text, 0, and)) && this.condition(JString.substring1(text, and + 5));
        } if (JThrowable.pending !== null) return false;
        let eq_: i32 = JString.indexOf1(text, "=="); if (JThrowable.pending !== null) return false;
        let key: string | null = JString.trim0(jsnp(jnp(((eq_ < 0 ? text : JString.substring2(text, 0, eq_)))).replace2("$", ""))); if (JThrowable.pending !== null) return false;
        let expected: bool = eq_ < 0 || JString.equalsIgnoreCase1("true", JString.trim0(jsnp(JString.substring1(text, eq_ + 2)))); if (JThrowable.pending !== null) return false;
        return this.flags!.getOrDefault(key, false) == expected;
    }
    

    active(): bool {
        if (JThrowable.pending !== null) return false;
        return this.enabled!.isEmpty() || this.enabled!.get(this.enabled!.size() - 1);
    }
    

    start(title: string | null, frame: i64): void {
        if (JThrowable.pending !== null) return;
        this.kind = "";
        if (!this.branches!.containsKey(title)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.visited!.add1(title); if (JThrowable.pending !== null) return;
        this.lines!.clear(); if (JThrowable.pending !== null) return;
        this.enabled!.clear(); if (JThrowable.pending !== null) return;
        this.choices!.clear(); if (JThrowable.pending !== null) return;
        this.destinations!.clear(); if (JThrowable.pending !== null) return;
        this.cursor = 0;
        this.waitUntil = (<i64>0);
        this.line = "";
        this.visible = 0;
        let body: string | null = this.branches!.get(title); if (JThrowable.pending !== null) return;
        for (let at: i32 = 0; (at < JString.length0(body)) && JThrowable.pending === null; ) {
            let end: i32 = JString.indexOf2(body, (<u16>0x0A), at); if (JThrowable.pending !== null) return;
            let line: string | null = JString.trim0(jsnp(JString.substring2(body, at, (end < 0 ? JString.length0(body) : end)))); if (JThrowable.pending !== null) return;
            if (!JString.isEmpty0(line)) { if (JThrowable.pending !== null) return;
                this.lines!.add1(line); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            { const jt = (end < 0 ? JString.length0(body) : end + 1); if (JThrowable.pending !== null) return; at = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.next(frame); if (JThrowable.pending !== null) return;
    }
    

    command(token: string | null, frame: i64): void {
        if (JThrowable.pending !== null) return;
        let space: i32 = JString.indexOf1(token, (<u16>0x20)); if (JThrowable.pending !== null) return;
        let name: string | null = (space < 0 ? token : JString.substring2(token, 0, space)); if (JThrowable.pending !== null) return;
        let arguments_: string | null = (space < 0 ? "" : JString.trim0(jsnp(JString.substring1(token, space + 1)))); if (JThrowable.pending !== null) return;
        if (JString.equals1("if", name)) { if (JThrowable.pending !== null) return;
            this.enabled!.add1(jbox(this.active() && this.condition(arguments_))); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (JString.equals1("else", name) && !this.enabled!.isEmpty()) { if (JThrowable.pending !== null) return;
            let prior: bool = this.enabled!.remove1(this.enabled!.size() - 1); if (JThrowable.pending !== null) return;
            this.enabled!.add1(jbox(this.active() && !prior)); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (JString.equals1("endif", name) && !this.enabled!.isEmpty()) { if (JThrowable.pending !== null) return;
            this.enabled!.remove1(this.enabled!.size() - 1); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (this.active()) { if (JThrowable.pending !== null) return;
            let separator: i32 = JString.indexOf1(arguments_, " to "); if (JThrowable.pending !== null) return;
            if (JString.equals1("set", name) && separator > 0) { if (JThrowable.pending !== null) return;
                this.flags!.put(JString.trim0(jsnp(JString.replace2(jsnp(JString.substring2(arguments_, 0, separator)), "$", ""))), JBoolean.valueOf1(JString.trim0(jsnp(JString.substring1(arguments_, separator + 4))))); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.equals1("wait", name)) { if (JThrowable.pending !== null) return;
                { const jt = JSystem.currentTimeMillis() + JInteger.parseInt1(arguments_); if (JThrowable.pending !== null) return; this.waitUntil = jt; }; if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
                if (this.called != frame) {
                    this.commands!.clear(); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                this.commands!.put(name, arguments_); if (JThrowable.pending !== null) return;
                this.command_f = name;
                this.parameters = arguments_;
                this.called = frame;
            } } if (JThrowable.pending !== null) return;
        } } } } if (JThrowable.pending !== null) return;
    }
    

    next(frame: i64): void {
        if (JThrowable.pending !== null) return;
        this.kind = "";
        this.choices!.clear(); if (JThrowable.pending !== null) return;
        this.destinations!.clear(); if (JThrowable.pending !== null) return;
        while ((this.cursor < this.lines!.size()) && JThrowable.pending === null) {
            let value: string | null = this.lines!.get(this.cursor++); if (JThrowable.pending !== null) return;
            while ((JString.startsWith1(value, "<<") && JString.contains1(value, ">>")) && JThrowable.pending === null) {
                let end: i32 = JString.indexOf1(value, ">>"); if (JThrowable.pending !== null) return;
                this.command(JString.trim0(jsnp(JString.substring2(value, 2, end))), frame); if (JThrowable.pending !== null) return;
                { const jt = JString.trim0(jsnp(JString.substring1(value, end + 2))); if (JThrowable.pending !== null) return; value = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (!this.active() || JString.isEmpty0(value)) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let option: i32 = JString.indexOf1(value, "[["); if (JThrowable.pending !== null) return;
            if (option > 0) {
                this.lines!.add2(this.cursor, JString.substring1(value, option)); if (JThrowable.pending !== null) return;
                { const jt = JString.trim0(jsnp(JString.substring2(value, 0, option))); if (JThrowable.pending !== null) return; value = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (JString.startsWith1(value, "[[") && JString.contains1(value, "]]")) { if (JThrowable.pending !== null) return;
                while ((JString.startsWith1(value, "[[") && JString.contains1(value, "]]")) && JThrowable.pending === null) {
                    let close: i32 = JString.indexOf1(value, "]]"); if (JThrowable.pending !== null) return;
                    let item: string | null = JString.trim0(jsnp(JString.substring2(value, 2, close))); if (JThrowable.pending !== null) return;
                    let bar: i32 = JString.indexOf1(item, (<u16>0x7C)); if (JThrowable.pending !== null) return;
                    this.choices!.add1((bar < 0 ? item : JString.trim0(jsnp(JString.substring2(item, 0, bar))))); if (JThrowable.pending !== null) return;
                    this.destinations!.add1(JString.trim0(jsnp(JString.substring1(item, bar + 1)))); if (JThrowable.pending !== null) return;
                    { const jt = JString.trim0(jsnp(JString.substring1(value, close + 2))); if (JThrowable.pending !== null) return; value = jt; }; if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                if (this.cursor < this.lines!.size() && jnp(this.lines!.get(this.cursor)).startsWith("[[")) { if (JThrowable.pending !== null) return;
                    continue;
                } if (JThrowable.pending !== null) return;
                this.kind = "options";
                this.selected = 0;
                this.changed = frame;
                return;
            } if (JThrowable.pending !== null) return;
            this.kind = "text";
            this.offsets!.clear(); if (JThrowable.pending !== null) return;
            this.directives!.clear(); if (JThrowable.pending !== null) return;
            this.nextDirective = 0;
            let content: JStringBuilder | null = new JStringBuilder().jinit_JStringBuilder_0(); if (JThrowable.pending !== null) return;
            let start: i32 = 0;
            while ((start < JString.length0(value)) && JThrowable.pending === null) {
                let open: i32 = JString.indexOf2(value, "<<", start); if (JThrowable.pending !== null) return;
                let close: i32 = (open < 0 ? -1 : JString.indexOf2(value, ">>", open + 2)); if (JThrowable.pending !== null) return;
                if (close < 0) {
                    content!.append1(JString.substring1(value, start)); if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
                content!.append1(JString.substring2(value, start, open)); if (JThrowable.pending !== null) return;
                this.offsets!.add1(jbox(content!.length())); if (JThrowable.pending !== null) return;
                this.directives!.add1(JString.trim0(jsnp(JString.substring2(value, open + 2, close)))); if (JThrowable.pending !== null) return;
                start = close + 2;
            } if (JThrowable.pending !== null) return;
            { const jt = JObject.jtoString(content); if (JThrowable.pending !== null) return; this.line = jt; }; if (JThrowable.pending !== null) return;
            this.visible = 0;
            return;
        } if (JThrowable.pending !== null) return;
    }
    

    optionCount(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.choices!.size();
    }
    

    option(index: i32): string | null {
        if (JThrowable.pending !== null) return null;
        return (index >= 0 && index < this.choices!.size() ? this.choices!.get(index) : "");
    }
    

    expression(function_: string | null, argument: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        switch (function_) {
            case "LineText":
                return this.line;
            case "ClippedLineText":
                return JString.substring2(this.line, 0, this.visible);
            case "CommandParameter":
                if (JString.equals1("-1", argument)) { if (JThrowable.pending !== null) return null;
                    return this.command_f;
                } if (JThrowable.pending !== null) return null;
                let parts: StaticArray<string | null> | null = JString.split1(this.parameters, " "); if (JThrowable.pending !== null) return null;
                let index: i32 = JInteger.parseInt1(argument); if (JThrowable.pending !== null) return null;
                return (index >= 0 && index < parts!.length ? JArrays.get(parts, index) : "");
            case "VerticalOptionsList":
                let text: JStringBuilder | null = new JStringBuilder().jinit_JStringBuilder_0(); if (JThrowable.pending !== null) return null;
                for (let i: i32 = 0; (i < this.choices!.size()) && JThrowable.pending === null; i++) {
                    if (i > 0) {
                        text!.append1((<u16>0x0A)); if (JThrowable.pending !== null) return null;
                    } if (JThrowable.pending !== null) return null;
                    jnp(text!.append1((i == this.selected ? argument : " "))).append(this.choices!.get(i)); if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
                return JObject.jtoString(text);
            default:
                return "";
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    select(index: i32, frame: i64): void {
        if (JThrowable.pending !== null) return;
        let count: i32 = this.choices!.size(); if (JThrowable.pending !== null) return;
        if (count == 0) {
            return;
        }
        let next: i32 = jirem(<i32>(((jirem(<i32>(index), <i32>(count))) + count)), <i32>(count)); if (JThrowable.pending !== null) return;
        if (this.selected != next) {
            this.selected = next;
            this.changed = frame;
        }
    }
    

    runDirectives(frame: i64): void {
        if (JThrowable.pending !== null) return;
        while ((this.nextDirective < this.offsets!.size() && this.offsets!.get(this.nextDirective) <= (<f64>(this.visible))) && JThrowable.pending === null) {
            this.command(this.directives!.get(this.nextDirective++), frame); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    saveState(): string | null {
        if (JThrowable.pending !== null) return null;
        let data: JSONObject | null = new JSONObject().jinit_JSONObject_0(); if (JThrowable.pending !== null) return null;
        let variables: JSONObject | null = new JSONObject().jinit_JSONObject_0(); if (JThrowable.pending !== null) return null;
        let seen: JSONObject | null = new JSONObject().jinit_JSONObject_0(); if (JThrowable.pending !== null) return null;
        const jiterable_3 = this.flags!.keySet(); if (JThrowable.pending !== null) return null;
        const jiterator_3 = jiterable_3!.iterator()!;
        while (jiterator_3.hasNext()) {
            let name: string | null = changetype<string | null>(jiterator_3.next());
            variables!.put(name, this.flags!.get(name)); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        const jiterable_4 = this.visited;
        const jiterator_4 = jiterable_4!.iterator()!;
        while (jiterator_4.hasNext()) {
            let name: string | null = changetype<string | null>(jiterator_4.next());
            seen!.put(name, true); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        data!.put("variables", variables); if (JThrowable.pending !== null) return null;
        data!.put("visited", seen); if (JThrowable.pending !== null) return null;
        return JObject.jtoString(data);
    }
    

    loadState(value: string | null): void {
        if (JThrowable.pending !== null) return;
        if (JString.isEmpty0(value)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let data: JSONObject | null = new JSONObject().jinit_JSONObject_1(value); if (JThrowable.pending !== null) return;
        let variables: JSONObject | null = data!.getJSONObject("variables"); if (JThrowable.pending !== null) return;
        let seen: JSONObject | null = data!.getJSONObject("visited"); if (JThrowable.pending !== null) return;
        this.flags!.clear(); if (JThrowable.pending !== null) return;
        this.visited!.clear(); if (JThrowable.pending !== null) return;
        const jiterable_5 = variables!.keysAsArray(); if (JThrowable.pending !== null) return;
        const jiterator_5 = jiterable_5!.iterator()!;
        while (jiterator_5.hasNext()) {
            let key: Object | null = changetype<Object | null>(jiterator_5.next());
            this.flags!.put(JObject.jtoString(key), JBoolean.valueOf1(JObject.jtoString(variables!.get(JObject.jtoString(key))))); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        const jiterable_6 = seen!.keysAsArray(); if (JThrowable.pending !== null) return;
        const jiterator_6 = jiterable_6!.iterator()!;
        while (jiterator_6.hasNext()) {
            let key: Object | null = changetype<Object | null>(jiterator_6.next());
            if (JBoolean.parseBoolean(JObject.jtoString(seen!.get(JObject.jtoString(key))))) { if (JThrowable.pending !== null) return;
                this.visited!.add1(JObject.jtoString(key)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    execute(instruction: GDInstruction | null, type: string | null, frame: i64): bool {
        if (JThrowable.pending !== null) return false;
        switch (type) {
            case "KeyPressed":
                return instruction!.state!.held(instruction!.p(1));
            case "KeyReleased":
                return instruction!.state!.justReleased(instruction!.p(1));
            case "LoadDialogueFromJsonFile":
                this.load(instruction!.p(1)); if (JThrowable.pending !== null) return false;
                break;
            case "StartDialogueFromBranch":
                this.start(instruction!.text(instruction!.p(0)), frame); if (JThrowable.pending !== null) return false;
                break;
            case "IsDialogueRunning":
                return !JString.isEmpty0(this.kind);
            case "IsDialogueLineType":
                return JString.equals1(this.kind, instruction!.text(instruction!.p(0)));
            case "IsCommandCalled":
                let requested: string | null = instruction!.text(instruction!.p(0)); if (JThrowable.pending !== null) return false;
                if (this.called != frame || !this.commands!.containsKey(requested)) { if (JThrowable.pending !== null) return false;
                    return false;
                } if (JThrowable.pending !== null) return false;
                this.command_f = requested;
                { const jt = this.commands!.get(requested); if (JThrowable.pending !== null) return false; this.parameters = jt; }; if (JThrowable.pending !== null) return false;
                return true;
            case "GoToNextLine":
                this.next(frame); if (JThrowable.pending !== null) return false;
                break;
            case "HasClippedTextScrollingCompleted":
                return this.visible >= JString.length0(this.line);
            case "CompleteClippedTextScrolling":
                { const jt = JString.length0(this.line); if (JThrowable.pending !== null) return false; this.visible = jt; }; if (JThrowable.pending !== null) return false;
                this.runDirectives(frame); if (JThrowable.pending !== null) return false;
                break;
            case "ScrollClippedText":
                if (this.visible < JString.length0(this.line) && JSystem.currentTimeMillis() >= this.waitUntil) { if (JThrowable.pending !== null) return false;
                    let first: u16 = JString.charAt1(this.line, this.visible++); if (JThrowable.pending !== null) return false;
                    if (first >= 0xd800 && first <= 0xdbff && this.visible < JString.length0(this.line)) { if (JThrowable.pending !== null) return false;
                        this.visible++;
                    } if (JThrowable.pending !== null) return false;
                    this.runDirectives(frame); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                break;
            case "SelectPreviousOption":
                this.select(this.selected - 1, frame); if (JThrowable.pending !== null) return false;
                break;
            case "SelectNextOption":
                this.select(this.selected + 1, frame); if (JThrowable.pending !== null) return false;
                break;
            case "SelectOption":
                this.select(JMath.toInt(instruction!.n(0)), frame); if (JThrowable.pending !== null) return false;
                break;
            case "ConfirmSelectOption":
                if (!this.destinations!.isEmpty()) { if (JThrowable.pending !== null) return false;
                    this.start(this.destinations!.get(this.selected), frame); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                break;
            case "HasSelectedOptionChanged":
                return frame == this.changed;
            case "WasBranchVisited":
                return this.visited!.contains(instruction!.text(instruction!.p(0)));
            case "SetBooleanVariable":
                this.flags!.put(instruction!.text(instruction!.p(0)), JBoolean.valueOf1(instruction!.p(1))); if (JThrowable.pending !== null) return false;
                break;
            case "CompareDialogueStateBooleanVariable":
                return this.flags!.getOrDefault(instruction!.text(instruction!.p(0)), false) == JBoolean.parseBoolean(instruction!.p(1));
            case "SaveState":
                instruction!.variables!.set(instruction!.owner(instruction!.p(0)), instruction!.p(0), this.saveState()); if (JThrowable.pending !== null) return false;
                break;
            case "LoadState":
                let path: string | null = instruction!.p(0); if (JThrowable.pending !== null) return false;
                let owner: Object | null = instruction!.owner(path); if (JThrowable.pending !== null) return false;
                if (instruction!.variables!.has(owner, path)) { if (JThrowable.pending !== null) return false;
                    this.loadState(JObject.jtoString(instruction!.variables!.get(owner, path))); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                break;
            case "ClearState":
                this.flags!.clear(); if (JThrowable.pending !== null) return false;
                this.visited!.clear(); if (JThrowable.pending !== null) return false;
                break;
            default:
                return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
}

