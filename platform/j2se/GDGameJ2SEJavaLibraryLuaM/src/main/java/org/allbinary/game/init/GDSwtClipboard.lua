-- Generated Code Do Not Modify
-- package org.allbinary.game.init

local GDSwtClipboard = {}
package.loaded["org.allbinary.game.init.GDSwtClipboard"] = GDSwtClipboard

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

local GDTextInputFocus = java_lazy("org.allbinary.game.canvas.GDTextInputFocus")
local GDClipboard = require("org.allbinary.game.layout.GDClipboard")
local SWT = java_lazy("org.eclipse.swt.SWT")
local Clipboard = java_lazy("org.eclipse.swt.dnd.Clipboard")
local TextTransfer = java_lazy("org.eclipse.swt.dnd.TextTransfer")
local Transfer = java_lazy("org.eclipse.swt.dnd.Transfer")
local Display = java_lazy("org.eclipse.swt.widgets.Display")
local Event = java_lazy("org.eclipse.swt.widgets.Event")
local Listener = java_lazy("org.eclipse.swt.widgets.Listener")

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

-- class table GDSwtClipboard is declared before the requires
GDSwtClipboard.__index = GDSwtClipboard
GDSwtClipboard.className = "GDSwtClipboard"
GDSwtClipboard.javaClassName = "org.allbinary.game.init.GDSwtClipboard"
setmetatable(GDSwtClipboard, {__index = GDClipboard})

function GDSwtClipboard:_init_fields()
    if self.isWatching_pGDSwtClipboard == nil then self.isWatching_pGDSwtClipboard = false end
end

function GDSwtClipboard._jinit(self)
    java_super_init(GDClipboard, self)
    GDSwtClipboard._init_fields(self)
    return self
end

function GDSwtClipboard.new()
    return GDSwtClipboard._jinit(setmetatable({}, GDSwtClipboard))
end


function GDSwtClipboard:watchPaste()
        local display = Display.getDefault()
        if display:isDisposed() then
            return
        end
        display:asyncExec((function()
            local java_outer_self = self
        local o = require("java.lang.Runnable").new and require("java.lang.Runnable").new() or setmetatable({}, {__index = require("java.lang.Runnable")})
            

            function o:run()
                java_outer_self:watch(display)
            end
            java_overload(o, "run", 0, nil, "")
            return o
        end)())
end
java_overload(GDSwtClipboard, "watchPaste", 0, nil, "")


function GDSwtClipboard:watch(display)
        if self.isWatching_pGDSwtClipboard or display:isDisposed() then
            return
        end
        self.isWatching_pGDSwtClipboard = true
        display:addFilter(SWT.KeyDown, (function()
            local o = Listener.new and Listener.new() or setmetatable({}, {__index = Listener})
            

            function o:handleEvent(event)
                if GDSwtClipboard.isTaken(display, event) then
                    event.type = SWT.None
                    event.doit = false
                end
            end
            java_overload(o, "handleEvent", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Event")) end, "ClassOrInterfaceType:Event")
            return o
        end)())
end
java_overload(GDSwtClipboard, "watch", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Display")) end, "ClassOrInterfaceType:Display")


function GDSwtClipboard.isTaken(display, event)
        local keys = event.stateMask & SWT.MODIFIER_MASK
        local isControl = rawequal(keys, SWT.MOD1) or rawequal(keys, (SWT.MOD1 | SWT.SHIFT))
        if rawequal(keys, SWT.MOD1) and rawequal(event.keyCode, require("allbinary_java").char_code("v")) or rawequal(keys, SWT.SHIFT) and rawequal(event.keyCode, SWT.INSERT) then
            return GDSwtClipboard.paste(display)
        end
        if rawequal(keys, SWT.MOD1) and (rawequal(event.keyCode, require("allbinary_java").char_code("c")) or rawequal(event.keyCode, require("allbinary_java").char_code("x"))) then
            local text = GDTextInputFocus.getInstance():copy(rawequal(event.keyCode, require("allbinary_java").char_code("x")))
            if #text > 0 then
                GDSwtClipboard.copy(display, text)
                return true
            end
        end
        local typed = (function() if isControl and event.keyCode > 31 and event.keyCode < 127 then return require("allbinary_java").to_char(event.keyCode) else return event.character end end)()
        return GDTextInputFocus.getInstance():key(GDSwtClipboard.key(event.keyCode), (function() if require("allbinary_java").char_code(typed) < 32 or rawequal(require("allbinary_java").char_code(typed), 127) then return require("allbinary_java").to_char(0) else return typed end end)(), not rawequal((keys & SWT.SHIFT), 0), isControl)
end


function GDSwtClipboard.key(code)
        if rawequal(code, require("allbinary_java").char_code(SWT.BS)) then
            return GDTextInputFocus.KEY_BACKSPACE
        end
        if rawequal(code, require("allbinary_java").char_code(SWT.DEL)) then
            return GDTextInputFocus.KEY_DELETE
        end
        if rawequal(code, SWT.ARROW_LEFT) then
            return GDTextInputFocus.KEY_LEFT
        end
        if rawequal(code, SWT.ARROW_RIGHT) then
            return GDTextInputFocus.KEY_RIGHT
        end
        if rawequal(code, SWT.HOME) then
            return GDTextInputFocus.KEY_HOME
        end
        if rawequal(code, SWT.END) then
            return GDTextInputFocus.KEY_END
        end
        if rawequal(code, require("allbinary_java").char_code(SWT.CR)) or rawequal(code, SWT.KEYPAD_CR) then
            return GDTextInputFocus.KEY_ENTER
        end
        return (function() if rawequal(code, require("allbinary_java").char_code(SWT.ESC)) then return GDTextInputFocus.KEY_ESCAPE else return GDTextInputFocus.KEY_NONE end end)()
end


function GDSwtClipboard.copy(display, text)
        local clipboard = Clipboard.new(display)
        local try_ok, try_error, try_value = pcall(function()
            clipboard:setContents({text}, {TextTransfer.getInstance()})
        end)
        do -- finally
            clipboard:dispose()
        end
        if not try_ok then error(try_error, 0) end
end


function GDSwtClipboard.paste(display)
        local clipboard = Clipboard.new(display)
        local try_ok, try_error, try_value = pcall(function()
            local text = clipboard:getContents(TextTransfer.getInstance())
            do return "__jreturn", GDTextInputFocus.getInstance():paste((function() if rawequal(text, nil) then return "" else return text end end)()) end
        end)
        do -- finally
            clipboard:dispose()
        end
        if not try_ok then error(try_error, 0) end
        if try_ok and try_error == "__jreturn" then return try_value end
end

return GDSwtClipboard

