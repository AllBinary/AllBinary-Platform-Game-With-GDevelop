-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDDialogueTree = {}
package.loaded["org.allbinary.game.canvas.GDDialogueTree"] = GDDialogueTree

require("java.lang.String")
local function java_lazy(name)
    local module
    return setmetatable({}, {__jmodule = name,
        __index = function(_, key) module = module or require(name) return module[key] end,
        __newindex = function(_, key, value) module = module or require(name) module[key] = value end})
end
local function java_real(class)
    local metatable = type(class) == "table" and getmetatable(class)
    if metatable and rawget(metatable, "__jmodule") then return require(metatable.__jmodule) end
    return class
end

-- local IOException = require("java.io.IOException")
local ArrayList = java_lazy("java.util.ArrayList")
local HashMap = java_lazy("java.util.HashMap")
local HashSet = java_lazy("java.util.HashSet")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local GDInstruction = java_lazy("org.allbinary.game.canvas.GDInstruction")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) > 0 then
        for index = 1, size do array[index] = java_new_array(default, ...) end
    else
        for index = 1, size do array[index] = default end
    end
    return array
end

-- JNI element code (I, J, S, B, F, D) of a primitive array for the overload type dispatch
local function java_typed_array(code, array)
    array.jt = code
    return array
end

local java_fmod = math.fmod
local function java_div_zero()
    error(require("java.lang.ArithmeticException").new("/ by zero"), 0)
end

local function java_idiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    if q == 0x80000000 then return -0x80000000 end
    return q | 0
end

local function java_ldiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    return q | 0
end

local function java_irem(a, b)
    if b == 0 then java_div_zero() end
    return java_fmod(a, b)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        if b == 0 then java_div_zero() end
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_rem(a, b)
    if b == 0 and math.type(a) == "integer" and math.type(b) == "integer" then java_div_zero() end
    return java_fmod(a, b)
end

local function java_lsar(a, n)
    n = n & 63
    if n == 63 then if a < 0 then return -1 end return 0 end
    return a // (1 << n)
end

local function java_int(value)
    if math.type(value) == "integer" then return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000 end
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_long(value)
    if math.type(value) == "integer" then return value end
    if type(value) == "string" then return java_int(value) end
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

-- Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
-- class table GDDialogueTree is declared before the requires
GDDialogueTree.__index = GDDialogueTree
GDDialogueTree.className = "GDDialogueTree"
GDDialogueTree.javaClassName = "org.allbinary.game.canvas.GDDialogueTree"

function GDDialogueTree:_init_fields()
    self.branches_pGDDialogueTree = HashMap.new()
    self.visited_pGDDialogueTree = HashSet.new()
    self.flags_pGDDialogueTree = HashMap.new()
    self.lines_pGDDialogueTree = ArrayList.new()
    self.choices_pGDDialogueTree = ArrayList.new()
    self.destinations_pGDDialogueTree = ArrayList.new()
    self.enabled_pGDDialogueTree = ArrayList.new()
    self.offsets_pGDDialogueTree = ArrayList.new()
    self.directives_pGDDialogueTree = ArrayList.new()
    self.commands_pGDDialogueTree = HashMap.new()
    if self.nextDirective_pGDDialogueTree == nil then self.nextDirective_pGDDialogueTree = 0 end
    self.kind_pGDDialogueTree = ""
    self.line_pGDDialogueTree = ""
    self.command_f_pGDDialogueTree = ""
    self.parameters_f_pGDDialogueTree = ""
    if self.cursor_pGDDialogueTree == nil then self.cursor_pGDDialogueTree = 0 end
    if self.visible_pGDDialogueTree == nil then self.visible_pGDDialogueTree = 0 end
    if self.selected_pGDDialogueTree == nil then self.selected_pGDDialogueTree = 0 end
    self.changed_pGDDialogueTree = -(1)
    self.called_pGDDialogueTree = -(1)
    if self.waitUntil_pGDDialogueTree == nil then self.waitUntil_pGDDialogueTree = 0 end
end

function GDDialogueTree._jinit(self)
    GDDialogueTree._init_fields(self)
    return self
end

function GDDialogueTree.new()
    return GDDialogueTree._jinit(setmetatable({}, GDDialogueTree))
end


-- throws IOException
function GDDialogueTree.register(name, chunks)
        local count = 0
        for java_i_N65878, chunk in require("allbinary_java").each(chunks) do
            if not rawequal((#chunk & 1), 0) then
                error(java_exception("IOException", "Incomplete dialogue data"), 0)
            end
            count = (((count + (java_idiv(#chunk, 2))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        local bytes = java_typed_array("B", java_new_array(0, count))
        local index = 0
        for java_i_N66126, chunk in require("allbinary_java").each(chunks) do
            for i = 0, #chunk - 1, 2 do
                local high = ((string.find(GDDialogueTree.HEX, string.sub(chunk, (i) + 1, (i) + 1), 1, true) or 0) - 1)
                local low = ((string.find(GDDialogueTree.HEX, string.sub(chunk, ((((i + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, ((((i + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1), 1, true) or 0) - 1)
                if high < 0 or low < 0 then
                    error(java_exception("IOException", "Invalid dialogue data"), 0)
                end
                do local java_a, java_i = bytes, (function() local java_v = index index = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() java_a[java_i + 1] = ((((((((((high) << ((4) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | low)) + 0x80 & 0xFF) - 0x80) end
            end
        end
        GDDialogueTree.RESOURCES:put(name, string.char(table.unpack(bytes, "UTF-8")))
end


-- throws Exception
function GDDialogueTree:load(file)
        if (#file == 0) or (string.find(file, "..", 1, true) ~= nil) or (string.find(file, ":", 1, true) ~= nil) or (string.find(file, "/", 1, true) ~= nil) or (string.find(file, "\\", 1, true) ~= nil) then
            error(java_exception("IOException", "Expected a local dialogue resource"), 0)
        end
        if not (GDDialogueTree.RESOURCES:containsKey(file)) then
            error(java_exception("IOException", "Missing dialogue file " .. require("allbinary_java").to_string(file)), 0)
        end
        self:read(GDDialogueTree.RESOURCES:get(file))
end


-- throws Exception
function GDDialogueTree:read(data)
        local tree = JSONArray.new(data)
        self.branches_pGDDialogueTree:clear()
        self.kind_pGDDialogueTree = ""
        for i = 0, tree:length() - 1 do
            local node = tree:getJSONObject(i)
            self.branches_pGDDialogueTree:put(string.match(node:getString("title"), "^%s*(.-)%s*$"), node:getString("body"))
        end
end


function GDDialogueTree:condition(text)
        local and_ = ((string.find(text, " and ", 1, true) or 0) - 1)
        if and_ >= 0 then
            return self:condition(string.sub(text, (0) + 1, and_)) and self:condition(string.sub(text, ((((and_ + 5) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
        end
        local eq = ((string.find(text, "==", 1, true) or 0) - 1)
        local key = ((function() if eq < 0 then return text else return string.sub(text, (0) + 1, eq) end end)()):replace("$", ""):trim()
        local expected = eq < 0 or (string.lower(("true")) == string.lower(string.match(string.sub(text, ((((eq + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1), "^%s*(.-)%s*$")))
        return rawequal(self.flags_pGDDialogueTree:getOrDefault(key, false), expected)
end


function GDDialogueTree:active()
        return self.enabled_pGDDialogueTree:isEmpty() or self.enabled_pGDDialogueTree:get(self.enabled_pGDDialogueTree:size() - 1)
end


function GDDialogueTree:start(title, frame)
        self.kind_pGDDialogueTree = ""
        if not (self.branches_pGDDialogueTree:containsKey(title)) then
            return
        end
        self.visited_pGDDialogueTree:add(title)
        self.lines_pGDDialogueTree:clear()
        self.enabled_pGDDialogueTree:clear()
        self.choices_pGDDialogueTree:clear()
        self.destinations_pGDDialogueTree:clear()
        self.cursor_pGDDialogueTree = 0
        self.waitUntil_pGDDialogueTree = 0
        self.line_pGDDialogueTree = ""
        self.visible_pGDDialogueTree = 0
        local body = self.branches_pGDDialogueTree:get(title)
        do
            local at = 0
            while at < #body do
            local end_ = ((string.find(body, "\n", (at) + 1, true) or 0) - 1)
            local line = string.match(string.sub(body, (at) + 1, (function() if end_ < 0 then return #body else return end_ end end)()), "^%s*(.-)%s*$")
            if not ((#line == 0)) then
                self.lines_pGDDialogueTree:add(line)
            end
            at = (function() if end_ < 0 then return #body else return (((end_ + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
            end
        end
        self:next(frame)
end


function GDDialogueTree:command(token, frame)
        local space = ((string.find(token, " ", 1, true) or 0) - 1)
        local name = (function() if space < 0 then return token else return string.sub(token, (0) + 1, space) end end)()
        local arguments = (function() if space < 0 then return "" else return string.match(string.sub(token, ((((space + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1), "^%s*(.-)%s*$") end end)()
        if (("if") == name) then
            self.enabled_pGDDialogueTree:add(self:active() and self:condition(arguments))
        elseif (("else") == name) and not (self.enabled_pGDDialogueTree:isEmpty()) then
            local prior = self.enabled_pGDDialogueTree:remove(self.enabled_pGDDialogueTree:size() - 1)
            self.enabled_pGDDialogueTree:add(self:active() and not (prior))
        elseif (("endif") == name) and not (self.enabled_pGDDialogueTree:isEmpty()) then
            self.enabled_pGDDialogueTree:remove(self.enabled_pGDDialogueTree:size() - 1)
        elseif self:active() then
            local separator = ((string.find(arguments, " to ", 1, true) or 0) - 1)
            if (("set") == name) and separator > 0 then
                self.flags_pGDDialogueTree:put(string.sub(arguments, (0) + 1, separator):replace("$", ""):trim(), tostring(string.match(string.sub(arguments, ((((separator + 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1), "^%s*(.-)%s*$")))
            elseif (("wait") == name) then
                self.waitUntil_pGDDialogueTree = require("java.lang.System").currentTimeMillis() + require("java.lang.Integer").parseInt(arguments)
            else
                if not rawequal(self.called_pGDDialogueTree, frame) then
                    self.commands_pGDDialogueTree:clear()
                end
                self.commands_pGDDialogueTree:put(name, arguments)
                self.command_f_pGDDialogueTree = name
                self.parameters_f_pGDDialogueTree = arguments
                self.called_pGDDialogueTree = frame
            end
        end
end


function GDDialogueTree:next(frame)
        self.kind_pGDDialogueTree = ""
        self.choices_pGDDialogueTree:clear()
        self.destinations_pGDDialogueTree:clear()
        while self.cursor_pGDDialogueTree < self.lines_pGDDialogueTree:size() do
            do
            local value = self.lines_pGDDialogueTree:get((function() local java_v = self.cursor_pGDDialogueTree self.cursor_pGDDialogueTree = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)())
            while (string.sub(value, 1, #"<<") == "<<") and (string.find(value, ">>", 1, true) ~= nil) do
                local end_ = ((string.find(value, ">>", 1, true) or 0) - 1)
                self:command(string.match(string.sub(value, (2) + 1, end_), "^%s*(.-)%s*$"), frame)
                value = string.match(string.sub(value, ((((end_ + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1), "^%s*(.-)%s*$")
            end
            if not (self:active()) or (#value == 0) then
                goto continue_N71444
            end
            local option = ((string.find(value, "[[", 1, true) or 0) - 1)
            if option > 0 then
                self.lines_pGDDialogueTree:add(self.cursor_pGDDialogueTree, string.sub(value, (option) + 1))
                value = string.match(string.sub(value, (0) + 1, option), "^%s*(.-)%s*$")
            end
            if (string.sub(value, 1, #"[[") == "[[") and (string.find(value, "]]", 1, true) ~= nil) then
                while (string.sub(value, 1, #"[[") == "[[") and (string.find(value, "]]", 1, true) ~= nil) do
                    local close = ((string.find(value, "]]", 1, true) or 0) - 1)
                    local item = string.match(string.sub(value, (2) + 1, close), "^%s*(.-)%s*$")
                    local bar = ((string.find(item, "|", 1, true) or 0) - 1)
                    self.choices_pGDDialogueTree:add((function() if bar < 0 then return item else return string.match(string.sub(item, (0) + 1, bar), "^%s*(.-)%s*$") end end)())
                    self.destinations_pGDDialogueTree:add(string.match(string.sub(item, ((((bar + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1), "^%s*(.-)%s*$"))
                    value = string.match(string.sub(value, ((((close + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1), "^%s*(.-)%s*$")
                end
                if self.cursor_pGDDialogueTree < self.lines_pGDDialogueTree:size() and self.lines_pGDDialogueTree:get(self.cursor_pGDDialogueTree):startsWith("[[") then
                    goto continue_N71444
                end
                self.kind_pGDDialogueTree = "options"
                self.selected_pGDDialogueTree = 0
                self.changed_pGDDialogueTree = frame
                return
            end
            self.kind_pGDDialogueTree = "text"
            self.offsets_pGDDialogueTree:clear()
            self.directives_pGDDialogueTree:clear()
            self.nextDirective_pGDDialogueTree = 0
            local content = require("java.lang.StringBuilder").new()
            local start = 0
            while start < #value do
                local open = ((string.find(value, "<<", (start) + 1, true) or 0) - 1)
                local close = (function() if open < 0 then return -(1) else return ((string.find(value, ">>", ((((open + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, true) or 0) - 1) end end)()
                if close < 0 then
                    content:append(string.sub(value, (start) + 1))
                    break
                end
                content:append(string.sub(value, (start) + 1, open))
                self.offsets_pGDDialogueTree:add(content:length())
                self.directives_pGDDialogueTree:add(string.match(string.sub(value, ((((open + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, close), "^%s*(.-)%s*$"))
                start = (((close + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
            self.line_pGDDialogueTree = require("allbinary_java").to_string(content)
            self.visible_pGDDialogueTree = 0
            return
            end
            ::continue_N71444::
        end
end


function GDDialogueTree:optionCount()
        return self.choices_pGDDialogueTree:size()
end


function GDDialogueTree:option(index)
        return (function() if index >= 0 and index < self.choices_pGDDialogueTree:size() then return self.choices_pGDDialogueTree:get(index) else return "" end end)()
end


function GDDialogueTree:expression(function_, argument)
        do
            local switch_value = function_
            local parts
            local index
            local text
            if switch_value == "LineText" then
                return self.line_pGDDialogueTree
            elseif switch_value == "ClippedLineText" then
                return string.sub(self.line_pGDDialogueTree, (0) + 1, self.visible_pGDDialogueTree)
            elseif switch_value == "CommandParameter" then
                if (("-1") == argument) then
                    return self.command_f_pGDDialogueTree
                end
                parts = self.parameters_f_pGDDialogueTree:split(" ")
                index = require("java.lang.Integer").parseInt(argument)
                return (function() if index >= 0 and index < (parts.n or #parts) then return parts[index + 1] else return "" end end)()
            elseif switch_value == "VerticalOptionsList" then
                text = require("java.lang.StringBuilder").new()
                for i = 0, self.choices_pGDDialogueTree:size() - 1 do
                    if i > 0 then
                        text:append("\n")
                    end
                    text:append((function() if rawequal(i, self.selected_pGDDialogueTree) then return argument else return " " end end)()):append(self.choices_pGDDialogueTree:get(i))
                end
                return text
            else
                return ""
            end
            ::switch_N73710::
        end
end


function GDDialogueTree:select(index, frame)
        local count = self.choices_pGDDialogueTree:size()
        if rawequal(count, 0) then
            return
        end
        local next = java_irem((((((java_irem(index, count)) + count) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), count)
        if not rawequal(self.selected_pGDDialogueTree, next) then
            self.selected_pGDDialogueTree = next
            self.changed_pGDDialogueTree = frame
        end
end


function GDDialogueTree:runDirectives(frame)
        while self.nextDirective_pGDDialogueTree < self.offsets_pGDDialogueTree:size() and self.offsets_pGDDialogueTree:get(self.nextDirective_pGDDialogueTree) <= self.visible_pGDDialogueTree do
            self:command(self.directives_pGDDialogueTree:get((function() local java_v = self.nextDirective_pGDDialogueTree self.nextDirective_pGDDialogueTree = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)()), frame)
        end
end


-- throws Exception
function GDDialogueTree:saveState()
        local data = JSONObject.new()
        local variables = JSONObject.new()
        local seen = JSONObject.new()
        for java_i_N75174, name in require("allbinary_java").each(self.flags_pGDDialogueTree:keySet()) do
            variables:put(name, self.flags_pGDDialogueTree:get(name))
        end
        for java_i_N75295, name in require("allbinary_java").each(self.visited_pGDDialogueTree) do
            seen:put(name, true)
        end
        data:put("variables", variables)
        data:put("visited", seen)
        return data
end


-- throws Exception
function GDDialogueTree:loadState(value)
        if (#value == 0) then
            return
        end
        local data = JSONObject.new(value)
        local variables = data:getJSONObject("variables")
        local seen = data:getJSONObject("visited")
        self.flags_pGDDialogueTree:clear()
        self.visited_pGDDialogueTree:clear()
        for java_i_N75760, key in require("allbinary_java").each(variables:keysAsArray()) do
            self.flags_pGDDialogueTree:put(key, tostring(require("allbinary_java").to_string(variables:get(key))))
        end
        for java_i_N75921, key in require("allbinary_java").each(seen:keysAsArray()) do
            if (string.lower(tostring(require("allbinary_java").to_string(seen:get(key)))) == "true") then
                self.visited_pGDDialogueTree:add(key)
            end
        end
end


-- throws Exception
function GDDialogueTree:execute(instruction, type, frame)
        do
            local switch_value = type
            local requested
            local path
            local owner
            if switch_value == "KeyPressed" then
                return instruction.state:held(instruction:p(1))
            elseif switch_value == "KeyReleased" then
                return instruction.state:justReleased(instruction:p(1))
            elseif switch_value == "LoadDialogueFromJsonFile" then
                self:load(instruction:p(1))
                
            elseif switch_value == "StartDialogueFromBranch" then
                self:start(instruction:text(instruction:p(0)), frame)
                
            elseif switch_value == "IsDialogueRunning" then
                return not ((#self.kind_pGDDialogueTree == 0))
            elseif switch_value == "IsDialogueLineType" then
                return (self.kind_pGDDialogueTree == instruction:text(instruction:p(0)))
            elseif switch_value == "IsCommandCalled" then
                requested = instruction:text(instruction:p(0))
                if not rawequal(self.called_pGDDialogueTree, frame) or not (self.commands_pGDDialogueTree:containsKey(requested)) then
                    return false
                end
                self.command_f_pGDDialogueTree = requested
                self.parameters_f_pGDDialogueTree = self.commands_pGDDialogueTree:get(requested)
                return true
            elseif switch_value == "GoToNextLine" then
                self:next(frame)
                
            elseif switch_value == "HasClippedTextScrollingCompleted" then
                return self.visible_pGDDialogueTree >= #self.line_pGDDialogueTree
            elseif switch_value == "CompleteClippedTextScrolling" then
                self.visible_pGDDialogueTree = #self.line_pGDDialogueTree
                self:runDirectives(frame)
                
            elseif switch_value == "ScrollClippedText" then
                if self.visible_pGDDialogueTree < #self.line_pGDDialogueTree and require("java.lang.System").currentTimeMillis() >= self.waitUntil_pGDDialogueTree then
                    local first = (function(java_s, java_c) return string.sub(java_s, java_c + 1, java_c + 1) end)(self.line_pGDDialogueTree, (function() local java_v = self.visible_pGDDialogueTree self.visible_pGDDialogueTree = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)())
                    if require("allbinary_java").char_code(first) >= 0xd800 and require("allbinary_java").char_code(first) <= 0xdbff and self.visible_pGDDialogueTree < #self.line_pGDDialogueTree then
                        self.visible_pGDDialogueTree = (((self.visible_pGDDialogueTree + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    end
                    self:runDirectives(frame)
                end
                
            elseif switch_value == "SelectPreviousOption" then
                self:select((((self.selected_pGDDialogueTree - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), frame)
                
            elseif switch_value == "SelectNextOption" then
                self:select((((self.selected_pGDDialogueTree + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), frame)
                
            elseif switch_value == "SelectOption" then
                self:select(java_int(instruction:n(0)), frame)
                
            elseif switch_value == "ConfirmSelectOption" then
                if not (self.destinations_pGDDialogueTree:isEmpty()) then
                    self:start(self.destinations_pGDDialogueTree:get(self.selected_pGDDialogueTree), frame)
                end
                
            elseif switch_value == "HasSelectedOptionChanged" then
                return rawequal(frame, self.changed_pGDDialogueTree)
            elseif switch_value == "WasBranchVisited" then
                return self.visited_pGDDialogueTree:contains(instruction:text(instruction:p(0)))
            elseif switch_value == "SetBooleanVariable" then
                self.flags_pGDDialogueTree:put(instruction:text(instruction:p(0)), tostring(instruction:p(1)))
                
            elseif switch_value == "CompareDialogueStateBooleanVariable" then
                return rawequal(self.flags_pGDDialogueTree:getOrDefault(instruction:text(instruction:p(0)), false), (string.lower(tostring(instruction:p(1))) == "true"))
            elseif switch_value == "SaveState" then
                instruction.variables:set(instruction:owner(instruction:p(0)), instruction:p(0), self:saveState())
                
            elseif switch_value == "LoadState" then
                path = instruction:p(0)
                owner = instruction:owner(path)
                if instruction.variables:has(owner, path) then
                    self:loadState(require("allbinary_java").to_string(instruction.variables:get(owner, path)))
                end
                
            elseif switch_value == "ClearState" then
                self.flags_pGDDialogueTree:clear()
                self.visited_pGDDialogueTree:clear()
                
            else
                return false
            end
            ::switch_N76156::
        end
        return true
end

GDDialogueTree.RESOURCES = HashMap.new()
GDDialogueTree.HEX = "0123456789abcdef"

return GDDialogueTree

