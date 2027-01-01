# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.io.IOException
# java-import java.util.ArrayList
# java-import java.util.HashMap
# java-import java.util.HashSet
# java-import org.json.me.JSONArray
# java-import org.json.me.JSONObject

# Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
mutable struct GDDialogueTree <: JObject
    branches_pGDDialogueTree::Any
    visited_pGDDialogueTree::Any
    flags_pGDDialogueTree::Any
    lines_pGDDialogueTree::Any
    choices_pGDDialogueTree::Any
    destinations_pGDDialogueTree::Any
    enabled_pGDDialogueTree::Any
    offsets_pGDDialogueTree::Any
    directives_pGDDialogueTree::Any
    commands_pGDDialogueTree::Any
    nextDirective_pGDDialogueTree::Int32
    kind_pGDDialogueTree::Any
    line_pGDDialogueTree::Any
    command_pGDDialogueTree::Any
    parameters_pGDDialogueTree::Any
    cursor_pGDDialogueTree::Int32
    visible_pGDDialogueTree::Int32
    selected_pGDDialogueTree::Int32
    changed_pGDDialogueTree::Int64
    called_pGDDialogueTree::Int64
    waitUntil_pGDDialogueTree::Int64
    GDDialogueTree() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), Int64(0), Int64(0), Int64(0))
end

const GDDialogueTree_RESOURCESValue = Ref{Any}(nothing)
const GDDialogueTree_RESOURCESSet = Ref(false)
function staticGet_RESOURCES(::Type{GDDialogueTree})
    initializeJavaClass(GDDialogueTree)
    if !GDDialogueTree_RESOURCESSet[]
        GDDialogueTree_RESOURCESSet[] = true
        GDDialogueTree_RESOURCESValue[] = AllBinary.newHashMap()
    end
    GDDialogueTree_RESOURCESValue[]
end
function staticSet_RESOURCES(::Type{GDDialogueTree}, value)
    initializeJavaClass(GDDialogueTree)
    GDDialogueTree_RESOURCESSet[] = true
    GDDialogueTree_RESOURCESValue[] = value
end
const GDDialogueTree_HEXValue = Ref{Any}(nothing)
const GDDialogueTree_HEXSet = Ref(false)
function staticGet_HEX(::Type{GDDialogueTree})
    if !GDDialogueTree_HEXSet[]
        GDDialogueTree_HEXSet[] = true
        GDDialogueTree_HEXValue[] = "0123456789abcdef"
    end
    GDDialogueTree_HEXValue[]
end
function staticSet_HEX(::Type{GDDialogueTree}, value)
    initializeJavaClass(GDDialogueTree)
    GDDialogueTree_HEXSet[] = true
    GDDialogueTree_HEXValue[] = value
end
const GDDialogueTree_javaInit = JClassInit()
function initializeJavaClass(::Type{GDDialogueTree})
    GDDialogueTree_javaInit.state[] == 2 && return nothing
    jInitialize!(GDDialogueTree_javaInit, GDDialogueTree) do
        GDDialogueTree_RESOURCESValue[] = nothing
        GDDialogueTree_RESOURCESSet[] = true
        GDDialogueTree_HEXValue[] = "0123456789abcdef"
        GDDialogueTree_HEXSet[] = true
        GDDialogueTree_RESOURCESValue[] = AllBinary.newHashMap()
        GDDialogueTree_HEXValue[] = "0123456789abcdef"
    end
    nothing
end


function initFieldsGDDialogueTree(this::GDDialogueTree)
    this.branches_pGDDialogueTree = AllBinary.newHashMap()
    this.visited_pGDDialogueTree = AllBinary.newHashSet()
    this.flags_pGDDialogueTree = AllBinary.newHashMap()
    this.lines_pGDDialogueTree = AllBinary.newArrayList()
    this.choices_pGDDialogueTree = AllBinary.newArrayList()
    this.destinations_pGDDialogueTree = AllBinary.newArrayList()
    this.enabled_pGDDialogueTree = AllBinary.newArrayList()
    this.offsets_pGDDialogueTree = AllBinary.newArrayList()
    this.directives_pGDDialogueTree = AllBinary.newArrayList()
    this.commands_pGDDialogueTree = AllBinary.newHashMap()
    
    this.kind_pGDDialogueTree = ""
    this.line_pGDDialogueTree = ""
    this.command_pGDDialogueTree = ""
    this.parameters_pGDDialogueTree = ""
    
    
    
    this.changed_pGDDialogueTree = jNarrow(Int64, -(1 % Int32))
    this.called_pGDDialogueTree = jNarrow(Int64, -(1 % Int32))
    
    nothing
end

function initGDDialogueTree(this::GDDialogueTree)
    initFieldsGDDialogueTree(this)
end

function newGDDialogueTree()
    initializeJavaClass(GDDialogueTree)
    this = GDDialogueTree()
    initGDDialogueTree(this)
    this
end


function register(::Type{GDDialogueTree}, name, chunks)
        initializeJavaClass(GDDialogueTree)
        local count::Int32 = (0 % Int32)
        for chunk in jIterable(chunks)
            if (jLength(chunk) & (1 % Int32)) != (0 % Int32)
                throw(jNewException("IOException", "Incomplete dialogue data"))
            end
            count += jDivide(jLength(chunk), (2 % Int32))
        end
        local bytes = jArrayLocal(Int8, jNewArray(Int8, count, Int8(0)))
        local index::Int32 = (0 % Int32)
        for chunk in jIterable(chunks)
            let
                local i::Int32 = (0 % Int32)
                while i < jLength(chunk)
                local high::Int32 = AllBinary.indexOf(staticGet_HEX(GDDialogueTree), jCharAt(chunk, i))
                local low::Int32 = AllBinary.indexOf(staticGet_HEX(GDDialogueTree), jCharAt(chunk, i + (1 % Int32)))
                if high < (0 % Int32) || low < (0 % Int32)
                    throw(jNewException("IOException", "Invalid dialogue data"))
                end
                bytes[(let old = index; index += Int32(1); old end) + 1] = jNarrow(Int8, ((high << (4 % Int32)) | low))
                    i += (2 % Int32)
                end
            end
        end
        AllBinary.put(staticGet_RESOURCES(GDDialogueTree), name, jFromChars(bytes, "UTF-8"))
        nothing
end


function load(this::GDDialogueTree, file)
        if Base.isempty(file) || jContains(file, "..") || jContains(file, ":") || jContains(file, "/") || jContains(file, "\\")
            throw(jNewException("IOException", "Expected a local dialogue resource"))
        end
        if !AllBinary.containsKey(staticGet_RESOURCES(GDDialogueTree), file)
            throw(jNewException("IOException", jstr("Missing dialogue file ") * jstr(file)))
        end
        AllBinary.read(this, AllBinary.get(staticGet_RESOURCES(GDDialogueTree), file))
        nothing
end


function read(this::GDDialogueTree, data)
        local tree = AllBinary.newJSONArray(data)
        AllBinary.clear(this.branches_pGDDialogueTree)
        this.kind_pGDDialogueTree = ""
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.length(tree)
            local node = AllBinary.getJSONObject(tree, i)
            AllBinary.put(this.branches_pGDDialogueTree, AllBinary.trim(AllBinary.getString(node, "title")), AllBinary.getString(node, "body"))
                i += Int32(1)
            end
        end
        nothing
end


function condition(this::GDDialogueTree, text)
        local and::Int32 = jIndexOf(text, " and ")
        if and >= (0 % Int32)
            return AllBinary.condition(this, jSubstring(text, (0 % Int32), and)) && AllBinary.condition(this, jSubstring(text, and + (5 % Int32)))
        end
        local eq::Int32 = jIndexOf(text, "==")
        local key = jTrim(AllBinary.replace(((eq < (0 % Int32) ? text : jSubstring(text, (0 % Int32), eq))), "\$", ""))
        local expected::Bool = eq < (0 % Int32) || jEqualsIgnoreCase("true", jTrim(jSubstring(text, eq + (2 % Int32))))
        return AllBinary.getOrDefault(this.flags_pGDDialogueTree, key, false) == expected
end


function active(this::GDDialogueTree)
        return AllBinary.isEmpty(this.enabled_pGDDialogueTree) || AllBinary.get(this.enabled_pGDDialogueTree, AllBinary.size(this.enabled_pGDDialogueTree) - (1 % Int32))
end


function start(this::GDDialogueTree, title, frame)
        frame = jAs(Int64, frame)
        this.kind_pGDDialogueTree = ""
        if !AllBinary.containsKey(this.branches_pGDDialogueTree, title)
            return
        end
        AllBinary.add(this.visited_pGDDialogueTree, title)
        AllBinary.clear(this.lines_pGDDialogueTree)
        AllBinary.clear(this.enabled_pGDDialogueTree)
        AllBinary.clear(this.choices_pGDDialogueTree)
        AllBinary.clear(this.destinations_pGDDialogueTree)
        this.cursor_pGDDialogueTree = (0 % Int32)
        this.waitUntil_pGDDialogueTree = Int64(0)
        this.line_pGDDialogueTree = ""
        this.visible_pGDDialogueTree = (0 % Int32)
        local body = AllBinary.get(this.branches_pGDDialogueTree, title)
        let
            local at::Int32 = (0 % Int32)
            while at < jLength(body)
            local end_::Int32 = jIndexOf(body, UInt16('\n'), at)
            local line = jTrim(jSubstring(body, at, (end_ < (0 % Int32) ? jLength(body) : end_)))
            if !Base.isempty(line)
                AllBinary.add(this.lines_pGDDialogueTree, line)
            end
            at = (end_ < (0 % Int32) ? jLength(body) : end_ + (1 % Int32))
            end
        end
        AllBinary.next(this, frame)
        nothing
end


function command(this::GDDialogueTree, token, frame)
        frame = jAs(Int64, frame)
        local space::Int32 = jIndexOf(token, UInt16(' '))
        local name = (space < (0 % Int32) ? token : jSubstring(token, (0 % Int32), space))
        local arguments = (space < (0 % Int32) ? "" : jTrim(jSubstring(token, space + (1 % Int32))))
        if ("if" == name)
            AllBinary.add(this.enabled_pGDDialogueTree, AllBinary.active(this) && AllBinary.condition(this, arguments))
        elseif ("else" == name) && !AllBinary.isEmpty(this.enabled_pGDDialogueTree)
            local prior::Bool = AllBinary.remove(this.enabled_pGDDialogueTree, AllBinary.size(this.enabled_pGDDialogueTree) - (1 % Int32))
            AllBinary.add(this.enabled_pGDDialogueTree, AllBinary.active(this) && !prior)
        elseif ("endif" == name) && !AllBinary.isEmpty(this.enabled_pGDDialogueTree)
            AllBinary.remove(this.enabled_pGDDialogueTree, AllBinary.size(this.enabled_pGDDialogueTree) - (1 % Int32))
        elseif AllBinary.active(this)
            local separator::Int32 = jIndexOf(arguments, " to ")
            if ("set" == name) && separator > (0 % Int32)
                AllBinary.put(this.flags_pGDDialogueTree, jTrim(jReplace(jSubstring(arguments, (0 % Int32), separator), "\$", "")), AllBinary.valueOf(Boolean, jTrim(jSubstring(arguments, separator + (4 % Int32)))))
            elseif ("wait" == name)
                this.waitUntil_pGDDialogueTree = jAdd(jCurrentTimeMillis(), jParseInteger(Int32, arguments))
            else
                if this.called_pGDDialogueTree != frame
                    AllBinary.clear(this.commands_pGDDialogueTree)
                end
                AllBinary.put(this.commands_pGDDialogueTree, name, arguments)
                this.command_pGDDialogueTree = name
                this.parameters_pGDDialogueTree = arguments
                this.called_pGDDialogueTree = frame
            end
        end
        nothing
end


function next(this::GDDialogueTree, frame)
        frame = jAs(Int64, frame)
        this.kind_pGDDialogueTree = ""
        AllBinary.clear(this.choices_pGDDialogueTree)
        AllBinary.clear(this.destinations_pGDDialogueTree)
        while this.cursor_pGDDialogueTree < AllBinary.size(this.lines_pGDDialogueTree)
            local value = AllBinary.get(this.lines_pGDDialogueTree, (let old = this.cursor_pGDDialogueTree; this.cursor_pGDDialogueTree += Int32(1); old end))
            while jStartsWith(value, "<<") && jContains(value, ">>")
                local end_::Int32 = jIndexOf(value, ">>")
                AllBinary.command(this, jTrim(jSubstring(value, (2 % Int32), end_)), frame)
                value = jTrim(jSubstring(value, end_ + (2 % Int32)))
            end
            if !AllBinary.active(this) || Base.isempty(value)
                continue
            end
            local option::Int32 = jIndexOf(value, "[[")
            if option > (0 % Int32)
                AllBinary.add(this.lines_pGDDialogueTree, this.cursor_pGDDialogueTree, jSubstring(value, option))
                value = jTrim(jSubstring(value, (0 % Int32), option))
            end
            if jStartsWith(value, "[[") && jContains(value, "]]")
                while jStartsWith(value, "[[") && jContains(value, "]]")
                    local close::Int32 = jIndexOf(value, "]]")
                    local item = jTrim(jSubstring(value, (2 % Int32), close))
                    local bar::Int32 = jIndexOf(item, UInt16('|'))
                    AllBinary.add(this.choices_pGDDialogueTree, (bar < (0 % Int32) ? item : jTrim(jSubstring(item, (0 % Int32), bar))))
                    AllBinary.add(this.destinations_pGDDialogueTree, jTrim(jSubstring(item, bar + (1 % Int32))))
                    value = jTrim(jSubstring(value, close + (2 % Int32)))
                end
                if this.cursor_pGDDialogueTree < AllBinary.size(this.lines_pGDDialogueTree) && AllBinary.startsWith(AllBinary.get(this.lines_pGDDialogueTree, this.cursor_pGDDialogueTree), "[[")
                    continue
                end
                this.kind_pGDDialogueTree = "options"
                this.selected_pGDDialogueTree = (0 % Int32)
                this.changed_pGDDialogueTree = frame
                return
            end
            this.kind_pGDDialogueTree = "text"
            AllBinary.clear(this.offsets_pGDDialogueTree)
            AllBinary.clear(this.directives_pGDDialogueTree)
            this.nextDirective_pGDDialogueTree = (0 % Int32)
            local content = AllBinary.newStringBuilder()
            local start::Int32 = (0 % Int32)
            while start < jLength(value)
                local open::Int32 = jIndexOf(value, "<<", start)
                close = jAs(Int32, (open < (0 % Int32) ? -(1 % Int32) : jIndexOf(value, ">>", open + (2 % Int32))))
                if close < (0 % Int32)
                    AllBinary.append(content, jSubstring(value, start))
                    break
                end
                AllBinary.append(content, jSubstring(value, start, open))
                AllBinary.add(this.offsets_pGDDialogueTree, AllBinary.length(content))
                AllBinary.add(this.directives_pGDDialogueTree, jTrim(jSubstring(value, open + (2 % Int32), close)))
                start = close + (2 % Int32)
            end
            this.line_pGDDialogueTree = AllBinary.toString(content)
            this.visible_pGDDialogueTree = (0 % Int32)
            return
        end
        nothing
end


function optionCount(this::GDDialogueTree)
        return AllBinary.size(this.choices_pGDDialogueTree)
end


function option(this::GDDialogueTree, index)
        index = jAs(Int32, index)
        return (index >= (0 % Int32) && index < AllBinary.size(this.choices_pGDDialogueTree) ? AllBinary.get(this.choices_pGDDialogueTree, index) : "")
end


function expression(this::GDDialogueTree, function_, argument)
        let selector = function_
            if selector == "LineText"
                return this.line_pGDDialogueTree
            elseif selector == "ClippedLineText"
                return jSubstring(this.line_pGDDialogueTree, (0 % Int32), this.visible_pGDDialogueTree)
            elseif selector == "CommandParameter"
                if ("-1" == argument)
                    return this.command_pGDDialogueTree
                end
                local parts = jSplit(this.parameters_pGDDialogueTree, " ")
                local index::Int32 = jParseInteger(Int32, argument)
                return (index >= (0 % Int32) && index < jArrayLength(parts) ? parts[index + 1] : "")
            elseif selector == "VerticalOptionsList"
                local text = AllBinary.newStringBuilder()
                let
                    local i::Int32 = (0 % Int32)
                    while i < AllBinary.size(this.choices_pGDDialogueTree)
                    if i > (0 % Int32)
                        AllBinary.append(text, UInt16('\n'))
                    end
                    AllBinary.append(AllBinary.append(text, (i == this.selected_pGDDialogueTree ? argument : " ")), AllBinary.get(this.choices_pGDDialogueTree, i))
                        i += Int32(1)
                    end
                end
                return AllBinary.toString(text)
            else
                return ""
            end
        end
end


function select(this::GDDialogueTree, index, frame)
        index = jAs(Int32, index)
        frame = jAs(Int64, frame)
        local count::Int32 = AllBinary.size(this.choices_pGDDialogueTree)
        if count == (0 % Int32)
            return
        end
        local next::Int32 = ((index % count) + count) % count
        if this.selected_pGDDialogueTree != next
            this.selected_pGDDialogueTree = next
            this.changed_pGDDialogueTree = frame
        end
        nothing
end


function runDirectives(this::GDDialogueTree, frame)
        frame = jAs(Int64, frame)
        while this.nextDirective_pGDDialogueTree < AllBinary.size(this.offsets_pGDDialogueTree) && AllBinary.get(this.offsets_pGDDialogueTree, this.nextDirective_pGDDialogueTree) <= this.visible_pGDDialogueTree
            AllBinary.command(this, AllBinary.get(this.directives_pGDDialogueTree, (let old = this.nextDirective_pGDDialogueTree; this.nextDirective_pGDDialogueTree += Int32(1); old end)), frame)
        end
        nothing
end


function saveState(this::GDDialogueTree)
        local data = AllBinary.newJSONObject()
        local variables = AllBinary.newJSONObject()
        local seen = AllBinary.newJSONObject()
        for name in jIterable(AllBinary.keySet(this.flags_pGDDialogueTree))
            AllBinary.put(variables, name, AllBinary.get(this.flags_pGDDialogueTree, name))
        end
        for name in jIterable(this.visited_pGDDialogueTree)
            AllBinary.put(seen, name, true)
        end
        AllBinary.put(data, "variables", variables)
        AllBinary.put(data, "visited", seen)
        return AllBinary.toString(data)
end


function loadState(this::GDDialogueTree, value)
        if Base.isempty(value)
            return
        end
        local data = AllBinary.newJSONObject(value)
        local variables = AllBinary.getJSONObject(data, "variables")
        local seen = AllBinary.getJSONObject(data, "visited")
        AllBinary.clear(this.flags_pGDDialogueTree)
        AllBinary.clear(this.visited_pGDDialogueTree)
        for key in jIterable(AllBinary.keysAsArray(variables))
            AllBinary.put(this.flags_pGDDialogueTree, AllBinary.toString(key), AllBinary.valueOf(Boolean, AllBinary.toString(AllBinary.get(variables, AllBinary.toString(key)))))
        end
        for key in jIterable(AllBinary.keysAsArray(seen))
            if (AllBinary.toString(AllBinary.get(seen, AllBinary.toString(key))) == "true")
                AllBinary.add(this.visited_pGDDialogueTree, AllBinary.toString(key))
            end
        end
        nothing
end


function execute(this::GDDialogueTree, instruction::jOverloadType(:GDInstruction), type_, frame)
        frame = jAs(Int64, frame)
        let selector = type_
            if selector == "KeyPressed"
                return AllBinary.held(instruction.state, AllBinary.p(instruction, (1 % Int32)))
            elseif selector == "KeyReleased"
                return AllBinary.justReleased(instruction.state, AllBinary.p(instruction, (1 % Int32)))
            elseif selector == "LoadDialogueFromJsonFile"
                AllBinary.load(this, AllBinary.p(instruction, (1 % Int32)))
                nothing
            elseif selector == "StartDialogueFromBranch"
                AllBinary.start(this, AllBinary.text(instruction, AllBinary.p(instruction, (0 % Int32))), frame)
                nothing
            elseif selector == "IsDialogueRunning"
                return !Base.isempty(this.kind_pGDDialogueTree)
            elseif selector == "IsDialogueLineType"
                return (this.kind_pGDDialogueTree == AllBinary.text(instruction, AllBinary.p(instruction, (0 % Int32))))
            elseif selector == "IsCommandCalled"
                local requested = AllBinary.text(instruction, AllBinary.p(instruction, (0 % Int32)))
                if this.called_pGDDialogueTree != frame || !AllBinary.containsKey(this.commands_pGDDialogueTree, requested)
                    return false
                end
                this.command_pGDDialogueTree = requested
                this.parameters_pGDDialogueTree = AllBinary.get(this.commands_pGDDialogueTree, requested)
                return true
            elseif selector == "GoToNextLine"
                AllBinary.next(this, frame)
                nothing
            elseif selector == "HasClippedTextScrollingCompleted"
                return this.visible_pGDDialogueTree >= jLength(this.line_pGDDialogueTree)
            elseif selector == "CompleteClippedTextScrolling"
                this.visible_pGDDialogueTree = jLength(this.line_pGDDialogueTree)
                AllBinary.runDirectives(this, frame)
                nothing
            elseif selector == "ScrollClippedText"
                if this.visible_pGDDialogueTree < jLength(this.line_pGDDialogueTree) && jCurrentTimeMillis() >= this.waitUntil_pGDDialogueTree
                    local first::UInt16 = jCharAt(this.line_pGDDialogueTree, (let old = this.visible_pGDDialogueTree; this.visible_pGDDialogueTree += Int32(1); old end))
                    if first >= (0xd800 % Int32) && first <= (0xdbff % Int32) && this.visible_pGDDialogueTree < jLength(this.line_pGDDialogueTree)
                        this.visible_pGDDialogueTree += Int32(1)
                    end
                    AllBinary.runDirectives(this, frame)
                end
                nothing
            elseif selector == "SelectPreviousOption"
                AllBinary.select(this, this.selected_pGDDialogueTree - (1 % Int32), frame)
                nothing
            elseif selector == "SelectNextOption"
                AllBinary.select(this, this.selected_pGDDialogueTree + (1 % Int32), frame)
                nothing
            elseif selector == "SelectOption"
                AllBinary.select(this, jNarrow(Int32, AllBinary.n(instruction, (0 % Int32))), frame)
                nothing
            elseif selector == "ConfirmSelectOption"
                if !AllBinary.isEmpty(this.destinations_pGDDialogueTree)
                    AllBinary.start(this, AllBinary.get(this.destinations_pGDDialogueTree, this.selected_pGDDialogueTree), frame)
                end
                nothing
            elseif selector == "HasSelectedOptionChanged"
                return frame == this.changed_pGDDialogueTree
            elseif selector == "WasBranchVisited"
                return AllBinary.contains(this.visited_pGDDialogueTree, AllBinary.text(instruction, AllBinary.p(instruction, (0 % Int32))))
            elseif selector == "SetBooleanVariable"
                AllBinary.put(this.flags_pGDDialogueTree, AllBinary.text(instruction, AllBinary.p(instruction, (0 % Int32))), AllBinary.valueOf(Boolean, AllBinary.p(instruction, (1 % Int32))))
                nothing
            elseif selector == "CompareDialogueStateBooleanVariable"
                return AllBinary.getOrDefault(this.flags_pGDDialogueTree, AllBinary.text(instruction, AllBinary.p(instruction, (0 % Int32))), false) == (AllBinary.p(instruction, (1 % Int32)) == "true")
            elseif selector == "SaveState"
                AllBinary.set(instruction.variables, AllBinary.owner(instruction, AllBinary.p(instruction, (0 % Int32))), AllBinary.p(instruction, (0 % Int32)), AllBinary.saveState(this))
                nothing
            elseif selector == "LoadState"
                local path = AllBinary.p(instruction, (0 % Int32))
                local owner = AllBinary.owner(instruction, path)
                if AllBinary.has(instruction.variables, owner, path)
                    AllBinary.loadState(this, AllBinary.toString(AllBinary.get(instruction.variables, owner, path)))
                end
                nothing
            elseif selector == "ClearState"
                AllBinary.clear(this.flags_pGDDialogueTree)
                AllBinary.clear(this.visited_pGDDialogueTree)
                nothing
            else
                return false
            end
        end
        return true
end

