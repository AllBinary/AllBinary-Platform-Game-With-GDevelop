--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.init

local GDSwtWindow = {}
JR.loaded["org.allbinary.game.init.GDSwtWindow"] = GDSwtWindow

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Runnable = JR.java_lazy("java.lang.Runnable")
local GDProjectEditor = java_lazy("org.allbinary.game.canvas.GDProjectEditor")
local GDWindow = require("org.allbinary.game.layout.GDWindow")
local SWT = java_lazy("org.eclipse.swt.SWT")
local Display = java_lazy("org.eclipse.swt.widgets.Display")
local Event = java_lazy("org.eclipse.swt.widgets.Event")
local Listener = java_lazy("org.eclipse.swt.widgets.Listener")
local Shell = java_lazy("org.eclipse.swt.widgets.Shell")

local function java_instanceof_interface(interface, wanted, depth)
    interface = java_real(interface)
    if interface == wanted then return true end
    if type(interface) ~= "table" or depth > 32 then return false end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_instanceof_interface(each, wanted, depth + 1) then return true end end
    end
    return false
end

local function java_instanceof(object, class)
    class = java_real(class)
    local metatable = getmetatable(object)
    while metatable do
        if metatable == class then return true end
        local interfaces = rawget(metatable, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_instanceof_interface(each, class, 0) then return true end end
        end
        local parent = getmetatable(metatable)
        metatable = parent and java_real(parent.__index)
    end
    return false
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

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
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

-- class table GDSwtWindow is declared before the requires
GDSwtWindow.__index = GDSwtWindow
GDSwtWindow.className = "GDSwtWindow"
GDSwtWindow.javaClassName = "org.allbinary.game.init.GDSwtWindow"
setmetatable(GDSwtWindow, {__index = GDWindow})

function GDSwtWindow:_init_fields()
    if self.isWatching_pGDSwtWindow == nil then self.isWatching_pGDSwtWindow = false end
end

function GDSwtWindow._jinit(self)
    java_super_init(GDWindow, self)
    GDSwtWindow._init_fields(self)
    return self
end

function GDSwtWindow.new()
    return GDSwtWindow._jinit(setmetatable({}, GDSwtWindow))
end


function GDSwtWindow:watchClose()
        local display = Display.getDefault()
        if display:isDisposed() then
            return
        end
        display:asyncExec((function()
            local java_outer_self = self
        local o = Runnable.new and Runnable.new() or setmetatable({}, {__index = Runnable})
            

            function o:run()
                java_outer_self:watch(display)
            end
            java_overload(o, "run", 0, nil, "")
            return o
        end)())
end
java_overload(GDSwtWindow, "watchClose", 0, nil, "")


function GDSwtWindow:watch(display)
        if self.isWatching_pGDSwtWindow or display:isDisposed() then
            return
        end
        self.isWatching_pGDSwtWindow = true
        display:addFilter(SWT.Close, (function()
            local o = Listener.new and Listener.new() or setmetatable({}, {__index = Listener})
            

            function o:handleEvent(event)
                if not (java_instanceof(event.widget, Shell)) then
                    return
                end
                local shell = event.widget
                if shell:getParent() ~= nil or GDProjectEditor.getInstance():mayClose() then
                    return
                end
                event.doit = false
                event.type = SWT.None
                if shell:getMinimized() then
                    shell:setMinimized(false)
                end
                shell:setActive()
            end
            java_overload(o, "handleEvent", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Event")) end, "ClassOrInterfaceType:Event")
            return o
        end)())
end
java_overload(GDSwtWindow, "watch", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Display")) end, "ClassOrInterfaceType:Display")


function GDSwtWindow:close()
        local display = Display.getDefault()
        if display:isDisposed() then
            return
        end
        display:asyncExec((function()
            local o = Runnable.new and Runnable.new() or setmetatable({}, {__index = Runnable})
            

            function o:run()
                GDSwtWindow.closeShells(display)
            end
            java_overload(o, "run", 0, nil, "")
            return o
        end)())
end
java_overload(GDSwtWindow, "close", 0, nil, "")


function GDSwtWindow.closeShells(display)
        if display:isDisposed() then
            return
        end
        local shells = display:getShells()
        for index = 0, (shells.n or #shells) - 1 do
            if not (shells[index + 1]:isDisposed()) and shells[index + 1]:getParent() == nil then
                shells[index + 1]:dispose()
            end
        end
end

return GDSwtWindow

