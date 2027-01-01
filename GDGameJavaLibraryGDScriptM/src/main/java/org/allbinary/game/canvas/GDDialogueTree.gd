# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDDialogueTree
extends JObject

const jinterfaces_GDDialogueTree = " "
const jclassname_GDDialogueTree = "org.allbinary.game.canvas.GDDialogueTree"
var branches_pGDDialogueTree = null
var visited_pGDDialogueTree = null
var flags_pGDDialogueTree = null
var lines_pGDDialogueTree = null
var choices_pGDDialogueTree = null
var destinations_pGDDialogueTree = null
var enabled_pGDDialogueTree = null
var offsets_pGDDialogueTree = null
var directives_pGDDialogueTree = null
var commands_pGDDialogueTree = null
var nextDirective_pGDDialogueTree = 0
var kind_pGDDialogueTree = ""
var line_pGDDialogueTree = ""
var command_pGDDialogueTree = ""
var parameters_pGDDialogueTree = ""
var cursor_pGDDialogueTree = 0
var visible_pGDDialogueTree = 0
var selected_pGDDialogueTree = 0
var changed_pGDDialogueTree = J.jint(-1)
var called_pGDDialogueTree = J.jint(-1)
var waitUntil_pGDDialogueTree = 0
static var RESOURCES = null
static func jget_RESOURCES():
    jclinit_GDDialogueTree()
    return RESOURCES
static func jset_RESOURCES(value):
    jclinit_GDDialogueTree()
    RESOURCES = value
    return value
static var HEX = "0123456789abcdef"
static func jget_HEX():
    jclinit_GDDialogueTree()
    return HEX
static func jset_HEX(value):
    jclinit_GDDialogueTree()
    HEX = value
    return value

static var jclinitstate_GDDialogueTree = false
static func jclinit_GDDialogueTree():
    if jclinitstate_GDDialogueTree:
        return
    jclinitstate_GDDialogueTree = true
    RESOURCES = HashMap.new().jinit_HashMap_0()

func jfields_GDDialogueTree():
    self.branches_pGDDialogueTree = HashMap.new().jinit_HashMap_0()
    self.visited_pGDDialogueTree = HashSet.new().jinit_HashSet_0()
    self.flags_pGDDialogueTree = HashMap.new().jinit_HashMap_0()
    self.lines_pGDDialogueTree = ArrayList.new().jinit_ArrayList_0()
    self.choices_pGDDialogueTree = ArrayList.new().jinit_ArrayList_0()
    self.destinations_pGDDialogueTree = ArrayList.new().jinit_ArrayList_0()
    self.enabled_pGDDialogueTree = ArrayList.new().jinit_ArrayList_0()
    self.offsets_pGDDialogueTree = ArrayList.new().jinit_ArrayList_0()
    self.directives_pGDDialogueTree = ArrayList.new().jinit_ArrayList_0()
    self.commands_pGDDialogueTree = HashMap.new().jinit_HashMap_0()
    return self

func jinit_GDDialogueTree_0():
    jclinit_GDDialogueTree()
    super.jinit_JObject_0()
    self.jfields_GDDialogueTree()
    return self

static func register_2(name, chunks):
    jclinit_GDDialogueTree()
    var count = 0
    for chunk in J.jiterable(chunks):
        if ((((J.s_length_0(chunk) & 1)) != 0)) and not (jexc_pending[0] and JThrowable.pending != null):
            JThrowable.jraise(IOException.new().jinit_IOException_1("Incomplete dialogue data"))
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        count = (((int(count + J.jdiv(J.s_length_0(chunk), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var bytes = J.jnewarray(count, 0)
    var index = 0
    for chunk in J.jiterable(chunks):
        if true:
            var i = 0
            while ((i < J.s_length_0(chunk))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN117307 = J.s_charAt_1(chunk, i)
                if jexc_pending[0] and JThrowable.pending != null: return
                var high = J.s_indexOf_1(GDDialogueTree.HEX, jcN117307)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN117391 = J.s_charAt_1(chunk, (((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                var low = J.s_indexOf_1(GDDialogueTree.HEX, jcN117391)
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((high < 0) or (low < 0)):
                    JThrowable.jraise(IOException.new().jinit_IOException_1("Invalid dialogue data"))
                    return
                if jexc_pending[0] and JThrowable.pending != null: return
                var jtemp1 = index
                index = J.jint(index + 1)
                bytes[jtemp1] = (((int((((J.jint(high << (4 & 31))) | low))) + 0x80) & 0xFF) - 0x80)
                i = (((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN117749 = J.jnewstring(bytes, "UTF-8")
    if jexc_pending[0] and JThrowable.pending != null: return
    GDDialogueTree.RESOURCES.put_2(name, jcN117749)
    if jexc_pending[0] and JThrowable.pending != null: return

func load_1(file):
    var jcN118958 = J.s_isEmpty_0(file)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((((jcN118958 or J.s_contains_1(file, "..")) or J.s_contains_1(file, ":")) or J.s_contains_1(file, "/")) or J.s_contains_1(file, "\\"))) and not (jexc_pending[0] and JThrowable.pending != null):
        JThrowable.jraise(IOException.new().jinit_IOException_1("Expected a local dialogue resource"))
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not GDDialogueTree.RESOURCES.containsKey_1(file))) and not (jexc_pending[0] and JThrowable.pending != null):
        JThrowable.jraise(IOException.new().jinit_IOException_1((J.jstrs("Missing dialogue file ") + J.jstrs(file))))
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN119203 = GDDialogueTree.RESOURCES.get_1(file)
    if jexc_pending[0] and JThrowable.pending != null: return
    read_1(jcN119203)
    if jexc_pending[0] and JThrowable.pending != null: return

func read_1(data):
    var tree = JSONArray.new().jinit_JSONArray_1_String(data)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.branches_pGDDialogueTree.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.kind_pGDDialogueTree = ""
    if true:
        var i = 0
        while ((i < tree.length_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var node = tree.getJSONObject_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN119500 = node.getString_1("title")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN119493 = J.s_trim_0(jcN119500)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN119524 = node.getString_1("body")
            if jexc_pending[0] and JThrowable.pending != null: return
            self.branches_pGDDialogueTree.put_2(jcN119493, jcN119524)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func condition_1(text):
    var and_ = J.s_indexOf_1(text, " and ")
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (and_ >= 0):
        var jcN119777 = J.s_substring_2(text, 0, and_)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN119765 = condition_1(jcN119777)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (jcN119765 and condition_1(J.s_substring_1(text, (((int(and_ + 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var eq = J.s_indexOf_1(text, "==")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN119943 = J.d_replace_2(((text if (eq < 0) else J.s_substring_2(text, 0, eq))), "$", "")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var key = J.s_trim_0(jcN119943)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var expected = ((eq < 0) or J.s_equalsIgnoreCase_1("true", J.s_trim_0(J.s_substring_1(text, (((int(eq + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (self.flags_pGDDialogueTree.getOrDefault_2(key, false) == expected)

func active_0():
    var jcN120265 = self.enabled_pGDDialogueTree.isEmpty_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN120265 or self.enabled_pGDDialogueTree.get_1((((int(self.enabled_pGDDialogueTree.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))

func start_2(title, frame):
    self.kind_pGDDialogueTree = ""
    if ((not self.branches_pGDDialogueTree.containsKey_1(title))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.visited_pGDDialogueTree.add_1(title)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.lines_pGDDialogueTree.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.enabled_pGDDialogueTree.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.choices_pGDDialogueTree.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.destinations_pGDDialogueTree.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.cursor_pGDDialogueTree = 0
    self.waitUntil_pGDDialogueTree = 0
    self.line_pGDDialogueTree = ""
    self.visible_pGDDialogueTree = 0
    var body = self.branches_pGDDialogueTree.get_1(title)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var at = 0
        while ((at < J.s_length_0(body))) and not (jexc_pending[0] and JThrowable.pending != null):
            var end = J.s_indexOf_2(body, 10, at)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN120815 = J.s_substring_2(body, at, (J.s_length_0(body) if (end < 0) else end))
            if jexc_pending[0] and JThrowable.pending != null: return
            var line = J.s_trim_0(jcN120815)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((not J.s_isEmpty_0(line))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.lines_pGDDialogueTree.add_1(line)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            at = (J.s_length_0(body) if (end < 0) else (((int(end + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    next_1(frame)
    if jexc_pending[0] and JThrowable.pending != null: return

func command_2(token, frame):
    var space = J.s_indexOf_1(token, 32)
    if jexc_pending[0] and JThrowable.pending != null: return
    var name = (token if (space < 0) else J.s_substring_2(token, 0, space))
    if jexc_pending[0] and JThrowable.pending != null: return
    var arguments = ("" if (space < 0) else J.s_trim_0(J.s_substring_1(token, (((int(space + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equals_1("if", name):
        var jcN122384 = active_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.enabled_pGDDialogueTree.add_1((jcN122384 and condition_1(arguments)))
        if jexc_pending[0] and JThrowable.pending != null: return
    elif ((J.s_equals_1("else", name) and (not self.enabled_pGDDialogueTree.isEmpty_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN122256 = self.enabled_pGDDialogueTree.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var prior = self.enabled_pGDDialogueTree.remove_1((((int(jcN122256 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN122321 = active_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.enabled_pGDDialogueTree.add_1((jcN122321 and (not prior)))
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    elif ((J.s_equals_1("endif", name) and (not self.enabled_pGDDialogueTree.isEmpty_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN122179 = self.enabled_pGDDialogueTree.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.enabled_pGDDialogueTree.remove_1((((int(jcN122179 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    elif active_0():
        var separator = J.s_indexOf_1(arguments, " to ")
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((J.s_equals_1("set", name) and (separator > 0))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN122031 = J.s_substring_2(arguments, 0, separator)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN122024 = J.s_replace_2(jcN122031, "$", "")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN122017 = J.s_trim_0(jcN122024)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN122099 = J.s_substring_1(arguments, (((int(separator + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN122092 = J.s_trim_0(jcN122099)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN122075 = Boolean.valueOf_1(jcN122092)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.flags_pGDDialogueTree.put_2(jcN122017, jcN122075)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif J.s_equals_1("wait", name):
            var jcN121940 = System.currentTimeMillis_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN121956 = Integer.parseInt_1(arguments)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.waitUntil_pGDDialogueTree = (jcN121940 + jcN121956)
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            if (self.called_pGDDialogueTree != frame):
                self.commands_pGDDialogueTree.clear_0()
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            self.commands_pGDDialogueTree.put_2(name, arguments)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.command_pGDDialogueTree = name
            self.parameters_pGDDialogueTree = arguments
            self.called_pGDDialogueTree = frame
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func next_1(frame):
    self.kind_pGDDialogueTree = ""
    self.choices_pGDDialogueTree.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.destinations_pGDDialogueTree.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    while ((self.cursor_pGDDialogueTree < self.lines_pGDDialogueTree.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        var jtemp10 = self.cursor_pGDDialogueTree
        self.cursor_pGDDialogueTree = J.jint(self.cursor_pGDDialogueTree + 1)
        var value = self.lines_pGDDialogueTree.get_1(jtemp10)
        if jexc_pending[0] and JThrowable.pending != null: return
        while ((J.s_startsWith_1(value, "<<") and J.s_contains_1(value, ">>"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var end = J.s_indexOf_1(value, ">>")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN122722 = J.s_substring_2(value, 2, end)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN122715 = J.s_trim_0(jcN122722)
            if jexc_pending[0] and JThrowable.pending != null: return
            command_2(jcN122715, frame)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN122787 = J.s_substring_1(value, (((int(end + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            value = J.s_trim_0(jcN122787)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN122891 = active_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if (((not jcN122891) or J.s_isEmpty_0(value))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var option = J.s_indexOf_1(value, "[[")
        if jexc_pending[0] and JThrowable.pending != null: return
        if (option > 0):
            var jcN123043 = J.s_substring_1(value, option)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.lines_pGDDialogueTree.add_2(self.cursor_pGDDialogueTree, jcN123043)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN123095 = J.s_substring_2(value, 0, option)
            if jexc_pending[0] and JThrowable.pending != null: return
            value = J.s_trim_0(jcN123095)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN123139 = J.s_startsWith_1(value, "[[")
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((jcN123139 and J.s_contains_1(value, "]]"))) and not (jexc_pending[0] and JThrowable.pending != null):
            while ((J.s_startsWith_1(value, "[[") and J.s_contains_1(value, "]]"))) and not (jexc_pending[0] and JThrowable.pending != null):
                var close = J.s_indexOf_1(value, "]]")
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN123277 = J.s_substring_2(value, 2, close)
                if jexc_pending[0] and JThrowable.pending != null: return
                var item = J.s_trim_0(jcN123277)
                if jexc_pending[0] and JThrowable.pending != null: return
                var bar = J.s_indexOf_1(item, 124)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.choices_pGDDialogueTree.add_1((item if (bar < 0) else J.s_trim_0(J.s_substring_2(item, 0, bar))))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN123502 = J.s_substring_1(item, (((int(bar + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN123495 = J.s_trim_0(jcN123502)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.destinations_pGDDialogueTree.add_1(jcN123495)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN123564 = J.s_substring_1(value, (((int(close + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                value = J.s_trim_0(jcN123564)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN123679 = self.lines_pGDDialogueTree.size_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((self.cursor_pGDDialogueTree < jcN123679) and J.d_startsWith_1(self.lines_pGDDialogueTree.get_1(self.cursor_pGDDialogueTree), "[["))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            self.kind_pGDDialogueTree = "options"
            self.selected_pGDDialogueTree = 0
            self.changed_pGDDialogueTree = frame
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        self.kind_pGDDialogueTree = "text"
        self.offsets_pGDDialogueTree.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.directives_pGDDialogueTree.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.nextDirective_pGDDialogueTree = 0
        var content = StringBuilder.new().jinit_StringBuilder_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var start = 0
        while ((start < J.s_length_0(value))) and not (jexc_pending[0] and JThrowable.pending != null):
            var open = J.s_indexOf_2(value, "<<", start)
            if jexc_pending[0] and JThrowable.pending != null: return
            var close = (J.jint(-1) if (open < 0) else J.s_indexOf_2(value, ">>", (((int(open + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if jexc_pending[0] and JThrowable.pending != null: return
            if (close < 0):
                var jcN124226 = J.s_substring_1(value, start)
                if jexc_pending[0] and JThrowable.pending != null: return
                content.append_1(jcN124226)
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN124282 = J.s_substring_2(value, start, open)
            if jexc_pending[0] and JThrowable.pending != null: return
            content.append_1(jcN124282)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN124343 = content.length_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            self.offsets_pGDDialogueTree.add_1(jcN124343)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN124392 = J.s_substring_2(value, (((int(open + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), close)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN124385 = J.s_trim_0(jcN124392)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.directives_pGDDialogueTree.add_1(jcN124385)
            if jexc_pending[0] and JThrowable.pending != null: return
            start = (((int(close + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN124524 = J.d_toString_0(content)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.line_pGDDialogueTree = jcN124524
        if jexc_pending[0] and JThrowable.pending != null: return
        self.visible_pGDDialogueTree = 0
        return
    if jexc_pending[0] and JThrowable.pending != null: return

func optionCount_0():
    return self.choices_pGDDialogueTree.size_0()

func option_1(index):
    return (self.choices_pGDDialogueTree.get_1(index) if ((index >= 0) and (index < self.choices_pGDDialogueTree.size_0())) else "")

func expression_2(function, argument):
    var jsw0 = function
    var jfall0 = false
    var parts = null
    var index = null
    var text = null
    while true:
        if jfall0 or jsw0 == "LineText":
            jfall0 = true
            return self.line_pGDDialogueTree
        if jfall0 or jsw0 == "ClippedLineText":
            jfall0 = true
            return J.s_substring_2(self.line_pGDDialogueTree, 0, self.visible_pGDDialogueTree)
        if jfall0 or jsw0 == "CommandParameter":
            jfall0 = true
            if J.s_equals_1("-1", argument):
                return self.command_pGDDialogueTree
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            parts = J.s_split_1(self.parameters_pGDDialogueTree, " ")
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            index = Integer.parseInt_1(argument)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            return (parts[index] if ((index >= 0) and (index < J.jlen(parts))) else "")
        if jfall0 or jsw0 == "VerticalOptionsList":
            jfall0 = true
            text = StringBuilder.new().jinit_StringBuilder_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if true:
                var i = 0
                while ((i < self.choices_pGDDialogueTree.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                    if (i > 0):
                        text.append_1(J.jcharstr(10))
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN125397 = self.choices_pGDDialogueTree.get_1(i)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    text.append_1((argument if (i == self.selected_pGDDialogueTree) else " ")).append_1(jcN125397)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    i = J.jint(i + 1)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            return J.d_toString_0(text)
        if jfall0 or not (jsw0 in ["LineText", "ClippedLineText", "CommandParameter", "VerticalOptionsList"]):
            jfall0 = true
            return ""
        break
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()

func select_2(index, frame):
    var count = self.choices_pGDDialogueTree.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (count == 0):
        return
    var jcN125734 = J.jrem(index, count)
    if jexc_pending[0] and JThrowable.pending != null: return
    var next = J.jrem(((((int((jcN125734) + count) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), count)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.selected_pGDDialogueTree != next):
        self.selected_pGDDialogueTree = next
        self.changed_pGDDialogueTree = frame

func runDirectives_1(frame):
    while (((self.nextDirective_pGDDialogueTree < self.offsets_pGDDialogueTree.size_0()) and (self.offsets_pGDDialogueTree.get_1(self.nextDirective_pGDDialogueTree) <= self.visible_pGDDialogueTree))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jtemp21 = self.nextDirective_pGDDialogueTree
        self.nextDirective_pGDDialogueTree = J.jint(self.nextDirective_pGDDialogueTree + 1)
        var jcN125969 = self.directives_pGDDialogueTree.get_1(jtemp21)
        if jexc_pending[0] and JThrowable.pending != null: return
        command_2(jcN125969, frame)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func saveState_0():
    var data = JSONObject.new().jinit_JSONObject_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var variables = JSONObject.new().jinit_JSONObject_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var seen = JSONObject.new().jinit_JSONObject_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    for name in J.jiterable(self.flags_pGDDialogueTree.keySet_0()):
        var jcN126332 = self.flags_pGDDialogueTree.get_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        variables.put_2_String_BasicArrayList(name, jcN126332)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    for name in J.jiterable(self.visited_pGDDialogueTree):
        seen.put_2_String_boolean(name, true)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    data.put_2_String_BasicArrayList("variables", variables)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    data.put_2_String_BasicArrayList("visited", seen)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(data)

func loadState_1(value):
    if J.s_isEmpty_0(value):
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var data = JSONObject.new().jinit_JSONObject_1_String(value)
    if jexc_pending[0] and JThrowable.pending != null: return
    var variables = data.getJSONObject_1("variables")
    if jexc_pending[0] and JThrowable.pending != null: return
    var seen = data.getJSONObject_1("visited")
    if jexc_pending[0] and JThrowable.pending != null: return
    self.flags_pGDDialogueTree.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.visited_pGDDialogueTree.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    for key in J.jiterable(variables.keysAsArray_0()):
        var jcN126913 = J.d_toString_0(key)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN126970 = J.d_toString_0(key)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN126953 = variables.get_1(jcN126970)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN126946 = J.d_toString_0(jcN126953)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN126929 = Boolean.valueOf_1(jcN126946)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.flags_pGDDialogueTree.put_2(jcN126913, jcN126929)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    for key in J.jiterable(seen.keysAsArray_0()):
        var jcN127095 = J.d_toString_0(key)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN127078 = seen.get_1(jcN127095)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN127071 = J.d_toString_0(jcN127078)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (Boolean.parseBoolean_1(jcN127071)) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN127144 = J.d_toString_0(key)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.visited_pGDDialogueTree.add_1(jcN127144)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func execute_3(instruction, type, frame):
    var jsw1 = type
    var jfall1 = false
    var requested = null
    var path = null
    var owner = null
    while true:
        if jfall1 or jsw1 == "KeyPressed":
            jfall1 = true
            var jrN127315 = instruction.state
            var jcN127333 = instruction.p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return jrN127315.held_1(jcN127333)
        if jfall1 or jsw1 == "KeyReleased":
            jfall1 = true
            var jrN127385 = instruction.state
            var jcN127403 = instruction.p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return jrN127385.justReleased_1(jcN127403)
        if jfall1 or jsw1 == "LoadDialogueFromJsonFile":
            jfall1 = true
            var jcN127460 = instruction.p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            load_1(jcN127460)
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "StartDialogueFromBranch":
            jfall1 = true
            var jcN127537 = instruction.p_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN127520 = instruction.text_1(jcN127537)
            if jexc_pending[0] and JThrowable.pending != null: return false
            start_2(jcN127520, frame)
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "IsDialogueRunning":
            jfall1 = true
            return (not J.s_isEmpty_0(self.kind_pGDDialogueTree))
        if jfall1 or jsw1 == "IsDialogueLineType":
            jfall1 = true
            var jcN127676 = instruction.p_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN127659 = instruction.text_1(jcN127676)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return J.s_equals_1(self.kind_pGDDialogueTree, jcN127659)
        if jfall1 or jsw1 == "IsCommandCalled":
            jfall1 = true
            var jcN127755 = instruction.p_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            requested = instruction.text_1(jcN127755)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((self.called_pGDDialogueTree != frame) or (not self.commands_pGDDialogueTree.containsKey_1(requested)))) and not (jexc_pending[0] and JThrowable.pending != null):
                return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.command_pGDDialogueTree = requested
            var jcN127925 = self.commands_pGDDialogueTree.get_1(requested)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.parameters_pGDDialogueTree = jcN127925
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall1 or jsw1 == "GoToNextLine":
            jfall1 = true
            next_1(frame)
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "HasClippedTextScrollingCompleted":
            jfall1 = true
            return (self.visible_pGDDialogueTree >= J.s_length_0(self.line_pGDDialogueTree))
        if jfall1 or jsw1 == "CompleteClippedTextScrolling":
            jfall1 = true
            var jcN128099 = J.s_length_0(self.line_pGDDialogueTree)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.visible_pGDDialogueTree = jcN128099
            if jexc_pending[0] and JThrowable.pending != null: return false
            runDirectives_1(frame)
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "ScrollClippedText":
            jfall1 = true
            var jcN128187 = J.s_length_0(self.line_pGDDialogueTree)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((self.visible_pGDDialogueTree < jcN128187) and (System.currentTimeMillis_0() >= self.waitUntil_pGDDialogueTree))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jtemp24 = self.visible_pGDDialogueTree
                self.visible_pGDDialogueTree = J.jint(self.visible_pGDDialogueTree + 1)
                var first = J.s_charAt_1(self.line_pGDDialogueTree, jtemp24)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((((first >= 0xd800) and (first <= 0xdbff)) and (self.visible_pGDDialogueTree < J.s_length_0(self.line_pGDDialogueTree)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.visible_pGDDialogueTree = J.jint(self.visible_pGDDialogueTree + 1)
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                runDirectives_1(frame)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "SelectPreviousOption":
            jfall1 = true
            select_2((((int(self.selected_pGDDialogueTree - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), frame)
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "SelectNextOption":
            jfall1 = true
            select_2((((int(self.selected_pGDDialogueTree + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), frame)
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "SelectOption":
            jfall1 = true
            var jcN128619 = instruction.n_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            select_2(J.jd2i(jcN128619), frame)
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "ConfirmSelectOption":
            jfall1 = true
            if ((not self.destinations_pGDDialogueTree.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN128724 = self.destinations_pGDDialogueTree.get_1(self.selected_pGDDialogueTree)
                if jexc_pending[0] and JThrowable.pending != null: return false
                start_2(jcN128724, frame)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "HasSelectedOptionChanged":
            jfall1 = true
            return (frame == self.changed_pGDDialogueTree)
        if jfall1 or jsw1 == "WasBranchVisited":
            jfall1 = true
            var jcN128874 = instruction.p_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN128857 = instruction.text_1(jcN128874)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return self.visited_pGDDialogueTree.contains_1(jcN128857)
        if jfall1 or jsw1 == "SetBooleanVariable":
            jfall1 = true
            var jcN128958 = instruction.p_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN128941 = instruction.text_1(jcN128958)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN129000 = instruction.p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN128983 = Boolean.valueOf_1(jcN129000)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.flags_pGDDialogueTree.put_2(jcN128941, jcN128983)
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "CompareDialogueStateBooleanVariable":
            jfall1 = true
            var jcN129091 = instruction.p_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN129074 = instruction.text_1(jcN129091)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN129054 = self.flags_pGDDialogueTree.getOrDefault_2(jcN129074, false)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN129139 = instruction.p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return J.jsame(jcN129054, Boolean.parseBoolean_1(jcN129139))
        if jfall1 or jsw1 == "SaveState":
            jfall1 = true
            var jrN129192 = instruction.variables
            var jcN129227 = instruction.p_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN129210 = instruction.owner_1(jcN129227)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN129252 = instruction.p_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN129275 = saveState_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            jrN129192.set_3(jcN129210, jcN129252, jcN129275)
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "LoadState":
            jfall1 = true
            path = instruction.p_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            owner = instruction.owner_1(path)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if instruction.variables.has_2(owner, path):
                var jcN129499 = instruction.variables.get_2(owner, path)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN129492 = J.d_toString_0(jcN129499)
                if jexc_pending[0] and JThrowable.pending != null: return false
                loadState_1(jcN129492)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "ClearState":
            jfall1 = true
            self.flags_pGDDialogueTree.clear_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.visited_pGDDialogueTree.clear_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or not (jsw1 in ["KeyPressed", "KeyReleased", "LoadDialogueFromJsonFile", "StartDialogueFromBranch", "IsDialogueRunning", "IsDialogueLineType", "IsCommandCalled", "GoToNextLine", "HasClippedTextScrollingCompleted", "CompleteClippedTextScrolling", "ScrollClippedText", "SelectPreviousOption", "SelectNextOption", "SelectOption", "ConfirmSelectOption", "HasSelectedOptionChanged", "WasBranchVisited", "SetBooleanVariable", "CompareDialogueStateBooleanVariable", "SaveState", "LoadState", "ClearState"]):
            jfall1 = true
            return false
        break
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

