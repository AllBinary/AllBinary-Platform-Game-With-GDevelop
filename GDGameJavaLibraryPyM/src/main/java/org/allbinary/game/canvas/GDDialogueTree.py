# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import time
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import JavaSwitchBreak, JAVA_SWITCH_BREAK
from java.lang.StringBuffer import StringBuilder
from java.lang.JavaRuntimeStatic import lazy_static


# Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
class GDDialogueTree:
    RESOURCES: HashMap[str, str] = None
    HEX: str = "0123456789abcdef"

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        from java.util.HashMap import HashMap
        from java.util.HashSet import HashSet
        self.branches: HashMap[str, str] = HashMap()
        self.visited: HashSet[str] = HashSet()
        self.flags: HashMap[str, bool] = HashMap()
        self.lines: ArrayList[str] = ArrayList()
        self.choices: ArrayList[str] = ArrayList()
        self.destinations: ArrayList[str] = ArrayList()
        self.enabled: ArrayList[bool] = ArrayList()
        self.offsets: ArrayList[int] = ArrayList()
        self.directives: ArrayList[str] = ArrayList()
        self.commands: HashMap[str, str] = HashMap()
        if "nextDirective" not in vars(self): self.nextDirective: int = 0
        self.kind: str = ""
        self.line: str = ""
        self.command_field: str = ""
        self.parameters: str = ""
        if "cursor" not in vars(self): self.cursor: int = 0
        if "visible" not in vars(self): self.visible: int = 0
        if "selected" not in vars(self): self.selected: int = 0
        self.changed: int = -1
        self.called: int = -1
        if "waitUntil" not in vars(self): self.waitUntil: int = 0

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    # throws IOException
    @staticmethod
    def register(name: str, chunks: list[str]) -> None:
        count: int = 0
        for chunk in chunks:
            if (len(chunk) & 1) != 0:
                raise OSError("Incomplete dialogue data")
            count = (_jw if (_jw := count + java_idiv(len(chunk), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        bytes: list[int] = [0] * (count)
        index: int = 0
        for chunk in chunks:
            for i in range(0, len(chunk), 2):
                high: int = GDDialogueTree.HEX.find(chunk[i])
                low: int = GDDialogueTree.HEX.find(chunk[(_jw if (_jw := i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                if high < 0 or low < 0:
                    raise OSError("Invalid dialogue data")
                bytes[((index := index + 1) - 1 if index < 1073741823 else ((index := index + 1) - 1 if index != 2147483647 else (index := -2147483648) + 4294967295))] = ((int(((((((high) << ((4) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | low)) + 128) % 256 - 128)
        GDDialogueTree.RESOURCES.put(name, java_new_string(bytes, "UTF-8"))
    

    # throws Exception
    def load(self, file: str) -> None:
        if java_predicate(file, "isEmpty") or (".." in file) or (":" in file) or ("/" in file) or ("\\" in file):
            raise OSError("Expected a local dialogue resource")
        if not (GDDialogueTree.RESOURCES.containsKey(file)):
            raise OSError("Missing dialogue file " + (file if file is not None else "null"))
        self.read(GDDialogueTree.RESOURCES.get(file))
    

    # throws Exception
    def read(self, data: str) -> None:
        from org.json.me.JSONArray import JSONArray
        from org.json.me.JSONObject import JSONObject
        tree: JSONArray = JSONArray(data)
        self.branches.clear()
        self.kind = ""
        i = 0
        while i < tree.length():
            node: JSONObject = tree.getJSONObject(i)
            self.branches.put(java_trim(node.getString("title")), node.getString("body"))
            i += 1
    

    def condition(self, text: str) -> bool:
        and_: int = text.find(" and ")
        if and_ >= 0:
            return self.condition(java_substring(text, 0, and_)) and self.condition(java_substring(text, (_jw if (_jw := and_ + 5) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        eq: int = text.find("==")
        key: str = java_string_call(((text if eq < 0 else java_substring(text, 0, eq))).replace("$", ""), "trim")
        expected: bool = eq < 0 or ("true".lower() == str(java_trim(java_substring(text, (_jw if (_jw := eq + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))).lower())
        return self.flags.getOrDefault(key, False) == expected
    

    def active(self) -> bool:
        return java_predicate(self.enabled, "isEmpty") or self.enabled.get((_jw if (_jw := self.enabled.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def start(self, title: str, frame: long) -> None:
        self.kind = ""
        if not (self.branches.containsKey(title)):
            return
        self.visited.add(title)
        self.lines.clear()
        self.enabled.clear()
        self.choices.clear()
        self.destinations.clear()
        self.cursor = 0
        self.waitUntil = 0
        self.line = ""
        self.visible = 0
        body: str = self.branches.get(title)
        at = 0
        while at < len(body):
            end: int = java_index_of(body, '\n', at)
            line: str = java_trim(java_substring(body, at, (len(body) if end < 0 else end)))
            if not (java_predicate(line, "isEmpty")):
                self.lines.add(line)
            at = (len(body) if end < 0 else (_jw if (_jw := end + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        self.next(frame)
    

    def command(self, token: str, frame: long) -> None:
        space: int = token.find(' ')
        name: str = (token if space < 0 else java_substring(token, 0, space))
        arguments: str = ("" if space < 0 else java_trim(java_substring(token, (_jw if (_jw := space + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
        if java_equals("if", name):
            self.enabled.add(self.active() and self.condition(arguments))
        elif java_equals("else", name) and not (java_predicate(self.enabled, "isEmpty")):
            prior: bool = self.enabled.remove((_jw if (_jw := self.enabled.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            self.enabled.add(self.active() and not (prior))
        elif java_equals("endif", name) and not (java_predicate(self.enabled, "isEmpty")):
            self.enabled.remove((_jw if (_jw := self.enabled.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        elif self.active():
            separator: int = arguments.find(" to ")
            if java_equals("set", name) and separator > 0:
                self.flags.put(java_trim(java_substring(arguments, 0, separator).replace("$", "")), (str(java_trim(java_substring(arguments, (_jw if (_jw := separator + 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))).lower() == "true"))
            elif java_equals("wait", name):
                self.waitUntil = int(time.time() * 1000) + java_parse_int(arguments, 10)
            else:
                if self.called != frame:
                    self.commands.clear()
                self.commands.put(name, arguments)
                self.command_field = name
                self.parameters = arguments
                self.called = frame
    

    def next(self, frame: long) -> None:
        self.kind = ""
        self.choices.clear()
        self.destinations.clear()
        while self.cursor < self.lines.size():
            value: str = self.lines.get((setattr(self, "cursor", _jo0 + 1 if (_jo0 := self.cursor) < 1073741823 else (_jo0 + 1 if _jo0 != 2147483647 else -2147483648)) or _jo0))
            while value.startswith("<<") and (">>" in value):
                end: int = value.find(">>")
                self.command(java_trim(java_substring(value, 2, end)), frame)
                value = java_trim(java_substring(value, (_jw if (_jw := end + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if not (self.active()) or java_predicate(value, "isEmpty"):
                continue
            option: int = value.find("[[")
            if option > 0:
                self.lines.add(self.cursor, java_substring(value, option))
                value = java_trim(java_substring(value, 0, option))
            if value.startswith("[[") and ("]]" in value):
                while value.startswith("[[") and ("]]" in value):
                    close: int = value.find("]]")
                    item: str = java_trim(java_substring(value, 2, close))
                    bar: int = item.find('|')
                    self.choices.add((item if bar < 0 else java_trim(java_substring(item, 0, bar))))
                    self.destinations.add(java_trim(java_substring(item, (_jw if (_jw := bar + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                    value = java_trim(java_substring(value, (_jw if (_jw := close + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                if self.cursor < self.lines.size() and java_string_call(self.lines.get(self.cursor), "startsWith", "[["):
                    continue
                self.kind = "options"
                self.selected = 0
                self.changed = frame
                return
            self.kind = "text"
            self.offsets.clear()
            self.directives.clear()
            self.nextDirective = 0
            content: StringBuilder = StringBuilder()
            start: int = 0
            while start < len(value):
                open: int = java_index_of(value, "<<", start)
                close: int = (-1 if open < 0 else java_index_of(value, ">>", (_jw if (_jw := open + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                if close < 0:
                    content.append(java_substring(value, start))
                    break
                content.append(java_substring(value, start, open))
                self.offsets.add(content.length())
                self.directives.add(java_trim(java_substring(value, (_jw if (_jw := open + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), close)))
                start = (_jw if (_jw := close + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.line = str(content)
            self.visible = 0
            return
    

    def optionCount(self) -> int:
        return self.choices.size()
    

    def option(self, index: int) -> str:
        return (self.choices.get(index) if index >= 0 and index < self.choices.size() else "")
    

    def expression(self, function: str, argument: str) -> str:
        switch_value = function
        if switch_value in ("LineText",):
                return self.line
        elif switch_value in ("ClippedLineText",):
                return java_substring(self.line, 0, self.visible)
        elif switch_value in ("CommandParameter",):
                if java_equals("-1", argument):
                    return self.command_field
                parts: list[str] = java_split(self.parameters, " ")
                index: int = java_parse_int(argument, 10)
                return (parts[index] if index >= 0 and index < len(parts) else "")
        elif switch_value in ("VerticalOptionsList",):
                text: StringBuilder = StringBuilder()
                i = 0
                while i < self.choices.size():
                    if i > 0:
                        text.append('\n')
                    text.append((argument if i == self.selected else " ")).append(self.choices.get(i))
                    i += 1
                return str(text)
        else:
                return ""
    

    def select(self, index: int, frame: long) -> None:
        count: int = self.choices.size()
        if count == 0:
            return
        next: int = java_irem(((_jw if (_jw := (java_irem(index, count)) + count) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), count)
        if self.selected != next:
            self.selected = next
            self.changed = frame
    

    def runDirectives(self, frame: long) -> None:
        while self.nextDirective < self.offsets.size() and self.offsets.get(self.nextDirective) <= self.visible:
            self.command(self.directives.get((setattr(self, "nextDirective", _jo0 + 1 if (_jo0 := self.nextDirective) < 1073741823 else (_jo0 + 1 if _jo0 != 2147483647 else -2147483648)) or _jo0)), frame)
    

    # throws Exception
    def saveState(self) -> str:
        from org.json.me.JSONObject import JSONObject
        data: JSONObject = JSONObject()
        variables: JSONObject = JSONObject()
        seen: JSONObject = JSONObject()
        for name in self.flags.keySet():
            variables.put(name, self.flags.get(name))
        for name in self.visited:
            (getattr(seen, "put_j2_2", seen.put) if type(seen).__name__ == "JSONObject" else seen.put)(name, True)
        (getattr(data, "put_j2_7", data.put) if type(data).__name__ == "JSONObject" else data.put)("variables", variables)
        (getattr(data, "put_j2_7", data.put) if type(data).__name__ == "JSONObject" else data.put)("visited", seen)
        return str(data)
    

    # throws Exception
    def loadState(self, value: str) -> None:
        from org.json.me.JSONObject import JSONObject
        if java_predicate(value, "isEmpty"):
            return
        data: JSONObject = JSONObject(value)
        variables: JSONObject = data.getJSONObject("variables")
        seen: JSONObject = data.getJSONObject("visited")
        self.flags.clear()
        self.visited.clear()
        for key in variables.keysAsArray():
            self.flags.put(str(key), (str(str(variables.get(str(key)))).lower() == "true"))
        for key in seen.keysAsArray():
            if (str(str(seen.get(str(key)))).lower() == "true"):
                self.visited.add(str(key))
    

    # throws Exception
    def execute(self, instruction: GDInstruction, type_: str, frame: long) -> bool:
        switch_value = type_
        try:
            if switch_value in ("KeyPressed",):
                    return instruction.state.held(instruction.p(1))
            elif switch_value in ("KeyReleased",):
                    return instruction.state.justReleased(instruction.p(1))
            elif switch_value in ("LoadDialogueFromJsonFile",):
                    self.load(instruction.p(1))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("StartDialogueFromBranch",):
                    self.start(instruction.text(instruction.p(0)), frame)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("IsDialogueRunning",):
                    return not (java_predicate(self.kind, "isEmpty"))
            elif switch_value in ("IsDialogueLineType",):
                    return java_equals(self.kind, instruction.text(instruction.p(0)))
            elif switch_value in ("IsCommandCalled",):
                    requested: str = instruction.text(instruction.p(0))
                    if self.called != frame or not (self.commands.containsKey(requested)):
                        return False
                    self.command_field = requested
                    self.parameters = self.commands.get(requested)
                    return True
            elif switch_value in ("GoToNextLine",):
                    self.next(frame)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("HasClippedTextScrollingCompleted",):
                    return self.visible >= len(self.line)
            elif switch_value in ("CompleteClippedTextScrolling",):
                    self.visible = len(self.line)
                    self.runDirectives(frame)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ScrollClippedText",):
                    if self.visible < len(self.line) and int(time.time() * 1000) >= self.waitUntil:
                        first: str = self.line[(setattr(self, "visible", _jo0 + 1 if (_jo0 := self.visible) < 1073741823 else (_jo0 + 1 if _jo0 != 2147483647 else -2147483648)) or _jo0)]
                        if ord(first) >= 0xd800 and ord(first) <= 0xdbff and self.visible < len(self.line):
                            self.visible = self.visible + 1 if self.visible != 2147483647 else -2147483648
                        self.runDirectives(frame)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SelectPreviousOption",):
                    self.select((_jw if (_jw := self.selected - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), frame)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SelectNextOption",):
                    self.select((_jw if (_jw := self.selected + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), frame)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SelectOption",):
                    self.select(int(instruction.n(0)), frame)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ConfirmSelectOption",):
                    if not (java_predicate(self.destinations, "isEmpty")):
                        self.start(self.destinations.get(self.selected), frame)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("HasSelectedOptionChanged",):
                    return frame == self.changed
            elif switch_value in ("WasBranchVisited",):
                    return self.visited.contains(instruction.text(instruction.p(0)))
            elif switch_value in ("SetBooleanVariable",):
                    self.flags.put(instruction.text(instruction.p(0)), (str(instruction.p(1)).lower() == "true"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("CompareDialogueStateBooleanVariable",):
                    return self.flags.getOrDefault(instruction.text(instruction.p(0)), False) == (str(instruction.p(1)).lower() == "true")
            elif switch_value in ("SaveState",):
                    instruction.variables.set(instruction.owner(instruction.p(0)), instruction.p(0), self.saveState())
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("LoadState",):
                    path: str = instruction.p(0)
                    owner: object = instruction.owner(path)
                    if instruction.variables.has(owner, path):
                        self.loadState(str(instruction.variables.get(owner, path)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ClearState",):
                    self.flags.clear()
                    self.visited.clear()
                    raise JAVA_SWITCH_BREAK
            else:
                    return False
        except JavaSwitchBreak:
            pass
        return True
# from java.io.IOException import IOException
# from java.util.ArrayList import ArrayList
# from java.util.HashMap import HashMap
# from java.util.HashSet import HashSet
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject


def _GDDialogueTree_RESOURCES() -> object:
    from java.util.HashMap import HashMap
    return HashMap()

lazy_static(GDDialogueTree, "RESOURCES", _GDDialogueTree_RESOURCES)

