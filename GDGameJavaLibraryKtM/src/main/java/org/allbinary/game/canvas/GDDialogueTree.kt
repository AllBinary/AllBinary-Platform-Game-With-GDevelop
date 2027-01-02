
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import java.util.HashMap
import java.util.HashSet
import java.io.IOException
import org.json.me.JSONArray
import org.json.me.JSONObject

open class GDDialogueTree : java.lang.Object {
    companion object {
        private val RESOURCES: HashMap<String?, String?> = HashMap<String?, String?>()

        private val HEX: String = "0123456789abcdef"

        fun register(name: String?, chunks: Array<String?>?) {
            var count: Int = 0
            for (chunk in chunks!!) {
                if (chunk!!.length and 1 != 0) {
                    throw IOException("Incomplete dialogue data")
                }
                count += chunk!!.length / 2
            }
            val bytes: ByteArray = ByteArray(count)
            var index: Int = 0
            for (chunk_1 in chunks!!) {
                var i: Int = 0
                while (i < chunk_1!!.length) {
                    val high: Int = (GDDialogueTree.HEX as java.lang.String).indexOf(chunk_1!![i].code)
                    val low: Int = (GDDialogueTree.HEX as java.lang.String).indexOf(chunk_1!![i + 1].code)
                    if (high < 0 || low < 0) {
                        throw IOException("Invalid dialogue data")
                    }
                    bytes[index++] = ((high shl 4) or low).toByte()
                    i += 2
                }
            }
            GDDialogueTree.RESOURCES.put(name, java.lang.String(bytes, "UTF-8") as String)
        }

    }

    constructor() : super()

    private val branches: HashMap<String?, String?> = HashMap<String?, String?>()

    private val visited: HashSet<String?> = HashSet<String?>()

    private val flags: HashMap<String?, Boolean?> = HashMap<String?, Boolean?>()

    private val lines: ArrayList<String?> = ArrayList<String?>()

    private val choices: ArrayList<String?> = ArrayList<String?>()

    private val destinations: ArrayList<String?> = ArrayList<String?>()

    private val enabled: ArrayList<Boolean?> = ArrayList<Boolean?>()

    private val offsets: ArrayList<Int?> = ArrayList<Int?>()

    private val directives: ArrayList<String?> = ArrayList<String?>()

    private val commands: HashMap<String?, String?> = HashMap<String?, String?>()

    private var nextDirective: Int = 0

    private var kind: String? = ""

    private var line: String? = ""

    private var command: String? = ""

    private var parameters: String? = ""

    private var cursor: Int = 0

    private var visible: Int = 0

    private var selected: Int = 0

    private var changed: Long = -1L

    private var called: Long = -1L

    private var waitUntil: Long = 0L

    open fun load(file: String?) {
        if (file!!.isEmpty() || file!!.contains("..") || file!!.contains(":") || file!!.contains("/") || file!!.contains("\\")) {
            throw IOException("Expected a local dialogue resource")
        }
        if (!GDDialogueTree.RESOURCES.containsKey(file)) {
            throw IOException("Missing dialogue file " + file)
        }
        this.read(GDDialogueTree.RESOURCES.get(file))
    }

    open fun read(data: String?) {
        val tree: JSONArray = JSONArray(data!!)
        this.branches.clear()
        this.kind = ""
        var i: Int = 0
        while (i < tree.length()) {
            val node: JSONObject = tree.getJSONObject(i)
            this.branches.put((node.getString("title") as java.lang.String).trim(), node.getString("body"))
            i++
        }
    }

    private fun condition(text: String?): Boolean {
        val and: Int = text!!.indexOf(" and ")
        if (and >= 0) {
            return this.condition(text!!.substring(0, and)) && this.condition(text!!.substring(and + 5))
        }
        val eq: Int = text!!.indexOf("==")
        val key: String = (((if (eq < 0) text else text!!.substring(0, eq))!! as java.lang.String).replace("\$", "") as java.lang.String).trim()
        val expected: Boolean = eq < 0 || "true".equals((text!!.substring(eq + 2) as java.lang.String).trim(), ignoreCase = true)
        return this.flags.getOrDefault(key, false)!! == expected
    }

    private fun active(): Boolean {
        return this.enabled.isEmpty() || this.enabled.get(this.enabled.size - 1)!!
    }

    open fun start(title: String?, frame: Long) {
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
        this.waitUntil = 0L
        this.line = ""
        this.visible = 0
        val body: String? = this.branches.get(title)
        var at: Int = 0
        while (at < body!!.length) {
            val end: Int = (body!! as java.lang.String).indexOf(10, at)
            val line: String = (body!!.substring(at, (if (end < 0) body!!.length else end)) as java.lang.String).trim()
            if (!line.isEmpty()) {
                this.lines.add(line)
            }
            at = if (end < 0) body!!.length else end + 1
        }
        this.next(frame)
    }

    private fun command(token: String?, frame: Long) {
        val space: Int = (token!! as java.lang.String).indexOf(32)
        val name: String? = if (space < 0) token else token!!.substring(0, space)
        val arguments: String = if (space < 0) "" else (token!!.substring(space + 1) as java.lang.String).trim()
        if ("if".equals(name)) {
            this.enabled.add(this.active() && this.condition(arguments))
        } else if ("else".equals(name) && !this.enabled.isEmpty()) {
            val prior: Boolean = this.enabled.removeAt(this.enabled.size - 1)!!
            this.enabled.add(this.active() && !prior)
        } else if ("endif".equals(name) && !this.enabled.isEmpty()) {
            this.enabled.removeAt(this.enabled.size - 1)
        } else if (this.active()) {
            val separator: Int = arguments.indexOf(" to ")
            if ("set".equals(name) && separator > 0) {
                this.flags.put(((arguments.substring(0, separator) as java.lang.String).replace("\$", "") as java.lang.String).trim(), java.lang.Boolean.valueOf((arguments.substring(separator + 4) as java.lang.String).trim()))
            } else if ("wait".equals(name)) {
                this.waitUntil = System.currentTimeMillis() + java.lang.Integer.parseInt(arguments).toLong()
            } else {
                if (this.called != frame) {
                    this.commands.clear()
                }
                this.commands.put(name, arguments)
                this.command = name
                this.parameters = arguments
                this.called = frame
            }
        }
    }

    open fun next(frame: Long) {
        this.kind = ""
        this.choices.clear()
        this.destinations.clear()
        while (this.cursor < this.lines.size) {
            var value: String? = this.lines.get(this.cursor++)
            while (value!!.startsWith("<<") && value!!.contains(">>")) {
                val end: Int = value!!.indexOf(">>")
                this.command((value!!.substring(2, end) as java.lang.String).trim(), frame)
                value = (value!!.substring(end + 2) as java.lang.String).trim()
            }
            if (!this.active() || value!!.isEmpty()) {
                continue
            }
            val option: Int = value!!.indexOf("[[")
            if (option > 0) {
                this.lines.add(this.cursor, value!!.substring(option))
                value = (value!!.substring(0, option) as java.lang.String).trim()
            }
            if (value!!.startsWith("[[") && value!!.contains("]]")) {
                while (value!!.startsWith("[[") && value!!.contains("]]")) {
                    val close: Int = value!!.indexOf("]]")
                    val item: String = (value!!.substring(2, close) as java.lang.String).trim()
                    val bar: Int = (item as java.lang.String).indexOf(124)
                    this.choices.add((if (bar < 0) item else (item.substring(0, bar) as java.lang.String).trim()))
                    this.destinations.add((item.substring(bar + 1) as java.lang.String).trim())
                    value = (value!!.substring(close + 2) as java.lang.String).trim()
                }
                if (this.cursor < this.lines.size && this.lines.get(this.cursor)!!.startsWith("[[")) {
                    continue
                }
                this.kind = "options"
                this.selected = 0
                this.changed = frame
                return
            }
            this.kind = "text"
            this.offsets.clear()
            this.directives.clear()
            this.nextDirective = 0
            val content: StringBuilder = StringBuilder()
            var start: Int = 0
            while (start < value!!.length) {
                val open: Int = value!!.indexOf("<<", start)
                val close_1: Int = if (open < 0) -1 else value!!.indexOf(">>", open + 2)
                if (close_1 < 0) {
                    content.append(value!!.substring(start))
                    break
                }
                content.append(value!!.substring(start, open))
                this.offsets.add(content.length)
                this.directives.add((value!!.substring(open + 2, close_1) as java.lang.String).trim())
                start = close_1 + 2
            }
            this.line = content.toString()
            this.visible = 0
            return
        }
    }

    open fun optionCount(): Int {
        return this.choices.size
    }

    open fun option(index: Int): String? {
        return if (index >= 0 && index < this.choices.size) this.choices.get(index) else ""
    }

    open fun expression(function: String?, argument: String?): String? {
        when (function!!) {
            "LineText" -> {
                return this.line
            }
            "ClippedLineText" -> {
                return this.line!!.substring(0, this.visible)
            }
            "CommandParameter" -> {
                if ("-1".equals(argument)) {
                    return this.command
                }
                val parts: Array<String?> = (this.parameters!! as java.lang.String).split(" ")
                val index: Int = java.lang.Integer.parseInt(argument)
                return if (index >= 0 && index < parts.size) parts[index] else ""
            }
            "VerticalOptionsList" -> {
                val text: StringBuilder = StringBuilder()
                var i: Int = 0
                while (i < this.choices.size) {
                    if (i > 0) {
                        text.append('\n')
                    }
                    text.append((if (i == this.selected) argument else " "))!!.append(this.choices.get(i))
                    i++
                }
                return text.toString()
            }
            else -> {
                return ""
            }
        }
        throw IllegalStateException()
    }

    private fun select(index: Int, frame: Long) {
        val count: Int = this.choices.size
        if (count == 0) {
            return
        }
        val next: Int = (index % count + count) % count
        if (this.selected != next) {
            this.selected = next
            this.changed = frame
        }
    }

    private fun runDirectives(frame: Long) {
        while (this.nextDirective < this.offsets.size && this.offsets.get(this.nextDirective)!! <= this.visible) {
            this.command(this.directives.get(this.nextDirective++), frame)
        }
    }

    private fun saveState(): String? {
        val data: JSONObject = JSONObject()
        val variables: JSONObject = JSONObject()
        val seen: JSONObject = JSONObject()
        for (name in this.flags.keys) {
            variables.put(name!!, this.flags.get(name)!!)
        }
        for (name_1 in this.visited) {
            seen.put(name_1!!, true)
        }
        data.put("variables", variables)
        data.put("visited", seen)
        return data.toString()
    }

    private fun loadState(value: String?) {
        if (value!!.isEmpty()) {
            return
        }
        val data: JSONObject = JSONObject(value!!)
        val variables: JSONObject = data.getJSONObject("variables")
        val seen: JSONObject = data.getJSONObject("visited")
        this.flags.clear()
        this.visited.clear()
        for (key in variables.keysAsArray()) {
            this.flags.put(key!!.toString(), java.lang.Boolean.valueOf(variables.get(key!!.toString()).toString()))
        }
        for (key_1 in seen.keysAsArray()) {
            if (java.lang.Boolean.parseBoolean(seen.get(key_1!!.toString()).toString())) {
                this.visited.add(key_1!!.toString())
            }
        }
    }

    open fun execute(instruction: GDInstruction?, type: String?, frame: Long): Boolean {
        when (type!!) {
            "KeyPressed" -> {
                return instruction!!.state!!.held(instruction!!.p(1))
            }
            "KeyReleased" -> {
                return instruction!!.state!!.justReleased(instruction!!.p(1))
            }
            "LoadDialogueFromJsonFile" -> {
                this.load(instruction!!.p(1))
            }
            "StartDialogueFromBranch" -> {
                this.start(instruction!!.text(instruction!!.p(0)), frame)
            }
            "IsDialogueRunning" -> {
                return !this.kind!!.isEmpty()
            }
            "IsDialogueLineType" -> {
                return this.kind!!.equals(instruction!!.text(instruction!!.p(0)))
            }
            "IsCommandCalled" -> {
                val requested: String? = instruction!!.text(instruction!!.p(0))
                if (this.called != frame || !this.commands.containsKey(requested)) {
                    return false
                }
                this.command = requested
                this.parameters = this.commands.get(requested)
                return true
            }
            "GoToNextLine" -> {
                this.next(frame)
            }
            "HasClippedTextScrollingCompleted" -> {
                return this.visible >= this.line!!.length
            }
            "CompleteClippedTextScrolling" -> {
                this.visible = this.line!!.length
                this.runDirectives(frame)
            }
            "ScrollClippedText" -> {
                if (this.visible < this.line!!.length && System.currentTimeMillis() >= this.waitUntil) {
                    val first: Char = this.line!![this.visible++]
                    if (first.code >= 55296 && first.code <= 56319 && this.visible < this.line!!.length) {
                        this.visible++
                    }
                    this.runDirectives(frame)
                }
            }
            "SelectPreviousOption" -> {
                this.select(this.selected - 1, frame)
            }
            "SelectNextOption" -> {
                this.select(this.selected + 1, frame)
            }
            "SelectOption" -> {
                this.select(instruction!!.n(0).toInt(), frame)
            }
            "ConfirmSelectOption" -> {
                if (!this.destinations.isEmpty()) {
                    this.start(this.destinations.get(this.selected), frame)
                }
            }
            "HasSelectedOptionChanged" -> {
                return frame == this.changed
            }
            "WasBranchVisited" -> {
                return this.visited.contains(instruction!!.text(instruction!!.p(0)))
            }
            "SetBooleanVariable" -> {
                this.flags.put(instruction!!.text(instruction!!.p(0)), java.lang.Boolean.valueOf(instruction!!.p(1)))
            }
            "CompareDialogueStateBooleanVariable" -> {
                return this.flags.getOrDefault(instruction!!.text(instruction!!.p(0)), false)!! == java.lang.Boolean.parseBoolean(instruction!!.p(1))
            }
            "SaveState" -> {
                instruction!!.variables!!.set(instruction!!.owner(instruction!!.p(0)), instruction!!.p(0), this.saveState())
            }
            "LoadState" -> {
                val path: String? = instruction!!.p(0)
                val owner: Any? = instruction!!.owner(path)
                if (instruction!!.variables!!.has(owner, path)) {
                    this.loadState(instruction!!.variables!!.get(owner, path)!!.toString())
                }
            }
            "ClearState" -> {
                this.flags.clear()
                this.visited.clear()
            }
            else -> {
                return false
            }
        }
        return true
    }

}


