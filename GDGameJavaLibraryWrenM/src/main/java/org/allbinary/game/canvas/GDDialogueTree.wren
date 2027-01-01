// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
class GDDialogueTree is JObject {
  javaClassName { "org.allbinary.game.canvas.GDDialogueTree" }

    static RESOURCES {
    if (__RESOURCES_set == null) {
      __RESOURCES_set = true
      __RESOURCES = HashMap.new()
    }
    return __RESOURCES
  }
  static RESOURCES=(value) {
    __RESOURCES_set = true
    __RESOURCES = value
  }
    static HEX { "0123456789abcdef" }
  branches { _branches }
  branches=(value) { _branches = value }
  visited { _visited }
  visited=(value) { _visited = value }
  flags { _flags }
  flags=(value) { _flags = value }
  lines { _lines }
  lines=(value) { _lines = value }
  choices { _choices }
  choices=(value) { _choices = value }
  destinations { _destinations }
  destinations=(value) { _destinations = value }
  enabled { _enabled }
  enabled=(value) { _enabled = value }
  offsets { _offsets }
  offsets=(value) { _offsets = value }
  directives { _directives }
  directives=(value) { _directives = value }
  commands { _commands }
  commands=(value) { _commands = value }
  nextDirective { _nextDirective }
  nextDirective=(value) { _nextDirective = value }
  kind { _kind }
  kind=(value) { _kind = value }
  line { _line }
  line=(value) { _line = value }
  command { _command }
  command=(value) { _command = value }
  parameters { _parameters }
  parameters=(value) { _parameters = value }
  cursor { _cursor }
  cursor=(value) { _cursor = value }
  visible { _visible }
  visible=(value) { _visible = value }
  selected { _selected }
  selected=(value) { _selected = value }
  changed { _changed }
  changed=(value) { _changed = value }
  called { _called }
  called=(value) { _called = value }
  waitUntil { _waitUntil }
  waitUntil=(value) { _waitUntil = value }

  initZeroes_GDDialogueTree() {
    _branches = null
    _visited = null
    _flags = null
    _lines = null
    _choices = null
    _destinations = null
    _enabled = null
    _offsets = null
    _directives = null
    _commands = null
    _nextDirective = 0
    _kind = null
    _line = null
    _command = null
    _parameters = null
    _cursor = 0
    _visible = 0
    _selected = 0
    _changed = 0
    _called = 0
    _waitUntil = 0
  }
  initFields_GDDialogueTree() {
        _branches = HashMap.new()
        _visited = HashSet.new()
        _flags = HashMap.new()
        _lines = ArrayList.new()
        _choices = ArrayList.new()
        _destinations = ArrayList.new()
        _enabled = ArrayList.new()
        _offsets = ArrayList.new()
        _directives = ArrayList.new()
        _commands = HashMap.new()
        
        _kind = ""
        _line = ""
        _command = ""
        _parameters = ""
        
        
        
        _changed = -1
        _called = -1
        
  }

  construct new() {
    initZeroes_GDDialogueTree()
    super()
    initFields_GDDialogueTree()
  }
    

    static register(name, chunks) {
        var count = 0
        for (chunk in JR.iterable(chunks)) {
            if (((JR.and(JR.length(chunk), 1)) != 0)) {
                Fiber.abort(JR.exception("IOException", "Incomplete dialogue data"))
            }
            count = JR.i32(count + JR.idiv(JR.length(chunk), 2))
        }
        var bytes = List.filled(count, 0)
        var index = 0
        for (chunk in JR.iterable(chunks)) {
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 2)
                    }
                    jfirst = false
                    if (!((i < JR.length(chunk)))) break
                var high = JR.indexOf(GDDialogueTree.HEX, JR.charAt(chunk, i))
                var low = JR.indexOf(GDDialogueTree.HEX, JR.charAt(chunk, JR.i32(i + 1)))
                if (((high < 0) || (low < 0))) {
                    Fiber.abort(JR.exception("IOException", "Invalid dialogue data"))
                }
                bytes[Fn.new {
var jold = index
index = JR.i32(jold + 1)
return jold
}.call()] = JR.i8((JR.or((JR.shl(high, 4)), low)))
                }
            }
        }
        GDDialogueTree.RESOURCES.put(name, JR.fromChars(bytes, "UTF-8"))
    }
    

    load(file) {
        if (((((file.isEmpty || file.contains("..")) || file.contains(":")) || file.contains("/")) || file.contains("\\"))) {
            Fiber.abort(JR.exception("IOException", "Expected a local dialogue resource"))
        }
        if (!GDDialogueTree.RESOURCES.containsKey(file)) {
            Fiber.abort(JR.exception("IOException", "Missing dialogue file " + JR.str(file)))
        }
        this.read(GDDialogueTree.RESOURCES.get(file))
    }
    

    read(data) {
        var tree = JSONArray.new(data)
        _branches.clear()
        _kind = ""
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < JR.length(tree)))) break
            var node = tree.getJSONObject(i)
            _branches.put(node.getString("title").trim(), node.getString("body"))
            }
        }
    }
    

    condition(text) {
        var and = JR.indexOf(text, " and ")
        if ((and >= 0)) {
            return (this.condition(JR.substring(text, 0, and)) && this.condition(JR.substring(text, JR.i32(and + 5))))
        }
        var eq = JR.indexOf(text, "==")
        var key = (((eq < 0) ? text : JR.substring(text, 0, eq))).replace("$", "").trim()
        var expected = ((eq < 0) || JR.equalsIgnoreCase("true", JR.substring(text, JR.i32(eq + 2)).trim()))
        return (_flags.getOrDefault(key, false) == expected)
    }
    

    active() {
        return (_enabled.isEmpty() || _enabled.get(JR.i32(_enabled.size() - 1)))
    }
    

    start(title, frame) {
        _kind = ""
        if (!_branches.containsKey(title)) {
            return
        }
        _visited.add(title)
        _lines.clear()
        _enabled.clear()
        _choices.clear()
        _destinations.clear()
        _cursor = 0
        _waitUntil = 0
        _line = ""
        _visible = 0
        var body = _branches.get(title)
        if (true) {
            var at = 0
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((at < JR.length(body)))) break
            var end = JR.indexOf(body, "\n".bytes[0], at)
            var line = JR.substring(body, at, ((end < 0) ? JR.length(body) : end)).trim()
            if (!line.isEmpty) {
                _lines.add(line)
            }
            at = ((end < 0) ? JR.length(body) : JR.i32(end + 1))
            }
        }
        this.next(frame)
    }
    

    command(token, frame) {
        var space = JR.indexOf(token, " ".bytes[0])
        var name = ((space < 0) ? token : JR.substring(token, 0, space))
        var arguments = ((space < 0) ? "" : JR.substring(token, JR.i32(space + 1)).trim())
        if (JR.objectEquals("if", name)) {
            _enabled.add((this.active() && this.condition(arguments)))
        } else if ((JR.objectEquals("else", name) && !_enabled.isEmpty())) {
            var prior = _enabled.remove(JR.i32(_enabled.size() - 1))
            _enabled.add((this.active() && !prior))
        } else if ((JR.objectEquals("endif", name) && !_enabled.isEmpty())) {
            _enabled.remove(JR.i32(_enabled.size() - 1))
        } else if (this.active()) {
            var separator = JR.indexOf(arguments, " to ")
            if ((JR.objectEquals("set", name) && (separator > 0))) {
                _flags.put(JR.replace(JR.substring(arguments, 0, separator), "$", "").trim(), (JR.substring(arguments, JR.i32(separator + 4)).trim() == "true"))
            } else if (JR.objectEquals("wait", name)) {
                _waitUntil = JR.i64(JR.currentTimeMillis() + JR.parseInt(arguments, 10))
            } else {
                if ((_called != frame)) {
                    _commands.clear()
                }
                _commands.put(name, arguments)
                _command = name
                _parameters = arguments
                _called = frame
            }
        }
    }
    

    next(frame) {
        _kind = ""
        _choices.clear()
        _destinations.clear()
        while ((_cursor < _lines.size())) {
            var value = _lines.get(Fn.new {
var jold = _cursor
_cursor = JR.i32(jold + 1)
return jold
}.call())
            while ((value.startsWith("<<") && value.contains(">>"))) {
                var end = JR.indexOf(value, ">>")
                this.command(JR.substring(value, 2, end).trim(), frame)
                value = JR.substring(value, JR.i32(end + 2)).trim()
            }
            if ((!this.active() || value.isEmpty)) {
                continue
            }
            var option = JR.indexOf(value, "[[")
            if ((option > 0)) {
                _lines.add(_cursor, JR.substring(value, option))
                value = JR.substring(value, 0, option).trim()
            }
            if ((value.startsWith("[[") && value.contains("]]"))) {
                while ((value.startsWith("[[") && value.contains("]]"))) {
                    var close = JR.indexOf(value, "]]")
                    var item = JR.substring(value, 2, close).trim()
                    var bar = JR.indexOf(item, "|".bytes[0])
                    _choices.add(((bar < 0) ? item : JR.substring(item, 0, bar).trim()))
                    _destinations.add(JR.substring(item, JR.i32(bar + 1)).trim())
                    value = JR.substring(value, JR.i32(close + 2)).trim()
                }
                if (((_cursor < _lines.size()) && _lines.get(_cursor).startsWith("[["))) {
                    continue
                }
                _kind = "options"
                _selected = 0
                _changed = frame
                return
            }
            _kind = "text"
            _offsets.clear()
            _directives.clear()
            _nextDirective = 0
            var content = StringBuilder.new()
            var start = 0
            while ((start < JR.length(value))) {
                var open = JR.indexOf(value, "<<", start)
                var close = ((open < 0) ? -1 : JR.indexOf(value, ">>", JR.i32(open + 2)))
                if ((close < 0)) {
                    content.append(JR.substring(value, start))
                    break
                }
                content.append(JR.substring(value, start, open))
                _offsets.add(JR.length(content))
                _directives.add(JR.substring(value, JR.i32(open + 2), close).trim())
                start = JR.i32(close + 2)
            }
            _line = JR.objectString(content)
            _visible = 0
            return
        }
    }
    

    optionCount() {
        return _choices.size()
    }
    

    option(index) {
        return (((index >= 0) && (index < _choices.size())) ? _choices.get(index) : "")
    }
    

    expression(function, argument) {
        if (true) {
        var parts = null
                var index = null
                var text = null
                var jswitch0 = function
        if (jswitch0 == "LineText") {
                return _line
        } else if (jswitch0 == "ClippedLineText") {
                return JR.substring(_line, 0, _visible)
        } else if (jswitch0 == "CommandParameter") {
                if (JR.objectEquals("-1", argument)) {
                    return _command
                }
                parts = JR.split(_parameters, " ")
                index = JR.parseInt(argument, 10)
                return (((index >= 0) && (index < parts.count)) ? parts[index] : "")
        } else if (jswitch0 == "VerticalOptionsList") {
                text = StringBuilder.new()
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < _choices.size()))) break
                    if ((i > 0)) {
                        text.append(JR.chr("\n".bytes[0]))
                    }
                    text.append(((i == _selected) ? argument : " ")).append(_choices.get(i))
                    }
                }
                return JR.objectString(text)
        } else {
                return ""
        }
        }
    }
    

    select(index, frame) {
        var count = _choices.size()
        if ((count == 0)) {
            return
        }
        var next = JR.irem((JR.i32((JR.irem(index, count)) + count)), count)
        if ((_selected != next)) {
            _selected = next
            _changed = frame
        }
    }
    

    runDirectives(frame) {
        while (((_nextDirective < _offsets.size()) && (_offsets.get(_nextDirective) <= _visible))) {
            this.command(_directives.get(Fn.new {
var jold = _nextDirective
_nextDirective = JR.i32(jold + 1)
return jold
}.call()), frame)
        }
    }
    

    saveState() {
        var data = JSONObject.new()
        var variables = JSONObject.new()
        var seen = JSONObject.new()
        for (name in JR.iterable(_flags.keySet())) {
            variables.put(name, _flags.get(name))
        }
        for (name in JR.iterable(_visited)) {
            seen.put(name, true)
        }
        data.put("variables", variables)
        data.put("visited", seen)
        return JR.objectString(data)
    }
    

    loadState(value) {
        if (value.isEmpty) {
            return
        }
        var data = JSONObject.new(value)
        var variables = data.getJSONObject("variables")
        var seen = data.getJSONObject("visited")
        _flags.clear()
        _visited.clear()
        for (key in JR.iterable(variables.keysAsArray())) {
            _flags.put(JR.objectString(key), (JR.objectString(variables.get(JR.objectString(key))) == "true"))
        }
        for (key in JR.iterable(seen.keysAsArray())) {
            if ((JR.objectString(seen.get(JR.objectString(key))) == "true")) {
                _visited.add(JR.objectString(key))
            }
        }
    }
    

    execute(instruction, type, frame) {
        if (true) {
        var requested = null
                var path = null
                var owner = null
                var jswitch1 = type
        if (jswitch1 == "KeyPressed") {
                return instruction.state.held(instruction.p(1))
        } else if (jswitch1 == "KeyReleased") {
                return instruction.state.justReleased(instruction.p(1))
        } else if (jswitch1 == "LoadDialogueFromJsonFile") {
                this.load(instruction.p(1))
                
        } else if (jswitch1 == "StartDialogueFromBranch") {
                this.start(instruction.text(instruction.p(0)), frame)
                
        } else if (jswitch1 == "IsDialogueRunning") {
                return !_kind.isEmpty
        } else if (jswitch1 == "IsDialogueLineType") {
                return JR.objectEquals(_kind, instruction.text(instruction.p(0)))
        } else if (jswitch1 == "IsCommandCalled") {
                requested = instruction.text(instruction.p(0))
                if (((_called != frame) || !_commands.containsKey(requested))) {
                    return false
                }
                _command = requested
                _parameters = _commands.get(requested)
                return true
        } else if (jswitch1 == "GoToNextLine") {
                this.next(frame)
                
        } else if (jswitch1 == "HasClippedTextScrollingCompleted") {
                return (_visible >= JR.length(_line))
        } else if (jswitch1 == "CompleteClippedTextScrolling") {
                _visible = JR.length(_line)
                this.runDirectives(frame)
                
        } else if (jswitch1 == "ScrollClippedText") {
                if (((_visible < JR.length(_line)) && (JR.currentTimeMillis() >= _waitUntil))) {
                    var first = JR.charAt(_line, Fn.new {
var jold = _visible
_visible = JR.i32(jold + 1)
return jold
}.call())
                    if ((((first >= 0xd800) && (first <= 0xdbff)) && (_visible < JR.length(_line)))) {
                        _visible = JR.i32(_visible + 1)
                    }
                    this.runDirectives(frame)
                }
                
        } else if (jswitch1 == "SelectPreviousOption") {
                this.select(JR.i32(_selected - 1), frame)
                
        } else if (jswitch1 == "SelectNextOption") {
                this.select(JR.i32(_selected + 1), frame)
                
        } else if (jswitch1 == "SelectOption") {
                this.select(JR.d2i(instruction.n(0)), frame)
                
        } else if (jswitch1 == "ConfirmSelectOption") {
                if (!_destinations.isEmpty()) {
                    this.start(_destinations.get(_selected), frame)
                }
                
        } else if (jswitch1 == "HasSelectedOptionChanged") {
                return (frame == _changed)
        } else if (jswitch1 == "WasBranchVisited") {
                return _visited.contains(instruction.text(instruction.p(0)))
        } else if (jswitch1 == "SetBooleanVariable") {
                _flags.put(instruction.text(instruction.p(0)), (instruction.p(1) == "true"))
                
        } else if (jswitch1 == "CompareDialogueStateBooleanVariable") {
                return (_flags.getOrDefault(instruction.text(instruction.p(0)), false) == (instruction.p(1) == "true"))
        } else if (jswitch1 == "SaveState") {
                instruction.variables.set(instruction.owner(instruction.p(0)), instruction.p(0), this.saveState())
                
        } else if (jswitch1 == "LoadState") {
                path = instruction.p(0)
                owner = instruction.owner(path)
                if (instruction.variables.has(owner, path)) {
                    this.loadState(JR.objectString(instruction.variables.get(owner, path)))
                }
                
        } else if (jswitch1 == "ClearState") {
                _flags.clear()
                _visited.clear()
                
        } else {
                return false
        }
        }
        return true
    }
}

import "../../../../java/io/IOException" for IOException
import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/HashMap" for HashMap
import "../../../../java/util/HashSet" for HashSet
import "../../../../org/json/me/JSONArray" for JSONArray
import "../../../../org/json/me/JSONObject" for JSONObject
import "../../../../java/lang/StringBuilder" for StringBuilder

