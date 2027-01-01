/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.io.IOException
import _root_.java.util.ArrayList
import _root_.java.util.HashMap
import _root_.java.util.HashSet
import _root_.org.json.me.JSONArray
import _root_.org.json.me.JSONObject

/** Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. */
final class GDDialogueTree {
    import _root_.org.allbinary.game.canvas.GDDialogueTree.{*}

    private val branches : HashMap[String, String] = new HashMap[String, String]()

    private val visited : HashSet[String] = new HashSet[String]()

    private val flags : HashMap[String, _root_.java.lang.Boolean] = new HashMap[String, _root_.java.lang.Boolean]()

    private val lines : ArrayList[String] = new ArrayList[String]()

    private val choices : ArrayList[String] = new ArrayList[String]()

    private val destinations : ArrayList[String] = new ArrayList[String]()

    private val enabled : ArrayList[_root_.java.lang.Boolean] = new ArrayList[_root_.java.lang.Boolean]()

    private val offsets : ArrayList[Integer] = new ArrayList[Integer]()

    private val directives : ArrayList[String] = new ArrayList[String]()

    private val commands : HashMap[String, String] = new HashMap[String, String]()

    private var nextDirective : Int = scala.compiletime.uninitialized

    private var kind : String = ""

    private var line : String = ""

    private var command_GDDialogueTree : String = ""

    private var parameters : String = ""

    private var cursor : Int = scala.compiletime.uninitialized

    private var visible : Int = scala.compiletime.uninitialized

    private var selected : Int = scala.compiletime.uninitialized

    private var changed : Long = -1

    private var called : Long = -1

    private var waitUntil : Long = scala.compiletime.uninitialized

    def load(file : String) : Unit = {
        if ((((file.isEmpty() || file.contains("..")) || file.contains(":")) || file.contains("/")) || file.contains("\\")) {
            throw new IOException("Expected a local dialogue resource")
        }
        if (!GDDialogueTree.RESOURCES.containsKey(file)) {
            throw new IOException("Missing dialogue file " + file)
        }
        this.read(GDDialogueTree.RESOURCES.get(file))
    }

    def read(data : String) : Unit = {
        val tree : JSONArray = new JSONArray(data)
        this.branches.clear()
        this.kind = ""

        {
            var i : Int = 0
            while (i < tree.length()) {
                val node : JSONObject = tree.getJSONObject(i)
                this.branches.put(node.getString("title").trim(), node.getString("body"))
                i += 1
            }
        }
    }

    private def condition(text : String) : Boolean = {
        val and : Int = text.indexOf(" and ")
        if (and >= 0) {
            return this.condition(text.substring(0, and)) && this.condition(text.substring(and + 5))
        }
        val eq : Int = text.indexOf("==")
        val key : String = ((if (eq < 0) text else text.substring(0, eq))).replace("$", "").trim()
        val expected : Boolean = (eq < 0) || "true".equalsIgnoreCase(text.substring(eq + 2).trim())
        return this.flags.getOrDefault(key, _root_.java.lang.Boolean.valueOf(false)) == expected
    }

    private def active() : Boolean = {
        return this.enabled.isEmpty() || this.enabled.get(this.enabled.size() - 1)
    }

    def start(title : String, frame : Long) : Unit = {
        this.kind = ""
        if (!this.branches.containsKey(title)) {
            return
        }
        this.visited.add(title)
        this.lines.clear()
        this.enabled.clear()
        this.choices.clear()
        this.destinations.clear()
        this.cursor = 0
        this.waitUntil = 0
        this.line = ""
        this.visible = 0
        val body : String = this.branches.get(title)

        {
            var at : Int = 0
            while (at < body.length()) {
                val end : Int = body.indexOf('\n', at)
                val line : String = body.substring(at, (if (end < 0) body.length() else end)).trim()
                if (!line.isEmpty()) {
                    this.lines.add(line)
                }
                at = (if (end < 0) body.length() else end + 1)
            }
        }
        this.next(frame)
    }

    private def command(token : String, frame : Long) : Unit = {
        val space : Int = token.indexOf(' ')
        val name : String = (if (space < 0) token else token.substring(0, space))
        val arguments : String = (if (space < 0) "" else token.substring(space + 1).trim())
        if ("if".equals(name)) {
            this.enabled.add(_root_.java.lang.Boolean.valueOf(this.active() && this.condition(arguments)))
        } else if ("else".equals(name) && !this.enabled.isEmpty()) {
            val prior : Boolean = this.enabled.remove(this.enabled.size() - 1)
            this.enabled.add(_root_.java.lang.Boolean.valueOf(this.active() && !prior))
        } else if ("endif".equals(name) && !this.enabled.isEmpty()) {
            this.enabled.remove(this.enabled.size() - 1)
        } else if (this.active()) {
            val separator : Int = arguments.indexOf(" to ")
            if ("set".equals(name) && (separator > 0)) {
                this.flags.put(arguments.substring(0, separator).replace("$", "").trim(), _root_.java.lang.Boolean.valueOf(arguments.substring(separator + 4).trim()))
            } else if ("wait".equals(name)) {
                this.waitUntil = System.currentTimeMillis() + Integer.parseInt(arguments)
            } else {
                if (this.called != frame) {
                    this.commands.clear()
                }
                this.commands.put(name, arguments)
                this.command_GDDialogueTree = name
                this.parameters = arguments
                this.called = frame
            }
        }
    }

    def next(frame : Long) : Unit = {
        this.kind = ""
        this.choices.clear()
        this.destinations.clear()

        {
            while (this.cursor < this.lines.size()) {
                scala.util.boundary { (continue_N86159 : scala.util.boundary.Label[Unit]) ?=>
                    var value : String = this.lines.get({ val value_N86198 = this.cursor; this.cursor += 1; value_N86198 })

                    {
                        while (value.startsWith("<<") && value.contains(">>")) {
                            val end : Int = value.indexOf(">>")
                            this.command(value.substring(2, end).trim(), frame)
                            value = value.substring(end + 2).trim()
                        }
                    }
                    if (!this.active() || value.isEmpty()) {
                        scala.util.boundary.break()(using continue_N86159)
                    }
                    val option : Int = value.indexOf("[[")
                    if (option > 0) {
                        this.lines.add(this.cursor, value.substring(option))
                        value = value.substring(0, option).trim()
                    }
                    if (value.startsWith("[[") && value.contains("]]")) {

                        {
                            while (value.startsWith("[[") && value.contains("]]")) {
                                val close : Int = value.indexOf("]]")
                                val item : String = value.substring(2, close).trim()
                                val bar : Int = item.indexOf('|')
                                this.choices.add((if (bar < 0) item else item.substring(0, bar).trim()))
                                this.destinations.add(item.substring(bar + 1).trim())
                                value = value.substring(close + 2).trim()
                            }
                        }
                        if ((this.cursor < this.lines.size()) && this.lines.get(this.cursor).startsWith("[[")) {
                            scala.util.boundary.break()(using continue_N86159)
                        }
                        this.kind = "options"
                        this.selected = 0
                        this.changed = frame
                        return
                    }
                    this.kind = "text"
                    // Inline commands occupy no visible characters. Execute them at their character offset.
                    this.offsets.clear()
                    this.directives.clear()
                    this.nextDirective = 0
                    val content : _root_.java.lang.StringBuilder = new _root_.java.lang.StringBuilder()
                    var start : Int = 0

                    {
                        scala.util.boundary { (break_N87605 : scala.util.boundary.Label[Unit]) ?=>
                            while (start < value.length()) {
                                val open : Int = value.indexOf("<<", start)
                                val close : Int = (if (open < 0) -1 else value.indexOf(">>", open + 2))
                                if (close < 0) {
                                    content.append(value.substring(start))
                                    scala.util.boundary.break()(using break_N87605)
                                }
                                content.append(value.substring(start, open))
                                this.offsets.add(Integer.valueOf(content.length()))
                                this.directives.add(value.substring(open + 2, close).trim())
                                start = close + 2
                            }
                        }
                    }
                    this.line = content.toString()
                    this.visible = 0
                    return
                }
            }
        }
    }

    def optionCount() : Int = {
        return this.choices.size()
    }

    def option(index : Int) : String = {
        return (if ((index >= 0) && (index < this.choices.size())) this.choices.get(index) else "")
    }

    def expression(function : String, argument : String) : String = {
        function match {
            case "LineText" => {
                return this.line
            }
            case "ClippedLineText" => {
                return this.line.substring(0, this.visible)
            }
            case "CommandParameter" => {
                if ("-1".equals(argument)) {
                    return this.command_GDDialogueTree
                }
                val parts : Array[String] = this.parameters.split(" ")
                val index : Int = Integer.parseInt(argument)
                return (if ((index >= 0) && (index < parts.length)) parts(index) else "")
            }
            case "VerticalOptionsList" => {
                val text : _root_.java.lang.StringBuilder = new _root_.java.lang.StringBuilder()

                {
                    var i : Int = 0
                    while (i < this.choices.size()) {
                        if (i > 0) {
                            text.append('\n')
                        }
                        text.append((if (i == this.selected) argument else " ")).append(this.choices.get(i))
                        i += 1
                    }
                }
                return text.toString()
            }
            case _ => {
                return ""
            }
        }
        throw new IllegalStateException()
    }

    private def select(index : Int, frame : Long) : Unit = {
        val count : Int = this.choices.size()
        if (count == 0) {
            return
        }
        val next : Int = ((index % count) + count) % count
        if (this.selected != next) {
            this.selected = next
            this.changed = frame
        }
    }

    private def runDirectives(frame : Long) : Unit = {

        {
            while ((this.nextDirective < this.offsets.size()) && (this.offsets.get(this.nextDirective) <= this.visible)) {
                this.command(this.directives.get({ val value_N89582 = this.nextDirective; this.nextDirective += 1; value_N89582 }), frame)
            }
        }
    }

    private def saveState() : String = {
        val data : JSONObject = new JSONObject()
        val variables : JSONObject = new JSONObject()
        val seen : JSONObject = new JSONObject()

        {
            val iterator_N89889 = this.flags.keySet().iterator()
            while (iterator_N89889.hasNext()) {
                val name : String = iterator_N89889.next().asInstanceOf[String]
                variables.put(name, this.flags.get(name))
            }
        }

        {
            val iterator_N90010 = this.visited.iterator()
            while (iterator_N90010.hasNext()) {
                val name : String = iterator_N90010.next().asInstanceOf[String]
                seen.put(name, true)
            }
        }
        data.put("variables", variables)
        data.put("visited", seen)
        return data.toString()
    }

    private def loadState(value : String) : Unit = {
        if (value.isEmpty()) {
            return
        }
        val data : JSONObject = new JSONObject(value)
        val variables : JSONObject = data.getJSONObject("variables")
        val seen : JSONObject = data.getJSONObject("visited")
        this.flags.clear()
        this.visited.clear()

        {
            val array_N90475 = variables.keysAsArray()
            var index_N90475 : Int = 0
            while (index_N90475 < array_N90475.length) {
                val key : Object = array_N90475(index_N90475)
                index_N90475 += 1
                this.flags.put(key.toString(), _root_.java.lang.Boolean.valueOf(variables.get(key.toString()).toString()))
            }
        }

        {
            val array_N90636 = seen.keysAsArray()
            var index_N90636 : Int = 0
            while (index_N90636 < array_N90636.length) {
                val key : Object = array_N90636(index_N90636)
                index_N90636 += 1
                if (_root_.java.lang.Boolean.parseBoolean(seen.get(key.toString()).toString())) {
                    this.visited.add(key.toString())
                }
            }
        }
    }

    def execute(instruction : GDInstruction, `type` : String, frame : Long) : Boolean = {
        `type` match {
            case "KeyPressed" => {
                return instruction.state.held(instruction.p(1))
            }
            case "KeyReleased" => {
                return instruction.state.justReleased(instruction.p(1))
            }
            case "LoadDialogueFromJsonFile" => {
                this.load(instruction.p(1))

            }
            case "StartDialogueFromBranch" => {
                this.start(instruction.text(instruction.p(0)), frame)

            }
            case "IsDialogueRunning" => {
                return !this.kind.isEmpty()
            }
            case "IsDialogueLineType" => {
                return this.kind.equals(instruction.text(instruction.p(0)))
            }
            case "IsCommandCalled" => {
                val requested : String = instruction.text(instruction.p(0))
                if ((this.called != frame) || !this.commands.containsKey(requested)) {
                    return false
                }
                this.command_GDDialogueTree = requested
                this.parameters = this.commands.get(requested)
                return true
            }
            case "GoToNextLine" => {
                this.next(frame)

            }
            case "HasClippedTextScrollingCompleted" => {
                return this.visible >= this.line.length()
            }
            case "CompleteClippedTextScrolling" => {
                this.visible = this.line.length()
                this.runDirectives(frame)

            }
            case "ScrollClippedText" => {
                if ((this.visible < this.line.length()) && (System.currentTimeMillis() >= this.waitUntil)) {
                    val first : Char = this.line.charAt({ val value_N91876 = this.visible; this.visible += 1; value_N91876 })
                    if (((first >= 0xd800) && (first <= 0xdbff)) && (this.visible < this.line.length())) {
                        this.visible += 1
                    }
                    this.runDirectives(frame)
                }

            }
            case "SelectPreviousOption" => {
                this.select(this.selected - 1, frame)

            }
            case "SelectNextOption" => {
                this.select(this.selected + 1, frame)

            }
            case "SelectOption" => {
                this.select(instruction.n(0).toInt, frame)

            }
            case "ConfirmSelectOption" => {
                if (!this.destinations.isEmpty()) {
                    this.start(this.destinations.get(this.selected), frame)
                }

            }
            case "HasSelectedOptionChanged" => {
                return frame == this.changed
            }
            case "WasBranchVisited" => {
                return this.visited.contains(instruction.text(instruction.p(0)))
            }
            case "SetBooleanVariable" => {
                this.flags.put(instruction.text(instruction.p(0)), _root_.java.lang.Boolean.valueOf(instruction.p(1)))

            }
            case "CompareDialogueStateBooleanVariable" => {
                return this.flags.getOrDefault(instruction.text(instruction.p(0)), _root_.java.lang.Boolean.valueOf(false)) == _root_.java.lang.Boolean.parseBoolean(instruction.p(1))
            }
            case "SaveState" => {
                instruction.variables.set(instruction.owner(instruction.p(0)), instruction.p(0), this.saveState())

            }
            case "LoadState" => {
                val path : String = instruction.p(0)
                val owner : Object = instruction.owner(path)
                if (instruction.variables.has(owner, path)) {
                    this.loadState(instruction.variables.get(owner, path).toString())
                }

            }
            case "ClearState" => {
                this.flags.clear()
                this.visited.clear()

            }
            case _ => {
                return false
            }
        }
        return true
    }

}

object GDDialogueTree {
    private val RESOURCES : HashMap[String, String] = new HashMap[String, String]()

    private val HEX : String = "0123456789abcdef"

    def register(name : String, chunks : Array[String]) : Unit = {
        var count : Int = 0

        {
            val array_N80593 = chunks
            var index_N80593 : Int = 0
            while (index_N80593 < array_N80593.length) {
                val chunk : String = array_N80593(index_N80593)
                index_N80593 += 1
                if ((chunk.length() & 1) != 0) {
                    throw new IOException("Incomplete dialogue data")
                }
                count += chunk.length() / 2
            }
        }
        val bytes : Array[Byte] = new Array[Byte](count)
        var index : Int = 0

        {
            val array_N80841 = chunks
            var index_N80841 : Int = 0
            while (index_N80841 < array_N80841.length) {
                val chunk : String = array_N80841(index_N80841)
                index_N80841 += 1

                {
                    var i : Int = 0
                    while (i < chunk.length()) {
                        val high : Int = GDDialogueTree.HEX.indexOf(chunk.charAt(i))
                        val low : Int = GDDialogueTree.HEX.indexOf(chunk.charAt(i + 1))
                        if ((high < 0) || (low < 0)) {
                            throw new IOException("Invalid dialogue data")
                        }
                        bytes({ val value_N81117 = index; index += 1; value_N81117 }) = ((high << 4) | low).toByte
                        i += 2
                    }
                }
            }
        }
        GDDialogueTree.RESOURCES.put(name, new String(bytes, "UTF-8"))
    }

}


