-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.form

local GDForm = {}
package.loaded["org.allbinary.game.layer.form.GDForm"] = GDForm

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

local DownKeyEventListenerInterface = java_lazy("org.allbinary.game.input.event.DownKeyEventListenerInterface")
local GameKeyEvent = java_lazy("org.allbinary.game.input.event.GameKeyEvent")
local RawKeyEventListener = java_lazy("org.allbinary.game.input.event.RawKeyEventListener")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local AllBinaryEventObject = java_lazy("org.allbinary.logic.util.event.AllBinaryEventObject")
local GDGameLayerItemStateListener = java_lazy("org.allbinary.game.layer.form.GDGameLayerItemStateListener")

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

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth > 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
end

local function java_idiv(a, b)
    local q = a / b
    if q < 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_int(value)
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value < 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

-- class table GDForm is declared before the requires
GDForm.__index = GDForm
GDForm.className = "GDForm"
GDForm.javaClassName = "org.allbinary.game.layer.form.GDForm"
GDForm.java_implements = " RawKeyEventListener DownKeyEventListenerInterface "
GDForm.java_interfaces = function() return {RawKeyEventListener, DownKeyEventListenerInterface} end


function GDForm._jinit(self)
    return self
end

function GDForm.new(...)
    local self = setmetatable({}, GDForm)
    GDForm._jinit(self, ...)
    return self
end


function GDForm:onEventRaw(keyCode, deviceId, repeated)
end


function GDForm:submit()
end


function GDForm:open()
end


-- throws Exception
function GDForm:close()
end


function GDForm:onMotionGestureEvent(motionGestureEvent)
end


function GDForm:onPressGameKeyEvent(gameKeyEvent)
end


function GDForm:onDownGameKeyEvent(gameKeyEvent)
end


-- throws Exception
function GDForm:onDownKeyEvent(keyInteger)
end


-- throws Exception
function GDForm:onDownKey(keyInteger)
end


function GDForm:onUpGameKeyEvent(gameKeyEvent)
end


function GDForm:onEvent(eventObject)
end


function GDForm:append(gameLayerAsItem)
        return -(1)
end


function GDForm:delete(itemNum)
end


function GDForm:deleteAll()
end


function GDForm:get(itemNum)
        error(require("java.lang.RuntimeException").new(), 0)
end


function GDForm:getHeight()
        return -(1)
end


function GDForm:getWidth()
        return -(1)
end


function GDForm:insert(itemNum, gameLayerAsItem)
end


function GDForm:set(itemNum, gameLayerAsItem)
end


function GDForm:setItemStateListener(iListener)
end


function GDForm:size()
        return 0
end


function GDForm:fireItemStateListener_j1(gameLayerAsItem)
end


function GDForm:fireItemStateListener_j0()
end
function GDForm:fireItemStateListener(...)
    local count = select("#", ...)
    if count == 1 then return self:fireItemStateListener_j1(...) end
    if count == 0 then return self:fireItemStateListener_j0(...) end
    error("No method fireItemStateListener takes " .. count .. " arguments")
end
GDForm.fireItemStateListener__jdispatcher = GDForm.fireItemStateListener


function GDForm:hideNotify()
end


function GDForm:keyPressed(keyCode)
end


function GDForm:keyReleased(keyCode)
end


function GDForm:keyRepeated(keyCode)
end


function GDForm:keyPressedByDevice(keyCode, deviceId)
end


function GDForm:keyReleasedByDevice(keyCode, deviceId)
end


function GDForm:showNotify()
end


function GDForm:traverse(keyCode, top, bottom)
        return -(1)
end


function GDForm:getTopVisibleIndex(top)
        return -(1)
end


function GDForm:getBottomVisibleIndex(bottom)
        return -(1)
end


function GDForm:getHeightToItem(itemIndex)
        return -(1)
end


function GDForm:reset()
end

return GDForm

